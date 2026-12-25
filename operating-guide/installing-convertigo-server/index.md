---
title: Installing Convertigo Server
keywords: pages, authoring, exclusion, frontmatter
last_updated: 10/12/2026
summary: "This chapter describes how to install Convertigo Server in several qualified environments and operating systems."
sidebar: c8o_sidebar
permalink: /operating-guide/installing-convertigo-server/
---
This chapter describes how to install Convertigo Server in several qualified environments , operating systems , docker and Kubernetes.

## General purpose and packages

Convertigo Server can be installed on different operating systems and application servers. The installation can be done on Windows or Linux operating systems and Kubernetes.

Convertigo Server installation is available as 2 packaging types  :<br>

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
{% else %}
- **Convertigo 8.4:** Java **17** and Tomcat **9** (`javax.servlet`).
  Use the matching 8.4 WAR rather than deploying it unchanged on Tomcat 11.
{% endif %}

The official Docker image includes its matching runtime. These requirements
apply when deploying the WAR to a separately managed Tomcat.

The war file, convertigo-X.Y.Z.war, is available on [https://github.com/convertigo/convertigo/releases](https://github.com/convertigo/convertigo/releases)

You can use java options to parameter Convertigo at run time.

Table 3 - 1: Specific java options for Convertigo

java option | description  
--- | ---
-Dconvertigo.cems.user_workspace_path| Convertigo workspace path<br>Example:<br>_-Dconvertigo.cems.user_workspace_path=<br>/home/convertigoMobilityPlatform/convertigo_<br>[More information on this parameter](../appendixes/#convertigo-workspace)
-Dconvertigo.cems.global_symbols_file| By default the symbols file is located in the ``<absolute_path_to_the_convertigo_workspace_directory>/configuration`` and is named _global_symbols.properties_. With this option, it is possible to specify a different path and name.<br>Example:<br>_-Dconvertigo.cems.global_symbols_file=<br>/opt/convertigo79/global_symbols_Company.properties_<br>[More information on this parameter](../using-convertigo-administration-console/#global-symbols)

All the configuration parameters in the Convertigo administration console can be set when launching Convertigo.<br>
[Find complete list of Convertigo Java System Properties on this link](../appendixes/#list-of-convertigo-java-system-properties).

### Convertigo docker images

Using docker images from [Convertigo Docker Hub](https://hub.docker.com/_/convertigo) is the easiest way to install the server. By default you will use the official release but at any time you can point on pre-release or previous versions. 

#### minimum Convertigo server

On a linux server with docker installed and running you can start a container with the minimum Convertigo server. Convertigo uses ***images/workspace*** directory to store configuration file and deployed projects as an docker volume.

```shell
$ docker run --name C8O -d -p 28080:28080 convertigo
```

You can access the server admin console on ***http://[dockerhost]:28080/convertigo*** and login using the default credentials: admin / admin

#### Link Convertigo to a CouchDB database for FullSync 


If you need fullsync functions, Convertigo FullSync module uses Apache CouchDB as NoSQL repository. You can use the couchdb docker image and link to it Convertigo this way:

Launch CouchDB container and name it ***fullsync***

```shell
$ docker run -d --name fullsync couchdb:3.5
```

Then launch Convertigo and link it to the running ***fullsync*** container. Convertigo server will automatically uses it as its fullsync repository:

```shell
$ docker run -d --name C8O --link fullsync:couchdb -p 28080:28080 convertigo
```
#### Link Convertigo to a Billing & Analytics database

MySQL is the recommended database for holding Convertigo server analytics. You can use this command to run Convertigo and link it to a running MySQL container. Change [mysql-container] to the container name, and [username for the c8oAnalytics db], [password for specified db user] with the values for your MySQL configuration.

```shell
$ docker run -d --name C8O --link [mysql-container]:mysql -p 28080:28080                             \
-e JAVA_OPTS="-Dconvertigo.engine.billing.enabled=true                                           \ 
        -Dconvertigo.engine.billing.persistence.jdbc.username=[username for the c8oAnalytics db] \
        -Dconvertigo.engine.billing.persistence.jdbc.password=[password for specified db user]   \
        -Dconvertigo.engine.billing.persistence.jdbc.url=jdbc:mysql://mysql:3306/c8oAnalytics"   \
convertigo
```
#### Convertigo workspace

Projects are deployed in the Convertigo workspace, a simple file system directory. You can map the docker container /workspace to your physical system by using :

```shell
$ docker run --name C8O -v $(pwd):/workspace -d -p 28080:28080 convertigo
```
You can share the same workspace by all Convertigo containers. In this case, when you deploy a project on a Convertigo container, it will be seen by others. This is the best way to build multi-instance load balanced Convertigo server farms.


#### Migrate from an earlier version of Convertigo

* Stop the container to perform a backup. And just back the workspace directory. This will backup all the projects definitions and some project data.
* Start a new Convertigo docker container mapping the workspace
* All the workspace (projects) will be automatically migrated to the new Convertigo  version

#### Security

The default administration account of a Convertigo server is admin / admin and the Dashboard is anonymous.

These accounts can be configured through the administration console and saved in the workspace or with CONVERTIGO_ADMIN_USER and CONVERTIGO_ADMIN_PASSWORD variables.

You can change the default administration account :

```shell
$ docker run -d --name C8O -e CONVERTIGO_ADMIN_USER=administrator -e CONVERTIGO_ADMIN_PASSWORD=s3cret -p 28080:28080 convertigo
```
You can lock the Dashboard by setting the account :

```shell
$ docker run -d --name C8O -e CONVERTIGO_TESTPLATFORM_USER=tp_user -e CONVERTIGO_TESTPLATFORM_PASSWORD=s3cret -p 28080:28080 convertigo
```

#### Environment variables

Convertigo is based on a Java process with some defaults JVM options. You can override our defaults JVM options with you own.

Table 3 - 2: Environment variables

 Environment variable | Description  
--- | ---  
JAVA_OPTS  |Add any Java JVM options such as -D[something] : <br><br>_$ docker run -d --name C8O -e JAVA_OPTS="-DjvmRoute=server1" -p 28080:28080 convertigo_<br>All the configuration parameters in the Convertigo administration console can be set when running docker.<br>[Find complete list of Convertigo Java System Properties on this link](../appendixes/#list-of-convertigo-java-system-properties).
JXMX|Convertigo tries to allocate this amount of memory in the container and will automatically reduce it until the value is compatible for the Docker memory constraints. Once the best value found, it is used as -Xmx={JXMX}m parameter for the JVM.<br>The default JXMX value is 2048 and can be defined :<br><br>_$ docker run -d --name C8O -e JXMX="4096" -p 28080:28080 convertigo_
COOKIE_PATH|Convertigo generates a JSESSIONID to maintain the user session and stores in a cookie. The cookie is set for the server path / by default. In case of a front server with multiple services for different paths, you can set a path restriction for the cookie with the JSESSIONID. Just define the COOKIE_PATH environment variable with a compatible path.<br>The default COOKIE_PATH value is / and can be defined this way:<br><br>_$ docker run -d --name C8O -e COOKIE_PATH="/convertigo" -p 28080:28080 convertigo_
COOKIE_SAMESITE|Allow to configure the SameSite parameter for generated cookies. Can be empty, "none", "lax" or "strict".<br>The default COOKIE_SAMESITE value is empty and can be defined this way: <br /><br>_$ docker run -d --name C8O -e COOKIE_SAMESITE=lax -p 28080:28080 convertigo_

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

### Pre configurated Docker compose stack

You can use this stack to run a complete Convertigo server with FullSync repository and MySQL analytics in a few command lines:

```shell
$ mkdir c8oMBaaS<br>
$ cd c8oMBaaS<br>
$ wget https://raw.githubusercontent.com/convertigo/docker/master/compose/mbaas/docker-compose.yml
$ docker-compose up -d
```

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

Kubernetes objects are represented in the Kubernetes API, and can be used with file in ***.yaml*** format.
For a Kubernetes deployment, we need to create a ***deployment.yaml*** file which include all information about the application.

Here is an example of Convertigo deployment file on AKS (Azure Kubernetes Service):

```yaml
apiVersion: apps/v1beta1
kind: StatefulSet
metadata:
 name: convertigo-site
spec:
 serviceName: c8o-front-site
 replicas: 1
 updateStrategy:
   type: RollingUpdate
 template:
   metadata:
     labels:
       app: convertigo-site
     annotations:
       version: '1.0'
       hash: '123654988765'
   spec:
     containers:
     - name: convertigo-container-site
       image: convertigo/convertigo:latest-aks
       imagePullPolicy: Always
       volumeMounts:
       - mountPath: "/workspace"
         name: c8o-workspace-volume-site
       ports:
       - containerPort: 28080
       env:
       - name: MY_POD_NAME
         valueFrom:
           fieldRef:
             fieldPath: metadata.name
       - name: JAVA_OPTS
         value: "
 -XX:+UseG1GC
 -Dconvertigo.engine.billing.enabled=true
 -Dconvertigo.engine.billing.persistence.jdbc.password=n188jF28H8OfTSj1rXwexbz7AuWK8F9pi1WGbx4ofjI=
 -Dconvertigo.engine.billing.persistence.jdbc.username=analytics
 -Dconvertigo.engine.billing.persistence.jdbc.url=jdbc:mysql://my-sql-mysql.default.svc.cluster.local:3306/c8oAnalytics
 -Dconvertigo.engine.billing.google.analytics.id=ga
 -Dconvertigo.engine.billing.google.enabled=true
 -Dconvertigo.engine.log4j.appender.CemsAppender.File=/workspace/logs/MY_POD_NAME/engine.log
 -Dconvertigo.engine.fullsync.couch.username=site
 -Dconvertigo.engine.fullsync.couch.password=site_couch_password
 -Dconvertigo.engine.fullsync.couch.url=http://cdb-fullsync-svc-couchdb:5984
 -Dconvertigo.engine.fullsync.couch.prefix=site_couch_prefix
 -Dconvertigo.engine.project.zip_backup_old=false
 -Dconvertigo.engine.delegate.url=https://c8ocloud.convertigo.net/convertigo/projects/C8oCloudKubernetes/.json?__sequence=Delegate\\&url=https://site.convertigo.net/convertigo/delegate
 -Dconvertigo.engine.admin.username=admin
 -Dconvertigo.engine.admin.password=adminpassword
 -Dconvertigo.cloud.customer_name=site
 -Djava.rmi.server.hostname=localhost
 -Dcom.sun.management.jmxremote.port=9010
 -Dcom.sun.management.jmxremote.rmi.port=9010
 -Dcom.sun.management.jmxremote.authenticate=false
 -Dcom.sun.management.jmxremote.ssl=false"
     volumes:
     - name: c8o-workspace-volume-site
       persistentVolumeClaim:
         claimName: c8o-volume-claim-site
---
apiVersion: v1
kind: Service
metadata:
 name: c8o-front-site
spec:
 externalTrafficPolicy: Local
 type: NodePort
 ports:
 - port: 80
   targetPort: 28080
 selector:
   app: convertigo-site
---

apiVersion: v1
kind: PersistentVolumeClaim
metadata:
 name: c8o-volume-claim-site
spec:
 accessModes:
   - ReadWriteMany
 storageClassName: c8o-volume-storage-class
 resources:
   requests:
     storage: 1Gi
```
{{site.data.alerts.note}}
You can add in value JAVA_OPT all convertigo options defined <a href="../appendixes/#list-of-convertigo-java-system-properties">on this link.</a>
{{site.data.alerts.end}}
