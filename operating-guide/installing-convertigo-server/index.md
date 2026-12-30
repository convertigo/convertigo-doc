---
title: Installing Convertigo Server
keywords: pages, authoring, exclusion, frontmatter
last_updated: 26/12/2026
summary: "Install Convertigo Server from a WAR or Docker image, keep its workspace, configure FullSync, and prepare a production deployment."
sidebar: c8o_sidebar
permalink: /operating-guide/installing-convertigo-server/
---
This chapter describes how to install Convertigo Server on several operating systems, with Docker and on Kubernetes.

If you already run Convertigo 8.4, see [Upgrade from Convertigo 8.4 to 8.5](../upgrading-to-85/).

## General purpose and packages

Convertigo Server can be installed on different operating systems and application servers. The installation can be done on Windows or Linux operating systems and Kubernetes.

Convertigo Server installation is available in two packages:

* convertigo-X.Y.Z.war file
* docker images

### Convertigo war file

Convertigo WAR files run in a 64-bit environment on Apache Tomcat. Use the
runtime generation matching the Convertigo release:

{% assign doc_version_parts = site.data.sidebars.c8o_sidebar.entries[0].version | split: '.' %}
{% assign doc_major = doc_version_parts[0] | plus: 0 %}
{% assign doc_minor = doc_version_parts[1] | plus: 0 %}
{% if doc_major > 8 or doc_major == 8 and doc_minor >= 5 %}
- **Convertigo 8.5:** Java **25** and Tomcat **11** (Jakarta Servlet).
  A Tomcat 9 installation cannot host this WAR.
  The official Docker image already includes both.
{% else %}
- **Convertigo 8.4:** Java **17** and Tomcat **9** (`javax.servlet`).
  Do not deploy this WAR on Tomcat 10 or 11.
  The official Docker image already includes Tomcat 9, with Java 25.
{% endif %}

