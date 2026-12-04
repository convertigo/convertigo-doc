---
title: Administration API
keywords: administration API, admin services, REST, curl, OpenAPI, Swagger, session, cookie, XSRF, roles, accounts, health probe, monitoring, deployment, automation, CI
last_updated: 12/04/2026
summary: "The administration console calls the administration services of the server. Scripts, monitoring tools and deployment pipelines can call the same services. This chapter shows how with curl: log in, call the services with the session cookie, read the responses and errors, and give each tool its own account."
sidebar: c8o_sidebar
permalink: /operating-guide/administration-api/
---
The [administration API reference](reference/) describes every administration service of Convertigo 8.4.x: parameters, roles, responses and errors. Its OpenAPI 3 description can be [downloaded](convertigo-admin-api-8.4.yaml) to generate a client or to load it in an API tool.

The examples of this chapter use bash and curl 7.76 or later: on macOS, type `bash` first. They were run against a Convertigo 8.4.8 server, with the administrator account.

## Services and URLs

Each service has its own URL, made of its category and its name:

```
<server>/convertigo/admin/services/<category>.<Service>
```

For instance `https://c8o.example.com/convertigo/admin/services/projects.List`.

* Send the parameters in a URL-encoded form body (`POST`), as the console does. `GET` with the parameters in the query string works the same way.
* An upload, such as a project deployment or an import, is a `multipart/form-data` body; its options go in the query string.
* `configuration.Update`, `keys.Update`, `keys.Remove` and `database_objects.Set` read an XML body.
* Each service answers in a fixed format, given by the reference: XML (`text/xml`, an XML declaration followed by the root element `<admin service="...">`), JSON (served as `text/javascript`), plain text or a file.

## Log in

