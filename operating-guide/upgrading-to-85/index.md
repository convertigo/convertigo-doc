---
title: Upgrade from Convertigo 8.4 to 8.5
last_updated: 26/12/2026
summary: "Plan the Convertigo 8.5 upgrade and rollback. Check Java 25, Tomcat 11, project YAML, FullSync, request timeouts and CI."
sidebar: c8o_sidebar
permalink: /operating-guide/upgrading-to-85/
---

Use a copy of your 8.4 workspace to test 8.5 before you upgrade a running server.
Check the projects, integrations and local data you need to keep.

## Prepare the runtime and build jobs

| Installation | What to change |
| --- | --- |
| Server WAR | Install **Java 25** and **Tomcat 11** before deploying the 8.5 WAR. Update custom Tomcat configuration and any dependencies that use the Jakarta Servlet API. See [Installing Convertigo Server](../installing-convertigo-server/#convertigo-war-file). |
| Docker and packaged server | Use the 8.5 package or image. The official image includes Java 25 and Tomcat 11. If you run Windows Server as a service, check the Java and Tomcat paths used by that service. |
| Gradle and CI | Run the 8.5 Convertigo Gradle plugin on **Java 25**. Review any job copied from 8.4 that still starts Gradle with Java 17. |

For an external Tomcat connector, set `encodedSolidusHandling="decode"` if your
application relies on encoded slashes in path components, such as FullSync
document IDs. The packaged Docker and Studio connectors use this setting.
Check the complete path through your reverse proxy as part of the upgrade.
[Tomcat HTTP connector settings](https://tomcat.apache.org/tomcat-11.0-doc/config/http.html)

The default Docker image does not bundle Node.js. The server downloads the
required runtime when a build needs it and no matching runtime is available.
For the engine's default Node.js version, build the image from the Convertigo
Dockerfile with `--build-arg CONVERTIGO_NODE_RUNTIME=true`, or set
`-Dconvertigo.node.path` to an installed Node.js distribution. If a project uses
another Node.js version, provide that runtime too. Prepare the required npm
packages separately for an offline build.

## Back up and move the workspace

1. Stop writes and back up the 8.4 workspace and the persistent stores that your
   projects use. Include any external FullSync databases you need for rollback.
2. Before you start the copy, separate it from production. It has the same
   **scheduled jobs**, global symbols, SQL connections and FullSync address as the
   original, and the jobs start with the engine. Run it on an isolated network, or
   point these settings to test systems first.
3. Start 8.5 on the copy of the workspace. Check the [health probe](../administration-api/#health-probe)
   and the Engine Log, then verify projects, symbols, schedules, roles, project
   libraries, SQL connections and FullSync read and replication requests.
4. Keep the 8.4 runtime and the original backup. To roll back, restore the 8.4
   configuration and use the tested 8.4 workspace and data backup. Decide how to
   retain any writes made after the backup before switching traffic.

If several instances share a workspace and use Redis sessions, upgrade one
instance at a time. Drain requests, replace the instance and wait for both the
engine and its projects to be ready before proceeding. Keep Redis available
throughout. Verify that a session created before the upgrade keeps working as
traffic moves between versions. See
[Instances sharing a workspace](../using-convertigo-administration-console/#instances-sharing-a-workspace).

For local FullSync, test the databases, attachments, views and replication on
the copy. On supported platforms, the bundled PouchDB server can start without
an npm installation when a compatible Node.js runtime is available. If the WAR
omits the bundle or has no matching platform files, the engine can fall back to
installing PouchDB through npm. The bundled server has no `/_utils` page: use
the **Full Sync** page of the administration console instead. [FullSync setup](../installing-convertigo-server/#link-convertigo-to-a-couchdb-database-for-fullsync)

## Keep projects compatible with 8.4

New 8.5 projects use standard YAML. An 8.4 engine cannot read that project
format. A deployment to 8.4 can report `Inconsistency between the archive and
project names`. Create new projects in Studio 8.4 if they must still run on 8.4.

8.5 keeps the former format when it opens, saves or exports an existing project,
so 8.4 can still read it. Two actions change this, and 8.4 can no longer open the
project afterwards:

- You choose **Convert to standard YAML...** in the project's menu.
- You add an object or set a property that requires 8.5. The project changes to
  standard YAML at the next save, without a question.

Keep an 8.4 copy, or a Git commit, before you edit a project with Studio 8.5.
[Project file formats](../../programming-guide/devops/#project-file-format-85)

## Check project code and integrations

| Area | What to review |
| --- | --- |
| Servlet and WebSocket libraries | Update scripts and JARs that import `javax.servlet` or `javax.websocket` to use `jakarta.servlet` or `jakarta.websocket`. Rebuild affected libraries. A script that names an old class, such as `Packages.javax.servlet.http.Cookie`, can still load it without an error, but the server no longer accepts that type: search your projects and their `libs` for `javax.servlet` and `javax.websocket`. A script that uses `context.httpServletRequest` without a type reference can keep that access. For `context.httpSession`, replace `putValue`, `getValue` and `removeValue` with `setAttribute`, `getAttribute` and `removeAttribute`. |
| Response timeouts | The engine interrupts the request thread at the response timeout. A JavaScript step waiting in `Thread.sleep()` or on an interruptible NIO channel can therefore stop at the timeout. A timed-out request should be treated as failed. Check HTTP and SQL connector timeout behavior for your integrations. |
| Parallel branches and channels | Check the steps after a long-running step in a **Parallel** branch. The engine can skip them when execution is cancelled. An interrupt can close an interruptible file channel used by the timed-out request. Check `isOpen()` if you reuse a channel, or open it within the request. |
| Process execute | New steps enable **Stop with sequence** by default. Steps saved with a pre-8.5 project version keep the former default. Review the setting explicitly on steps that start a process and return before it ends. `document.threading.use_stop_method` is obsolete. |
| SOAP text variables | Long text and CDATA in a scalar SOAP parameter arrive as a single string. Update scripts that expected an XML node list, for example scripts that called `item(0)`. Parameters containing child elements can still carry structured values. |
| Request parameters | Tomcat 11 defaults to a maximum of **1,000** query and form parameters, including uploads. Requests over the connector limit, or with incorrectly encoded parameters, can be refused with HTTP 400. Review large forms and use UTF-8 with percent-encoding where required. Check `maxParameterCount` on the connector if your application needs a different limit. |
| Database connections | The MariaDB JDBC driver changes from 3.5 to 4.0. Convertigo's connection manager preserves the compatibility default for MariaDB driver URLs that omit a TLS option, and respects explicit options. Use `sslMode=verify-full` where verified TLS is needed. Code that opens a connection directly uses the driver's own defaults. Use `executeUpdate()` for a statement that does not return rows. |
| XML libraries | Woodstox Core is no longer bundled. Include it in the project's `libs` if your Java code or a library depends on it. |
| Response compression | The server can return Brotli, Zstandard or gzip depending on the request. Check any intermediary that reads or rewrites response bodies. The engine property `net.gzip` controls this compression. |
| Legacy scripts | Check applications that load files directly from the server's `scripts/` directory. The old jQuery and jQuery Mobile builds, `pouchdb.js`, `weblib.js`, its wrapper and plugins were removed. The server still includes `jquery.min.js` and `pouchdb.min.js`. Package scripts an older application still requires with that project. |
| Legacy request parameter encryption | The former `__encoded` request parameter format is no longer supported. Update clients that use it, including older mobile integrations, to send ordinary request parameters over HTTPS. |
| Reverse proxy routes | For `/gw/` routes, the upstream receives the target host in `Host`. Check any upstream routing rule that used the public host. |
| Multi-instance administration | For `X-C8O-Instance`, use the identifier returned by `engine.ListInstances`. The instance name shown in the console is a display label. |
| Default text encoding | Java 25 uses UTF-8 as its default charset. When moving a separately installed server from Java 17, check applications that read or write files without specifying a charset. The 8.4 Docker image already uses Java 25. [OpenJDK charset change](https://openjdk.org/jeps/400) |

The former Administration Console and Test Platform bookmarks lead to the
current pages. See [Addresses of the former pages](../using-convertigo-dashboard/#addresses-of-the-former-pages-85)
for the project-specific routes and the frontend launch bookmark.

## Upgrade Studio

- **Windows**. Run the new installer. If you keep both versions, use a separate
  Eclipse workspace for each.
- **macOS**. Use macOS 13.5 or later. Open the signed disk image for your
  processor and drag the application to **Applications**. You can keep the
  previous installation. Do not run Studio 8.4 and Studio 8.5 at the same time: on
  macOS, the second one can connect to the local FullSync server of the first one
  and write in its databases, even with a separate workspace.
- **Linux x86-64**. Extract the archive into a separate directory and run
  `ConvertigoStudio` from there. It includes Java 25.

Back up an existing Eclipse workspace before opening it with Studio 8.5.
If Eclipse asks you to continue with a workspace from an older version, confirm
only after the backup is ready. Check that the projects, global symbols and
local FullSync data you use are present. See
[Installing Convertigo Studio](../installing-convertigo-studio/).

If you use the optional Assistant, open [Tigo and the Convertigo Assistant](../../programming-guide/tigo/)
for the new perspective and its local bundle settings.