1. Download the matching WAR from the [Convertigo releases](https://github.com/convertigo/convertigo/releases).
2. Set `-Dconvertigo.cems.user_workspace_path` to an absolute, persistent
   directory writable by the Tomcat service account.
3. Deploy the file as `convertigo.war` under the Tomcat `webapps` directory to
   use the `/convertigo` context. Start Tomcat and open `/convertigo/admin/`
   on its HTTP port. Check the [health probe](../administration-api/#health-probe)
   before deploying a project.

You can use Java options to configure Convertigo at startup.

Table 3 - 1: Specific java options for Convertigo

java option | description  
--- | ---
-Dconvertigo.cems.user_workspace_path| Convertigo workspace path<br>Example:<br>_-Dconvertigo.cems.user_workspace_path=<br>/home/convertigoMobilityPlatform/convertigo_<br>[More information on this parameter](../appendixes/#convertigo-workspace)
-Dconvertigo.cems.global_symbols_file| By default the symbols file is located in the ``<absolute_path_to_the_convertigo_workspace_directory>/configuration`` and is named _global_symbols.properties_. With this option, it is possible to specify a different path and name.<br>Example:<br>_-Dconvertigo.cems.global_symbols_file=<br>/opt/convertigo79/global_symbols_Company.properties_<br>[More information on this parameter](../using-convertigo-administration-console/#global-symbols)

All the configuration parameters in the Convertigo administration console can be set when launching Convertigo.<br>
[Find complete list of Convertigo Java System Properties on this link](../appendixes/#list-of-convertigo-java-system-properties).

### Convertigo docker images

Using docker images from [Convertigo Docker Hub](https://hub.docker.com/_/convertigo) is the easiest way to install the server. By default you use the latest official release. Add a tag to the image name to choose a version, for example `convertigo:8.4.9`.

<a id="minimum-convertigo-server"></a>

#### Start a local Convertigo Server

Run the official image with a named volume for its `/workspace` directory.
The example binds the server to this machine so you can test it locally:

```sh
docker volume create c8o-workspace
docker run -d --name c8o -p 127.0.0.1:28080:28080 \
    -v c8o-workspace:/workspace convertigo
```

Open <http://localhost:28080/convertigo/admin/>. On a fresh image, sign in
with the initial `admin` / `admin` account. Check that the engine is ready
with the [health probe](../administration-api/#health-probe). Use a specific
image tag for repeatable deployments.

#### Link Convertigo to a CouchDB database for FullSync

For production FullSync, use a CouchDB server reachable from Convertigo. When
both run in Docker, connect them to the same user-defined network.

Start CouchDB with an administrator account, which it requires, and a volume for
its data. Choose your own password:

```sh
docker network create c8o-net
docker run -d --name fullsync --network c8o-net \
    -v c8o-couchdb:/opt/couchdb/data \
    -e COUCHDB_USER=fullsync -e COUCHDB_PASSWORD=choose-a-password \
    couchdb:3.5
```

Then start Convertigo on the same network. If the `c8o` container of the previous
example exists, remove it first with `docker rm -f c8o`: its workspace stays in
the `c8o-workspace` volume.

```sh
docker run -d --name c8o --network c8o-net -p 127.0.0.1:28080:28080 \
    -v c8o-workspace:/workspace \
    -e JAVA_OPTS="-Dconvertigo.engine.fullsync.couch.url=http://fullsync:5984" \
    convertigo
```

In **Config > FullSync**, set the CouchDB username and password chosen above. If you also
want to edit the URL there, supply it in the console instead of `JAVA_OPTS`.
If the CouchDB host is named `couchdb` on this network, the image uses
`http://couchdb:5984` without this option.

For local tests, you can activate **Use PouchDB for FullSync (prefer CouchDB for
production)** or set `-Dconvertigo.engine.fullsync.pouchdb=true` at startup.
{% if doc_major == 8 and doc_minor < 5 %}
Allow Internet access when enabling PouchDB for the first time in the 8.4 image.
{% else %}
The 8.5 image includes the PouchDB server, but not Node.js, which it needs: allow Internet access when
enabling PouchDB for the first time.
{% endif %}
[FullSync architecture](../../reference-manual/convertigo-mbaas-server/convertigo-full-sync-architecture/#full-sync-underlying-technology)
explains the two choices.

#### Link Convertigo to a Billing & Analytics database

For a MySQL analytics database in Docker, connect the two containers to the same
user-defined network and use the database container's name in the JDBC URL, for
example `jdbc:mysql://mysql:3306/c8oAnalytics`. In **Config > Analytics**, enable
analytics and set the JDBC URL, username and password. See the
[analytics properties](../appendixes/#analytics).

#### Convertigo workspace

Projects are deployed in the Convertigo workspace, a simple file system directory. You can map the docker container /workspace to your physical system. If the `c8o` container of a previous example exists, remove it first with `docker rm -f c8o`:

```shell
$ docker run -d --name c8o -v "$PWD/workspace:/workspace" -p 127.0.0.1:28080:28080 convertigo
```
For a multi-instance deployment with a shared workspace, mount the same
workspace in each replica. See [Instances sharing a workspace](../using-convertigo-administration-console/#instances-sharing-a-workspace)
for the synchronization setting, shared storage requirements and changes that
are propagated.

#### Migrate from an earlier version of Convertigo

1. Stop writes to the old workspace and back it up with any external databases
   used by your projects.
2. Start the new version with a copy of the workspace. Convertigo checks and
   migrates projects at startup where needed.
3. Check project loading, test the applications against the new version and
   keep the original workspace backup for rollback.

#### Security

Change the initial administrator credentials in **Config > Accounts and Security** before
allowing other users to reach the server. The server requires sign-in for the
Dashboard by default. Use **Allow anonymous access to /dashboard** or the
`CONVERTIGO_ANONYMOUS_DASHBOARD` startup variable if you need public Dashboard access.

`CONVERTIGO_ADMIN_USER`, `CONVERTIGO_ADMIN_PASSWORD` and
`CONVERTIGO_ANONYMOUS_DASHBOARD` apply only when the corresponding property is
absent from the persisted `engine.properties`. For an existing workspace,
update its settings in the console. See
[Production deployment recommendations](../production-deployment-recommendations/).

#### Environment variables

Convertigo is based on a Java process with some default JVM options. You can override them with your own.

Table 3 - 2: Environment variables

 Environment variable | Description  
--- | ---  
JAVA_OPTS  |Add any Java JVM options such as -D[something] : <br><br>_$ docker run -d --name C8O -e JAVA_OPTS="-DjvmRoute=server1" -p 28080:28080 convertigo_<br>All the configuration parameters in the Convertigo administration console can be set when running docker.<br>[Find complete list of Convertigo Java System Properties on this link](../appendixes/#list-of-convertigo-java-system-properties).
JXMX | Sets the Java maximum heap in MiB, for example `-e JXMX=4096`. When unset, the image uses `-XX:MaxRAMPercentage=80`.
COOKIE_PATH | Session cookie path. The image defaults to `/`. Set `-e COOKIE_PATH=/convertigo` to scope it to that path.
COOKIE_SAMESITE | Session cookie SameSite setting. Leave it unset for Tomcat’s default, or use `none`, `lax` or `strict`.
COOKIE_SECURE | Set to `true` to mark the session cookie Secure. Serve the application over HTTPS.
SESSION_TIMEOUT | Session idle timeout in minutes. Tomcat’s standard default is `30`.
CONVERTIGO_ADMIN_USER<br>CONVERTIGO_ADMIN_PASSWORD | Administrator account of a workspace that does not define one yet. See [Security](#security).
CONVERTIGO_ANONYMOUS_DASHBOARD | Set to `true` to allow anonymous access to the Dashboard, unless the workspace already defines this setting.
PUBLIC_DOMAINS | Origins allowed to call the server from a browser, separated by `#`. Ignored if the workspace already defines `cors.policy`. See [Declare the public origins](../production-deployment-recommendations/#declare-the-public-origins).
LOG_STDOUT<br>LOG_STDOUT_FORMAT<br>LOG_FILE | Send the engine logs to the standard output of the container, choose their format, and disable the log file. See [Centralize the logs](../production-deployment-recommendations/#centralize-the-logs).
SSL_KEY_B64<br>SSL_CERT_B64<br>SSL_CHAIN_B64<br>SSL_SELFSIGNED | Certificate of the HTTPS port. See [HTTPS in the container](#https-in-the-container).
USE_SYSTEM_CA_CERTS | Trust the certificate authorities mounted in `/certificates`. See [Custom certificate authorities](#custom-certificate-authorities).
DISABLE_SUDO | Set to `true` to remove the right of the `convertigo` user to run `sudo` without a password in the container.
ENABLE_JDWP_DEBUG | Set to `true` to open the Java debugger on port `8000`, for connections made inside the container only. To connect from your computer, use `-e JAVA_OPTS="-agentlib:jdwp=transport=dt_socket,server=y,suspend=n,address=*:8000" -p 127.0.0.1:8000:8000` instead, for development only.

#### HTTPS in the container

The component that receives the public traffic, such as a reverse proxy or a Kubernetes ingress,
usually handles HTTPS. When there is none, the image can serve HTTPS itself on port `28443`. HTTP
stays available on port `28080` inside the container: publish only the port you need.

Put the certificate in a directory, here `ssl` in the current directory, in PEM format:

- `key.pem`: the private key, without a password;
- `cert.pem`: the certificate of the server;
- `chain.pem`: the intermediate certificates.

Then mount this directory at `/ssl`. If the `c8o` container of a previous example exists,
remove it first with `docker rm -f c8o`: its workspace stays in the `c8o-workspace` volume.

```sh
docker run -d --name c8o -p 28443:28443 \
    -v c8o-workspace:/workspace \
    -v "$PWD/ssl:/ssl:ro" \
    convertigo
```

Open `https://<your server>:28443/convertigo/admin/`, with a name that the certificate contains.

If you have no `chain.pem`, `cert.pem` can contain the certificate of the server followed by the
intermediate certificates.

If you cannot mount a directory, give instead the content of the same files, encoded in base64, in the
`SSL_KEY_B64`, `SSL_CERT_B64` and `SSL_CHAIN_B64` variables:

```sh
docker run -d --name c8o -p 28443:28443 \
    -v c8o-workspace:/workspace \
    -e SSL_KEY_B64="$(base64 < key.pem)" \
    -e SSL_CERT_B64="$(base64 < cert.pem)" \
    -e SSL_CHAIN_B64="$(base64 < chain.pem)" \
    convertigo
```

For a test on your computer, let the image generate a certificate, valid for 365 days:

```sh
docker run -d --name c8o -p 127.0.0.1:28443:28443 \
    -v c8o-workspace:/workspace \
    -e SSL_SELFSIGNED=localhost \
    convertigo
```

Open <https://localhost:28443/convertigo/admin/>: the browser shows a warning, because no authority
signed this certificate. To keep it when you recreate the container, also mount an empty writable
directory at `/ssl`: the image copies the generated files there.

If the HTTPS address does not answer, run `docker logs c8o`. The startup messages show
`Enable SSL configuration for Tomcat` when HTTPS is active, and `Disable SSL configuration for
Tomcat` when a file is missing. If the container runs with
[another user](#user-of-the-container), check that this user can read the mounted files.

#### Client address behind a proxy

Tomcat, in the image, reads the `X-Forwarded-For` header set by a proxy of a private network. The
logs and `context.remoteAddr` then give the address of the client, not the address of the proxy.
With a Tomcat you install yourself, add its `RemoteIpValve` to `server.xml` for the same result.

#### User of the container

The container starts as `root` to prepare the workspace, then runs the engine with the
`convertigo` user (uid 1000). It also starts with another user, for example with
`docker run --user 1001` or `runAsUser` in Kubernetes. This user must be able to write to the
workspace volume.

#### Custom Java libraries and classes

At each start, the image copies the content of two directories of the workspace into the web
application:

- `/workspace/lib` for the JAR files the engine itself needs, such as the JDBC driver of the cache;
- `/workspace/classes` for compiled classes and resources, in the directories of their packages.

Restart the container after a change. To remove a file, delete it from the workspace, then recreate
the container. For a library shared by the projects, use `/workspace/libs` instead: see
[Shared for all project](../../reference-manual/convertigo-mbaas-server/javascript-objects-apis/#shared-for-all-project).
For a library used only by a project, see
[Using third party java libraries](../../programming-guide/backend-developers/#using-third-party-java-libraries).

#### JVM arguments in startup logs (8.4.7+)

The Convertigo Docker image disables argument logging in Tomcat's
`VersionLoggerListener` (`logArgs="false"`). Tomcat still reports its version,
the JVM and the operating system, but no longer lists the JVM startup arguments.
This also applies to the arguments supplied through `JAVA_OPTS`, which may
contain configuration passwords.

This image setting does not change a separately installed Tomcat or another
launcher. It does not remove arguments from process inspection or from output
produced by other launch scripts; keep credentials out of source control and
shared diagnostic reports.

#### Custom certificate authorities

To trust private root or intermediate certificate authorities for outbound TLS connections, set the `USE_SYSTEM_CA_CERTS` environment variable and mount the certificates (PEM files with a `.crt` extension) read-only at `/certificates`. The Eclipse Temurin entrypoint of the base image then imports them into a copy of the JVM truststore at startup, without modifying the JDK installation. See the [Convertigo Docker Hub](https://hub.docker.com/_/convertigo) page for details.

```shell
$ docker run --name C8O -e USE_SYSTEM_CA_CERTS=1 -v $(pwd)/custom-ca:/certificates:ro -d -p 28080:28080 convertigo
```

#### Local working directory (8.5+)

By default, a server writes the data it can rebuild in its workspace: the packages (`node_modules`)
and the build cache of the NGX applications it builds, the Node.js distributions, the copies of the
project libraries. When the workspace is on a shared network storage, these thousands of small
files are slow.

Since Convertigo 8.5, a server can keep them on a fast local disk. Set the
`local_work.directory` property when the engine starts:

```shell
$ docker run -d --name C8O -p 28080:28080 -v $(pwd):/workspace \
    --tmpfs /tmp/convertigo-work:rw,exec,mode=1777,size=4g \
    -e JAVA_OPTS="-Dconvertigo.engine.local_work.directory=/tmp/convertigo-work" \
    convertigo
```

- With `--tmpfs`, keep `exec`, as the packages contain programs, and `mode=1777`, so that the engine
  can write there. The files use the memory of the host, count in the memory limit of the
  container, and are lost when the container stops.
- With a Docker volume, the content is kept when the container restarts. The account of the engine
  (`convertigo`, uid 1000) must be able to write in it: a new volume often belongs to `root`.
- On Kubernetes, the Helm chart for Convertigo 8.5 sets this directory by default, on the local disk
  of the node (`localWork` in its values).

The engine log tells the directory used. If the engine cannot write there, it logs a warning and
works as without the property:

```text
Local working directory: /tmp/convertigo-work
Local working directory: unable to use /convertigo-work, rebuildable folders stay in the projects
```

Good to know:

- Each instance needs its own directory. Do not put it in the workspace.
- In the project, `_private/ionic` becomes a link to the local directory. The built application stays
  in the project, in the shared workspace.
- The content is reused after a restart. The engine removes the application folders of another
  Convertigo version, of an interrupted installation or of a deleted project, and builds them again
  when needed.

By default, the property is empty. To return to the former behavior, remove it and restart the
engine: the folders are built again in the projects.

<a id="pre-configurated-docker-compose-stack"></a>

### Start Convertigo with Docker Compose

Save this as `compose.yaml`:

```yaml
services:
  convertigo:
    image: convertigo
    ports:
      - "127.0.0.1:28080:28080"
    volumes:
      - workspace:/workspace
volumes:
  workspace:
```

Run `docker compose up -d` from the directory containing the file. Open
<http://localhost:28080/convertigo/admin/> when the engine is ready. `docker compose stop` stops this local server and keeps its workspace volume.

### Use Convertigo with kubernetes

#### Helm installations (8.4.8 and later)

For a Helm-managed installation, use the
[Convertigo chart and its configuration reference](https://github.com/convertigo/convertigo-helm/tree/master/stable/convertigo).
The 8.4.8 chart changes how fresh workspaces and initial accounts are prepared:

- Project setup runs before the engine starts, under a shared-workspace lock.
  A completion marker is written only after setup and ownership repair complete.
  Interrupted setup can resume, and the configurable startup probe gives the
  engine time to load its projects before liveness checks apply. With several
  replicas on an RWX workspace, the storage driver must support cross-node
  advisory locking.
- A fresh installation generates administration and service credentials, or
  uses the Kubernetes Secrets you select. It also creates the initial Baserow
  administrator before the HTTP service starts, with public and invitation
  sign-ups closed. Keep the generated Secrets with the persistent-data backups.
  Use these credentials to sign in to the console rather than the image's
  default administration credentials.
- AWS Marketplace metering is opt-in through `awsMarketplace.enabled=true`.
  Ordinary Helm upgrades retain existing credentials, accounts and workspace
  configuration. They do not rotate passwords or generate an encryption phrase;
  a custom cryptographic passphrase remains an explicit choice.

See [workspace startup and administrator provisioning](https://github.com/convertigo/convertigo-helm/tree/master/stable/convertigo#workspace-startup-and-administrator-provisioning)
and [installation credentials and upgrades](https://github.com/convertigo/convertigo-helm/tree/master/stable/convertigo#installation-credentials-and-upgrades)
for the chart settings. The [installation credentials guide](https://github.com/convertigo/convertigo-helm/blob/master/docs/installation-credentials.md)
explains Secret keys, existing installations and upgrade behavior.

Before upgrading to the 8.4.9 chart, read its
[upgrade notes](https://github.com/convertigo/convertigo-helm/blob/master/docs/upgrading-849.md):
from 8.4.9, each upgrade builds `JAVA_OPTS` from the values (`additionalJavaOpts`,
`sessionStore.*`, `redis.*`) instead of keeping the options of the running installation.

#### Custom Kubernetes manifests

Use the [Convertigo chart's workload template](https://github.com/convertigo/convertigo-helm/blob/master/stable/convertigo/templates/C8Odeployment.yaml)
as the reference for a custom deployment. It uses `apps/v1`, matches the workload
selector to the Pod labels, mounts the persistent workspace at `/workspace` and
serves HTTP on port `28080`.

Configure the startup probe to check that the engine is started and its projects
are loaded. The [health probe](../administration-api/#health-probe) returns the
status of each component in the response body. Match readiness to the session
store and project startup requirements of your deployment. Keep administration
access and public origins consistent with the
[production deployment recommendations](../production-deployment-recommendations/).