The examples read the server, with its context, and the account from environment variables. The password is typed without echo, and curl reads it from its standard input: it appears neither in the shell history nor on a command line. Give each tool its own account: see [Dedicated accounts](#dedicated-accounts).

```bash
export C8O_URL=https://c8o.example.com/convertigo
export C8O_USER=admin
read -rs C8O_PASSWORD && export C8O_PASSWORD
```

Log in, and keep the session cookie in a cookie jar, in a temporary folder that only your account can read:

```bash
T=$(mktemp -d)
printf '%s' "$C8O_PASSWORD" | curl -sS -c "$T/jar" -b "$T/jar" -o "$T/login.xml" \
  --data-urlencode authType=login \
  --data-urlencode "authUserName=$C8O_USER" \
  --data-urlencode authPassword@- \
  "$C8O_URL/admin/services/engine.Authenticate"
grep -q '<authenticated>true</authenticated>' "$T/login.xml" || echo "Login refused" >&2
```

The server answers with a session cookie (`JSESSIONID` by default). The cookie jar (`-c` and `-b`) keeps it, and every later call sends it back. Without it, a call is not logged in and is refused.

A successful login answers:

```xml
<?xml version="1.0" encoding="UTF-8"?><admin service="engine.Authenticate">
    <success/>
    <authenticated>true</authenticated>
    <user>admin</user>
    <roles>
        <role name="WEB_ADMIN"/>
        <role name="TEST_PLATFORM"/>
        <role name="TEST_PLATFORM_PRIVATE"/>
        <role name="TEST_PLATFORM_HIDDEN"/>
        <role name="AUTHENTICATED"/>
    </roles>
</admin>
```

A refused login answers HTTP 200 too, with an `<error>` element instead of `<authenticated>`: see [Responses and errors](#responses-and-errors). Test `<authenticated>true</authenticated>`, as above.

## Call a service

This function sends the session cookie. With `--fail-with-body`, curl ends with the exit code 22 on an HTTP error, and still writes the body of the error.

```bash
c8o() {
  local service=$1; shift
  curl -sS --fail-with-body -c "$T/jar" -b "$T/jar" "$@" \
    "$C8O_URL/admin/services/$service"
}
```

```bash
# version, build and license (JSON)
c8o engine.JsonStatus

# deployed projects (XML)
c8o projects.List

# declare a global symbol, then change its value
c8o global_symbols.Add --data-urlencode symbolName=env.target --data-urlencode symbolValue=staging
c8o global_symbols.Edit --data-urlencode oldSymbolName=env.target \
  --data-urlencode symbolName=env.target --data-urlencode symbolValue=production

# change an engine property (XML body): the change is saved immediately
c8o configuration.Update -H 'Content-Type: application/xml' \
  --data-binary '<configuration><property key="LOG4J_LOGGER_CEMS" value="INFO"/></configuration>'

# five INFO lines of the engine log, from a date in the time zone of the server
c8o logs.Get --data-urlencode nbLines=5 --data-urlencode 'filter=level == "INFO"' \
  --data-urlencode 'startDate=2026-12-04 09:00:00,000'

# clear the cache of the responses
c8o cache.Clear
```

Responses:

```xml
<?xml version="1.0" encoding="UTF-8"?><admin service="projects.List">
    <projects>
        <project comment="" deployDate="n/a" deployDateTs="0" exported="12/4/26, 9:59 AM" exportedTs="1796378395000" hasFrontend="false" hasPlatform="false" name="sample_admin_api" version="1.0.0"/>
    </projects>
</admin>
```

```xml
<?xml version="1.0" encoding="UTF-8"?><admin service="global_symbols.Add">
    <response message="Global symbol 'env.target' have been successfully declared!" state="success"/>
</admin>
```

```xml
<?xml version="1.0" encoding="UTF-8"?><admin service="global_symbols.Edit">
    <response message="Global symbol 'env.target' have been successfully edited!" state="success"/>
</admin>
```

```xml
<?xml version="1.0" encoding="UTF-8"?><admin service="configuration.Update">
    <update status="ok"/>
    <success>Configuration updated and saved</success>
</admin>
```

```json
{"lines":[["Engine","2026-12-04 11:53:52,928","INFO","main","==========================================================="],["Engine","2026-12-04 11:53:52,933","INFO","main","Web app home: \/usr\/local\/tomcat\/webapps\/convertigo"],["Engine","2026-12-04 11:53:52,933","INFO","main","User workspace: \/workspace"],["Engine","2026-12-04 11:53:52,933","INFO","main","Configuration path: \/workspace\/configuration"],["Engine","2026-12-04 11:53:52,933","INFO","main","Projects path: \/workspace\/projects"]],"hasMoreResults":true}
```

`hasMoreResults` tells that more lines match: call `logs.Get` again with `moreResults=true` to read them.

## Deploy and export a project

```bash
# deploy a .car or .zip archive: the file goes in a multipart body
c8o projects.Deploy -F file=@sample_admin_api.car

# export a project as a .car archive
c8o projects.Export --data-urlencode projectName=sample_admin_api -o sample_admin_api.car

# reload a project from its files
c8o projects.Reload --data-urlencode projectName=sample_admin_api
```

```xml
<?xml version="1.0" encoding="UTF-8"?><admin service="projects.Deploy">
    <message>The project 'sample_admin_api' has been successfully deployed.</message>
</admin>
```

```xml
<?xml version="1.0" encoding="UTF-8"?><admin service="projects.Reload">
    <success>The project 'sample_admin_api' has been reloaded</success>
</admin>
```

When the export fails, the file holds the error document, or is empty: check the exit code of curl, and that the file is not empty (`test -s sample_admin_api.car`).

Every component between the client and Convertigo limits the size of an upload and the duration of a request: see [Large files and timeouts](../large-files-and-timeouts/).

## Responses and errors

Read the HTTP status **and** the body:

| Case | HTTP status | Body |
| --- | --- | --- |
| Success | 200 | The response of the service, in its format. |
| Refusal reported by the service: refused login, symbol or account already defined, password refused by the policy | 200 | XML with an `<error>` element, or `state="error"` for `global_symbols.*` and `roles.*`. |
| Failure of the service, unknown service, missing role, closed or expired session | 500 | An XML `<error>` document, even for a JSON service. |
| Upload over `net.upload.admin.max_size` (8.4.8 and later) | 413 | An XML `<error>` document naming the property. |
| Redis session store unavailable | 503 | A `Retry-After` header gives the delay before retrying. |
| Instance named by `X-C8O-Instance` unknown or unreachable | 502 | A JSON object; the `X-C8O-Instance-Unreachable` header names the instance. |

Errors, as the server sends them:

The login is refused (HTTP 200):

```xml
<?xml version="1.0" encoding="UTF-8"?><admin service="engine.Authenticate">
    <error>Invalid authentication!

Please verify your user ID and/or your password.</error>
</admin>
```

The symbol is already defined (HTTP 200):

```xml
<?xml version="1.0" encoding="UTF-8"?><admin service="global_symbols.Add">
    <response message="Error during adding the global symbol!&#10;The symbol name is already defined" state="error"/>
</admin>
```

The account has no role for this service (HTTP 500):

```xml
<?xml version="1.0" encoding="UTF-8"?><error>
    <message>Authentication failure: user has not sufficient rights!</message>
</error>
```

The session is closed or expired, log in again (HTTP 500):

```xml
<?xml version="1.0" encoding="UTF-8"?><error>
    <message>Authentication failure: no role defined</message>
</error>
```

The session has asked for an XSRF token, and the call does not send it back (HTTP 500): see [XSRF token, for clients in a browser](#xsrf-token-for-clients-in-a-browser).

```xml
<?xml version="1.0" encoding="UTF-8"?><error>
    <message>Invalid XSRF Token header for this session.</message>
    <exception>com.twinsoft.convertigo.engine.EngineException</exception>
</error>
```

When the property `hiding_error_information` is `true`, the server hides the detail of the errors: the failures detected before the service runs (unknown service, missing role, closed session) answer HTTP 200 with an empty body. A script must treat an empty body as a failure.

This function calls an XML or JSON service, prints its response, and fails on any of these cases:

```bash
call() {
  local out
  out=$(c8o "$@") || { printf '%s\n' "$out" >&2; return 1; }
  case $out in
    ''|*'<error>'*|*'state="error"'*) printf '%s\n' "$out" >&2; return 1 ;;
  esac
  printf '%s\n' "$out"
}
call global_symbols.Add --data-urlencode symbolName=env.region --data-urlencode symbolValue=eu
```

## Log out

```bash
c8o engine.Authenticate -d authType=logout
rm -rf "$T"
```

```xml
<?xml version="1.0" encoding="UTF-8"?><admin service="engine.Authenticate">
    <success/>
</admin>
```

Log out at the end of each script: the session loses its roles at once. After the logout, a call with the same cookie answers HTTP 500 (`Authentication failure: no role defined`).

## Dedicated accounts

Give each tool its own account, with only the roles it needs, rather than the administrator account. The administrator creates these accounts with `roles.Add`, or in the [Roles](../using-convertigo-administration-console/#roles) page of the console. Here, curl reads the passwords from its standard input, out of variables set like `C8O_PASSWORD` above:

```bash
printf '%s' "$C8O_MONITOR_PASSWORD" | c8o roles.Add \
  --data-urlencode username=monitoring \
  --data-urlencode password@- \
  --data-urlencode roles=MONITOR_AGENT

printf '%s' "$C8O_CI_PASSWORD" | c8o roles.Add \
  --data-urlencode username=ci-deploy \
  --data-urlencode password@- \
  --data-urlencode roles=PROJECTS_CONFIG \
  --data-urlencode roles=SYMBOLS_CONFIG \
  --data-urlencode roles=HOME_VIEW
```

Each call answers:

```xml
<?xml version="1.0" encoding="UTF-8"?><admin service="roles.Add">
    <response message="User 'monitoring' have been successfully declared!" state="success"/>
</admin>
```

| Use | Roles | Services |
| --- | --- | --- |
| Monitoring, dashboards | `MONITOR_AGENT` | `engine.JsonStatus`, `engine.JsonMonitor`, `engine.Monitor` |
| Engine operations | `MANAGER` | `engine.Start`, `engine.Stop`, `engine.Restart`, `engine.PerformGC`, `engine.ResetRequestsDuration` |
| Deployment pipeline | `PROJECTS_CONFIG`, `SYMBOLS_CONFIG`, `HOME_VIEW` | `projects.*` (list, deploy, export, reload, delete), `global_symbols.*`, `engine.JsonStatus` |
| Reading of the logs | `LOGS_VIEW` | `logs.Get`, `logs.Download` |

* Each part of the console has a `_VIEW` role, to read it, and a `_CONFIG` role, to read and change it: `HOME`, `CACHE`, `CERTIFICATE`, `CONNECTIONS`, `CONFIG`, `FULLSYNC`, `KEYS`, `LOGS`, `PROJECT_DBO`, `PROJECTS`, `SCHEDULER`, `SYMBOLS`, `TRACE`. The reference gives the roles accepted by each service (`x-roles`).
* An unknown role name is ignored: check the new account with `c8o roles.List`.
* The password follows the policy of the server (`user.password.regexp`). By default: 8 to 20 characters, with a lowercase letter, an uppercase letter and a digit; besides letters and digits, the allowed characters are `_` and `` ~@#$%^&*+=`|{}:;!.?"()[]- ``.

Logged in as `monitoring`, a script reads the monitoring data, and nothing else:

```bash
c8o engine.JsonMonitor
```

```json
{"memoryMaximal":25168,"memoryTotal":320,"memoryUsed":82,"threads":0,"contexts":0,"sessions":0,"sessionMaxCV":5,"availableSessions":5,"requests":0,"engineState":true,"startTime":1796378206046,"time":1796378422924}
```

## Health probe

`engine.Supervision` needs no account. It answers HTTP 200 with one line per component:

```bash
curl -sS "$C8O_URL/admin/services/engine.Supervision"
```

```
convertigo.started=OK
convertigo.database.cache=KO
convertigo.session.store=OK
convertigo.projects=OK
```

* `convertigo.started`: the engine is started.
* `convertigo.database.cache`: the cache of the responses is stored in a database, and this database answers. With the default cache, kept in files, it is `KO`, as above: this is not a failure.
* `convertigo.session.store`: the session store answers. With Redis, it is `KO` while Redis cannot be reached, and `DEGRADED` when the server started without Redis and keeps its sessions in memory.
* `convertigo.projects`: the projects are loaded. It is `KO` while the server starts.

## XSRF token, for clients in a browser

The administration console protects its calls with an XSRF token, and so should any client that runs in a browser. A script does not need it.

* Send the header `X-XSRF-Token: Fetch` with the login call. The `X-XSRF-Token` header of the response carries the token of the session.
* **Once a client has asked for the token, every later call of its session must send it back** in the `X-XSRF-Token` header. A call without it, or with `Fetch` again, answers HTTP 500 (`Invalid XSRF Token header for this session.`): see [Responses and errors](#responses-and-errors).

From a page served by the Convertigo server:

```js
const services = '/convertigo/admin/services/';
const login = await fetch(services + 'engine.Authenticate', {
  method: 'POST',
  headers: { 'X-XSRF-Token': 'Fetch' },
  body: new URLSearchParams({ authType: 'login', authUserName: user, authPassword: password })
});
const token = login.headers.get('X-XSRF-Token');
const projects = await fetch(services + 'projects.List', {
  method: 'POST',
  headers: { 'X-XSRF-Token': token }
});
```

## Several instances

With several instances sharing their sessions in Redis, the load balancer chooses which instance answers each call. To send a call to one instance, add the header `X-C8O-Instance: <id>`. `engine.ListInstances` gives the ids of the instances, and the `X-C8O-Instance` header of each response names the instance that answered.

## Complete script

This script deploys an archive, and logs out even when the deployment fails:

```bash
#!/usr/bin/env bash
# Usage: ./deploy.sh <archive.car>
# C8O_URL, C8O_USER and C8O_PASSWORD come from the environment.
set -eu
CAR=$1
T=$(mktemp -d)

c8o() {
  local service=$1; shift
  curl -sS --fail-with-body -c "$T/jar" -b "$T/jar" "$@" \
    "$C8O_URL/admin/services/$service"
}
call() {
  local out
  out=$(c8o "$@") || { printf '%s\n' "$out" >&2; return 1; }
  case $out in
    ''|*'<error>'*|*'state="error"'*) printf '%s\n' "$out" >&2; return 1 ;;
  esac
  printf '%s\n' "$out"
}
trap 'c8o engine.Authenticate -d authType=logout > /dev/null 2>&1 || true; rm -rf "$T"' EXIT

printf '%s' "$C8O_PASSWORD" | curl -sS -c "$T/jar" -b "$T/jar" -o "$T/login.xml" \
  --data-urlencode authType=login \
  --data-urlencode "authUserName=$C8O_USER" \
  --data-urlencode authPassword@- \
  "$C8O_URL/admin/services/engine.Authenticate"
grep -q '<authenticated>true</authenticated>' "$T/login.xml" || { echo "Login refused" >&2; exit 1; }

call projects.Deploy -F "file=@$CAR"
```
