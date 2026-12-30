---
title: Using Convertigo Administration Console
keywords: pages, authoring, exclusion, frontmatter
last_updated: 26/12/2026
summary: "Configure and monitor Convertigo Server, deploy projects, manage roles, read logs and maintain FullSync databases."
sidebar: c8o_sidebar
permalink: /operating-guide/using-convertigo-administration-console/
---
## General presentation of the Administration Console

Configure Convertigo Studio or Convertigo Server engine settings by using Convertigo Administration Console, a web application that is accessible online and through Convertigo Studio.

This section introduces you to Convertigo Administration Console:

- [Accessing the Administration Console](#accessing-the-administration-console)
- [Home page](#home-page)
- [Refreshing a page](#refreshing-a-page-849)

### Accessing the Administration Console

This section explains step by step how to connect to your Convertigo Administration Console. Convertigo Server administrators can access the Administration Console of the Convertigo Server's engine. Developers can access the Administration Console of the engine embedded in their Convertigo Studio.

As a Web application, Convertigo Server Administration Console is accessible through a Web browser. To access the Administration Console:

**1**. Open a web browser.

**2**. In the URL address field, enter the URL using the following format:
`http://<ConvertigoServer>/<ConvertigoAppName>/admin/`

For example, for a local Convertigo Studio or Convertigo Server administration:

- ConvertigoServer = *localhost:18080* (or *localhost:28080* for local server installation)
- ConvertigoAppName = *convertigo*
- URL = `http://localhost:18080/convertigo/admin/`

When validating the URL, the Administration Console login page opens. You have to be authenticated to access the Administration Console.
{% include image.html file="guide_img/admin-console-01-administration-console-login-page.png" caption="Figure 4 - 3: Administration Console login page" %}

**3**. Enter the Convertigo Server login credentials in the **Username** and **Password** fields.

For example, in case of a Convertigo Studio or a default Convertigo Server installation, default username/password is admin/admin. In case of a private Convertigo Cloud, credentials were delivered to you by email.

For a fresh installation with the **8.4.8 or later Helm chart**, use its generated
or configured administration credentials. The image's default administration
credentials do not apply. See
[Helm installation credentials](../installing-convertigo-server/#helm-installations-848-and-later).

**4**. Click on the **Login** button or press *Enter* on your keyboard.

Once logged in, the Administration Console Home page opens:
{% include image.html file="guide_img/admin-console-02-administration-console-home-page.png" caption="Figure 4 - 4: Administration Console Home page" %}

### Home page

The Administration Console Home page displays two main parts:

- the Left menu contains links to the Convertigo Server administration pages, plus shortcuts to Dashboard, Swagger, and documentation resources:
{% include image.html file="guide_img/admin-console-03-administration-console-left-menu.png" caption="Figure 4 - 5: Administration Console left menu" %} 
 
{{site.data.alerts.note}}
Note that in Convertigo Cloud, some pages are not accessible in the Administration Console, the left menu may look different. For more information, see appendix <a href="../appendixes/#differences-between-convertigo-server-and-convertigo-cloud-in-administration-console">Differences between Convertigo Server and Convertigo Cloud in Administration Console</a>.
{{site.data.alerts.end}}

- and, a part to the right that contains status cards and monitoring charts:
- **Status** card
{% include image.html file="guide_img/admin-console-04-status-card-in-administration-console-home-page.png" caption="Figure 4 - 6: Status card in Administration Console Home page" %}

This card provides information about the Convertigo engine state, versioning, license, and endpoint, and gives quick access to **Variables** and **Restart** actions.

- **System Information** card
{% include image.html file="guide_img/admin-console-05-system-information-card-in-administration-console-home-page.png" caption="Figure 4 - 7: System Information card in Administration Console Home page" %}

This card presents the system properties of the host and the browser you're using.

- **Monitoring** charts
{% include image.html file="guide_img/admin-console-06-monitoring-charts-in-administration-console-home-page.png" caption="Figure 4 - 8: Monitoring charts in Administration Console Home page" %}

These charts show engine activity in real-time (memory, threads, contexts, request duration, and sessions).

### Refreshing a page (8.4.9+)

The **Refresh this page** button of the top bar is shown on every page, with one
instance or several. It reloads the list of instances and the data of the current
page. The page keeps its values until the new ones arrive. If the page has unsaved
changes, a confirmation is asked first, as when leaving the page.

Pages that follow a state, such as **Projects**, also refresh their data
periodically while they are displayed and the browser tab is visible.

## Configuration

The Left menu contains a link to the Config page. This page enables configuring several settings of the Convertigo engine.

This section explains step by step how to access the Configuration page, browse its categories, edit a Convertigo engine property, and discover the settings that can be configured in the different tabs:

- [Configuration page](#configuration-page)
- [Main parameters](#main-parameters)
- [Accounts and security](#accounts-and-security)
- [Logs](#logs)
- [Real-time activity monitoring](#real-time-activity-monitoring)
- [XML generation](#xml-generation)
- [HTTP client](#http-client)
- [Network](#network)
- [Proxy](#proxy)
- [SSL](#ssl)
- [Cache](#cache)
- [Analytics](#analytics)
- [Notifications](#notifications)
- [Mobile builder](#mobile-builder)
- [Full sync](#full-sync)
- [Session management](#session-management)

### Configuration page

- [Accessing the Configuration page](#accessing-the-configuration-page)
- [Presentation of the Configuration page](#presentation-of-the-configuration-page)
- [Using the Configuration page](#using-the-configuration-page)

#### Accessing the Configuration page

The following procedure explains how to access the Configuration page of the Convertigo Administration Console.

##### To access Configuration page in the Administration Console

1. Follow the procedure in [Accessing the Administration Console](#accessing-the-administration-console) to access Convertigo Administration Home page.
2. Click the **Config** button on the Left menu:
{% include image.html file="guide_img/admin-console-07-accessing-config-page.png" caption="Figure 4 - 9: Accessing Config page" %}

The Administration Console Configuration page opens:
{% include image.html file="guide_img/admin-console-08-administration-console-config-page.png" caption="Figure 4 - 10: Administration Console Config page" %}

#### Presentation of the Configuration page

The Configuration page allows you to configure specific properties of the Convertigo engine, organized in categories. This page displays two main parts:
- the left part contains a list of tabs corresponding to configuration categories:
{% include image.html file="guide_img/admin-console-09-category-tabs-on-the-left-side-of-config-page.png" caption="Figure 4 - 11: Category tabs on the left side of Config page" %}

{{site.data.alerts.note}}
Note that in Convertigo Cloud, some categories of configuration are not accessible in the Administration Console. The tabs in the left panel may look different. For more information, see appendix <a href="../appendixes/#differences-between-convertigo-server-and-convertigo-cloud-in-administration-console">Differences between Convertigo Server and Convertigo Cloud in Administration Console</a>.
{{site.data.alerts.end}}

- and the main area contains the properties of the selected category tab (for example here the Main parameters tab properties):
{% include image.html file="guide_img/admin-console-10-properties-of-the-main-parameters-tab-on-config-page.png" caption="Figure 4 - 12: Properties of the Main parameters tab on Config page" %}
 
#### Using the Configuration page

The following procedures explain:

- how to access a configuration category with its editable properties,
- how to access the advanced properties of a category,
- how to edit a Convertigo engine property using the Configuration page.

##### To access a configuration category in the Configuration page

1. In the left part of the Configuration page, click on the tab that corresponds to the needed category, for example here click on the XML generation category tab:
{% include image.html file="guide_img/admin-console-11-selecting-a-category-tab-in-the-left-panel-on-config-page.png" caption="Figure 4 - 13: Selecting a category tab in the left panel on Config page" %}

The corresponding properties are displayed in the main area of the page:
{% include image.html file="guide_img/admin-console-12-category-properties-in-the-main-area.png" caption="Figure 4 - 14: Category properties in the main area" %}

The next procedure explains how to access the advanced properties of a category.

##### To access the advanced properties of a configuration category

1. Access the appropriate category using the procedure [To access a configuration category in the Configuration page](#to-access-a-configuration-category-in-the-configuration-page).
2. In the category view, click on the **Advanced Properties** section to expand it:
{% include image.html file="guide_img/admin-console-13-accessing-advanced-properties-on-config-page.png" caption="Figure 4 - 15: Accessing Advanced Properties on Config page" %}

The advanced properties of the currently selected tab are displayed below the **Advanced Properties** section:
{% include image.html file="guide_img/admin-console-14-advanced-properties-for-a-category.png" caption="Figure 4 - 16: Advanced properties for a category" %}

The next procedure explains how to edit a Convertigo engine property in the Configuration page.

##### To edit a Convertigo Engine setting using the Configuration page

**1**. Access the category tab that contains the setting you need to change by following one of the procedures [To access a configuration category in the Configuration page](#to-access-a-configuration-category-in-the-configuration-page) or [To access the advanced properties of a configuration category](#to-access-the-advanced-properties-of-a-configuration-category). For example, here we open the **Accounts and Security** category:

The tab opens (for example here the Accounts and Security tab):
{% include image.html file="guide_img/admin-console-15-accounts-and-security-tab.png" caption="Figure 4 - 17: Accounts and Security tab" %}

**2**. In the main area of the Configuration page, change the value of the engine property you want to edit in the corresponding field. (For example here we edit the **Admin username** field.)

**3**. Click on the **Save changes** button located at the top of the Configuration page:
{% include image.html file="guide_img/admin-console-16-setting-updated-parameters-and-saving-changes.png" caption="Figure 4 - 18: Setting updated parameters and saving changes" %}

A confirmation dialog appears to validate the changes:
{% include image.html file="guide_img/admin-console-17-confirmation-dialog.png" caption="Figure 4 - 19: Confirmation dialog" %}

**4**. Click on **Yes** to confirm and save.

The engine setting is updated. Beware that sometimes, the Convertigo engine needs to be restarted for the new property to be taken into account. This is specified on such properties documentation.

### Main parameters

Edit your Convertigo Server main parameters in Main parameters tab. This tab can be opened by following the procedure [To access a configuration category in the Configuration page](#to-access-a-configuration-category-in-the-configuration-page).

This tab includes an Advanced properties section that can be opened by following the procedure [To access the advanced properties of a configuration category](#to-access-the-advanced-properties-of-a-configuration-category).

In the Advanced properties section, configure the main advanced Convertigo configuration parameters.

- [Properties](#properties)
- [Advanced properties](#advanced-properties)


#### Properties

- **Convertigo Server local URL** : <a id="Convertigo-Server-local-URL"></a> local Convertigo Server URL, this URL informs Convertigo Server of its local access URL, including the domain or IP address of the server, and the listening port of the server (configured in the application server).
    - This URL is used by several functionalities of Convertigo Server and it is very important that it is correctly configured, otherwise these functionalities would not work correctly (for example: Call Sequence or Call Transaction steps not using internal invoke, Scheduler, WSDL generation, etc.). This URL should be configured at the end of the Convertigo Server installation.
    - In case of Convertigo Studio, this URL is used in addition to define the listening port of the embedded server, as well as for the transaction or sequence executions using the "Execute" functionality.

- **Convertigo Server endpoint URL** : <a id="Convertigo-Server-endpoint-URL"></a>public Convertigo Server URL, this URL informs Convertigo Server of its external access URL, including the domain or IP address of the server, and the listening port of the server (configured in the application server).
    - This URL is used by the SiteClipper to compute the right full links.

- **Maximum number of worker threads** : <a id="Maximum-number-of-worker-threads"></a>Maximum number of simultaneous worker threads Convertigo will open in the application server. Though there is no theoretical limit to this, some application servers seem to be unstable when too many worker threads are in use. Convertigo limits itself to prevent server collapse. 

{{site.data.alerts.note}}
<b>What are worker threads ?</b><br><br>
For every request sent to Convertigo, a thread of the application server (Tomcat by default) manages the request and transfer it to Convertigo. Convertigo engine creates a worker thread to execute the request. Once the request is performed, the <b>worker thread</b> is released and can be used again.<br><br>
The arbitrary limit set with the <b>Maximum number of worker threads</b> property is never exceeded. When this limit is reached, every new request to Convertigo is rejected (the Convertigo engine throws an Exception) until a <b>worker thread</b> has finished performing its request and is available for a new one.
{{site.data.alerts.end}}

- **Maximum number of contexts** : <a id="Maximum-number-of-contexts"></a>Maximum number of simultaneous contexts Convertigo will create. This parameter allows the Convertigo server to protect itself from massive context creation policies. Too many contexts created in a server could lead to OutOfMemory errors, resulting in completely blocked server. Convertigo limits its number of contexts to prevent server collapse. 

{{site.data.alerts.note}}
<b>What is the difference between contexts and worker threads ?</b><br><br>
For every request sent to Convertigo, a <b>context</b> is created (or re-used if the request specifies a context name). Inside this context, a <b>worker thread</b> is created by Convertigo engine to execute the request.<br>
Once the request is performed, the <b>worker thread</b> is released and can be used again by Convertigo engine, the <b>context</b> is not always released or re-used, it can remain open without requests to execute for a while (without worker thread working).<br><br>
The arbitrary limits set with the <b>Maximum number of worker threads</b> and <b>Maximum number of contexts</b> properties are not managing the same objects. They are not reached at the same time nor in the same conditions. Depending on the projects and environments, one of these properties or both may be used.<br><br>
When one of these limits is reached, every new request to Convertigo is rejected (the Convertigo engine throws an Exception) until a worker thread has finished performing its request or a context is destroyed and/or is available for a new request.
{{site.data.alerts.end}}

- **Git container (autoimport)** : <a id="Git-container"></a>When a project is deployed to a Convertigo server, the server checks the references of the project. If a reference contains the address of a __git__ repository, the server clones this repository and imports the referenced project.

    By default the project will be cloned in the __workspace/git__ directory, but you can override this by modifying the property.

    Since Convertigo 8.5, the address of the repository can be rewritten by the Git configuration of the server: see [Private Git references in a CI](../../programming-guide/devops/#private-git-references-in-a-ci-85).

- **Enable XSRF protection for Administration Console** : <a id="Enable-XSRF-Admin"></a>XSRF (Cross-Site Request Forgery) is a common attack used on web applications. This setting, enabled by default, protects your administration console. The protection is done by issuing a token for the lifetime of the session, which the console sends each time it calls an administration service. Scripts and tools that call the administration services send this token too: see [Administration API](../administration-api/).


- **Enable XSRF protection for projects** : <a id="Enable-XSRF-Projects"></a>XSRF (Cross-Site Request Forgery) is a common attack used on web applications. You can protect your PWA and Web applications by enabling this setting. The protection will be done by issuing a token for the lifetime of the session, which the application sends each time it calls the server.

{{site.data.alerts.note}}
Only applications Developed with Mobile Builder Convertigo 7.8.0 and further versions are compatible with XSRF protection.

Also, only applications developed with the Convertigo Angular, Vue or JS SDK version 3.0.9 or later support XSRF protection.
{{site.data.alerts.end}}



- **What this server builds** (`server_build`, 8.5+) : Tells whether the server compiles the Java sources of the projects, downloads the jars they declare, and builds the applications deployed without their build. `none` by default. See [What a server builds](../../reference-manual/convertigo-mbaas-server/javascript-objects-apis/#what-a-server-builds-85).

#### Advanced properties

- **Allow loading projects stored in the legacy XML format** : <a id="Allow-XML-project-loading"></a>Disabled by default since Convertigo 8.4.4. When disabled, only projects stored in the YAML format (`c8oProject.yaml`) are loaded; loading or deploying a legacy XML project (`<Project>/<Project>.xml`) fails and the engine log reports that the legacy XML format is disabled and that the `allow_xml_project_loading` property must be set to `true` to allow it. Enabling this property re-enables the legacy format and is persisted in `engine.properties`.

{{site.data.alerts.tip}}
Rather than keeping this property enabled, open the legacy project once in a Convertigo Studio: the Studio saves it in the YAML format, which is then accepted by every server.
{{site.data.alerts.end}}

- **Product version check** : Activated by default, this option enables the verification of Convertigo version number in projects that attempt to be deployed. This helps users not to deploy projects that were created in a greater version of Convertigo in an older version of Convertigo. Indeed, in this case, the projects may not be compatible, due to the add of objects or objects' properties in the software, that an older version of Convertigo cannot handle. In the opposite case, a new version of Convertigo is always compatible with older version, that makes projects to be importable in newer version of Convertigo, possibly including an automatic migration of projects if need be.

- **Use the Java Thread.stop() method in order to finish threads** (since 8.5, **Obsolete: request timeouts use cooperative interruption**) : When a transaction or sequence timeout is reached, its thread is gracefully stopped. In some case, the transaction/sequence thread is locked (by reading blocking socket, or whatever) and cannot be gracefully stopped. Enabling this property allows Convertigo to use the deprecated Thread.stop() method in these cases to end the transaction/sequence thread. **Keep it deactivated**: Java 20 and later, including the Java 25 of the Docker image, no longer support this method, so the thread is not stopped. Since Convertigo 8.5, this property has no effect.

- **Time allowed for pool management task in seconds (-1 for disable)** : This property defines the time in seconds allowed to the pool manager to start its contexts. If this time is reached, the pool manager does not start a new context and lets the context manager work before continuing its activities. Setting this property to -1 disables time checking: the pool manager starts all needed contexts before it lets the context manager work.
 
{{site.data.alerts.note}}
The pool manager is the entity that watches and starts contexts for connectors configured with pools. The pool manager shares the same thread as the context manager. While the pool manager is running, the context manager cannot do its tasks, like removing expired contexts.
{{site.data.alerts.end}}

- **Enable the compatibility mode for projects data (required for JSP usage); engine restart required** : Activate this option if you need to use an old Convertigo project using JSP pages in a new Convertigo Server. Indeed, some old projects may have used specific code in JSP pages of the project, to deliver content and functionalities to the client application. Since Convertigo 5.0, the JSP pages usage in Convertigo has been replaced by a JavaScript framework named Convertigo Weblib.
 
{{site.data.alerts.important}}
Beware that if you check this option, you will need to restart Convertigo engine for it to be taken into account.
{{site.data.alerts.end}}

- **Local working directory** (`local_work.directory`, 8.5+) : A fast local storage for the data the engine can rebuild, such as the packages of the applications it builds. Empty by default: this data stays in the workspace. Restart the engine after changing it. This property is not displayed in Convertigo Cloud. See [Local working directory](../installing-convertigo-server/#local-working-directory-85).

- **Use same JSESSIONID for sequences and steps** : This option, activated by default, makes the sequence automatically re-use the client session cookie (JSESSIONID) of its context as its own JSESSIONID, used in contexts created by Call Transaction and Call Sequence steps. This is useful mainly when a context has to be maintained between several transaction calls. 

{{site.data.alerts.note}}
Convertigo Server uses the client session cookie (JSESSIONID) as a parameter to build the contextId of requested object (transaction or sequence) executions. In case of a sequence execution, this sequence can call other transactions or sequences thanks to Call Transaction or Call Sequence steps. In this case, the sequence itself is seen as a client to Convertigo. This parameter is used in this case only.
{{site.data.alerts.end}}

- **Add XML encoding charset for SOAP requests** : This option, when activated, adds the following XML encoding charset declaration in client SOAP requests: 
{% highlight xml %}<?xml version="1.0" encoding="UTF-8"?>{% endhighlight %}

- **Throw HTTP 500 in case of unrecoverable servlet error** : When activated, this option makes Convertigo Server return an HTTP 500 response to the requesting client when an unrecoverable servlet error occurs (no available pool, busy server, unable to connect to target resource, etc.). Unchecking this option makes Convertigo Server answer an HTTP 200 response containing the same content in such cases.

- **Hide all error information** : When activated, errors are returned to clients without any detail, whatever the **Show error** properties below:
  - a requestable that fails returns an empty `error` element;
  - an unrecoverable servlet error is returned without the message and the class of the exception;
  - a service of the Administration Console that fails, including on an authentication failure, returns an empty response;
  - a request for a forbidden project file gets an empty response instead of a `403` error;
  - XML responses no longer contain the `Generated by Convertigo` comment.
  The errors are still written to the engine logs. This option is deactivated by default; see [Production deployment recommendations](../production-deployment-recommendations/) for a production server.

- **Throw HTTP 500 in case of SOAP fault** : This option, activated by default, makes Convertigo Server return an HTTP 500 response to the requesting SOAP client when a SOAP fault exception is thrown (by the project managing an error or by the Web service requester of Convertigo). Unchecking this option makes Convertigo Server answer an HTTP 200 response containing the same content in such cases.

When **Hide all error information** is deactivated, the following properties choose what the `error` element (or object, in JSON) of a response contains. This element describes the error of a requestable that fails, or the error built by an **Error structure** step. These properties apply to the responses sent to clients, not to the calls made inside the engine, such as a sequence calling a transaction. A value that is not shown is emptied, its element or attribute stays in the response; the context variables are removed.

- **Show error requestable information** : the `project`, `connector`, `transaction` and `sequence` attributes, which name the requestable that failed. Activated by default.

- **Show error context information** : the `context` element, which lists the text values stored in the context of the failed request; they can include sensitive data. Deactivated by default.

- **Show error type** : the `type` attribute: `c8o` for an engine error, `project` for an error raised by the project (an **Error structure** step, or an error of a SQL or XML HTTP transaction). Activated by default.

- **Show error code** : the `code` element: the code set by an **Error structure** step, `-1` otherwise. Activated by default.

- **Show error message** : the `message` element, the message of the error. Activated by default.

- **Show error detail** : the `details` element, such as the details set by an **Error structure** step. Activated by default.

- **Show error exception** : the `exception` element, the Java class of the exception. Deactivated by default.

- **Show error stacktrace** : the `stacktrace` element, the Java stack trace of the exception. Deactivated by default.

- **Automatically performs a dated zip backup of replaced projects** : When activated, this option makes Convertigo Server archive the deployed project version to a zip file with the date in the filename, next to a project folder, just before a new version is deployed. Deactivated by default since 8.4.0: activate it if you rely on these archives to restore a previous version, and remove the old ones from time to time.

- **CORS Policy** : Defines how `Access-Control-Allow-Origin` is resolved for CORS requests:
  - empty: disallow all
  - `=Origin`: use client `Origin` header
  - `url1#url2#url3`: allow if the client `Origin` matches one of the configured URLs
  This property can be overridden per project using the **CORS Origin** project property.

- **Delegate URL for extra functionality** : Defines an optional delegate endpoint URL for extra server-side functionality.

- **Automatically GC on low usage (every 10 min)** : When activated, Convertigo runs a periodic garbage collection on low engine usage.

### Accounts and security

Edit your Convertigo Server accounts in the **Accounts and Security** tab. This tab can be opened by following the procedure [To access a configuration category in the Configuration page](#to-access-a-configuration-category-in-the-configuration-page).

The following fields are editable:

- **Admin username** and **Admin password**: credentials used to access the Administration Console (default values are `admin/admin` on a default installation).
- **Allow anonymous access to /dashboard**: allows anonymous access to the dashboard when enabled.

#### Advanced properties

Advanced properties allow you to configure the password validation policy for administrator password changes:

- **Security Filter**: enables/disables password validation policy checks.
- **RegularExpression used to validate password change for Admin accounts**: defines the regular expression used to validate new admin passwords.
- **Instruction in case of RegularExpression failure for password change**: defines the message displayed when a password does not match the configured regular expression.

### Logs

Control your log settings under the Logs tab. This tab can be opened by following the procedure [To access a configuration category in the Configuration page](#to-access-a-configuration-category-in-the-configuration-page).

This tab includes an Advanced properties section that can be opened by following the procedure [To access the advanced properties of a configuration category](#to-access-the-advanced-properties-of-a-configuration-category). In the Advanced properties section, configure the advanced log settings.

This category lets you configure global logging behavior (outputs and verbosity) for the engine and tune advanced log behavior when needed.

Common log properties include:

- **Log into files**: enables/disables file log output.
- **Log into the standard console output**: enables/disables stdout log output.
- **Maximum number of characters per log message before truncation (-1 means unlimited)**: limits long message payloads.
- **Root logger**: sets the global logger level.
- **Admin logger**: sets the logger level for Administration Console runtime.
- **Audit context logger**: sets the logger level for audit context events.

The Logs tab also contains additional component-specific logger levels and appender settings. Keep default values unless you need targeted troubleshooting.

### Real-time activity monitoring

Edit your real-time monitoring settings under the Real-time activity monitoring tab. This tab can be opened by following the procedure [To access a configuration category in the Configuration page](#to-access-a-configuration-category-in-the-configuration-page).

Two options are available in this tab:

- **Display running connectors in monitor of Legacy connectors** : When activated, this option displays a graphical rendering of the legacy connectors currently in use in the active contexts of the Convertigo Server, in the Legacy connectors monitor.
 
{{site.data.alerts.note}}
The Legacy connectors monitor is a window that may be visible or not depending on the Convertigo Server installation. Both Windows and Linux based systems must meet specific requirements for this option to be effective. For more information, see the appendix <a href="../appendixes/#connector-monitoring-windows">Connector monitoring windows</a>.
{{site.data.alerts.end}}
 
{{site.data.alerts.important}}
Beware that if you check this option, you will need to restart Convertigo engine for it to be taken into account.
{{site.data.alerts.end}}

- **Trace in logs the screen dumps of the running Legacy connectors** : When activated, this option makes a text screen dump of each mainframe screen Convertigo detects in the legacy connectors currently in use in the active contexts. These screen dumps are output in context logger, it only works when context logger is activated at minimum INFO level.

### XML generation


Edit the parameters of XML generation of the transactions and sequences results in XML generation tab. This tab can be opened by following the procedure [To access a configuration category in the Configuration page](#to-access-a-configuration-category-in-the-configuration-page).

This tab includes an Advanced properties section that can be opened by following the procedure [To access the advanced properties of a configuration category](#to-access-the-advanced-properties-of-a-configuration-category). 

In the Advanced properties section, configure the advanced parameters of XML generation of the transactions and sequences results.

- [Properties](#properties-1)
- [Advanced properties](#advanced-properties-2)

#### Properties

- **Insert statistics in the generated document** : This option, when activated, adds statistics about the time of execution of the transaction or sequence in the output response. These statistics, which data accuracy is not guaranteed, are :
    - inserted as a commentary into the response (the syntax depends on the requester: XML, SOAP, etc. and are not available some times: for JSON requester for example)
    - and are visible only when calling the transaction or sequence from a client (not visible in Studio execution).

{{site.data.alerts.note}}
This property has nothing to do with the transaction/sequence's <b>Add statistics to response</b> property that can be edited for each transaction/sequence and does not have the same behavior in response.
{{site.data.alerts.end}}

#### Advanced properties

- **Set namespace aware** : Enables namespace-aware XML processing for sample generation and XML transformations.

- **Maximum number of elements for XML sample generation based on schema** : Defines the maximum number of generated XML elements when producing XML samples from a schema.

### HTTP client

Edit the parameters of the HTTP client in HTTP client tab. This tab can be opened by following the procedure [To access a configuration category in the Configuration page](#to-access-a-configuration-category-in-the-configuration-page).

- Maximal number of HTTP connections (from 1 to 65535) : This preference limits the total number of HTTP connections Convertigo can open using HTTP client. If more connections are needed, they are queued until a connection "slot" is available. This preference takes values between 1 and 65535 inclusive.
- Maximal number of HTTP connections per host (from 1 to 255) : This preference limits the total number of HTTP connections Convertigo can make using HTTP client to a single server. If more connections are needed, they are queued until a connection "slot" is available. This preference takes values between 1 and 255 inclusive. 

{{site.data.alerts.note}}
HTTP client is used in Convertigo in: HTTP connector, Site Clipper connector, HTML connector (to make the initial connector connection in stateless mode), HTTP statement.
{{site.data.alerts.end}}

### Network

Edit the network parameters in Network tab. This tab can be opened by following the procedure [To access a configuration category in the Configuration page](#to-access-a-configuration-category-in-the-configuration-page).

- **Enable negotiated HTTP compression for most text responses** (`net.gzip`) : <a id="http-compression-85"></a>Compresses the text responses (JSON, XML, HTML, JavaScript, CSS...) when the client accepts it. Activated by default. Since Convertigo 8.5, the engine supports Zstandard (`zstd`) and Brotli (`br`) in addition to `gzip`:
  - The `Accept-Encoding` header of the request decides. The encoding with the highest `q` value is used; if they are equal, the order is `zstd`, `br`, then `gzip`. Without a supported encoding, the response is not compressed.
  - A response already compressed, a file sent as an attachment or a partial request (`Range`) is sent as it is.
  - The responses have a `Vary: Accept-Encoding` header, for the caches between the client and the server.

    Deactivate this option to send every response uncompressed, for example when a reverse proxy compresses them. No option keeps `gzip` alone: for this, make the reverse proxy send `Accept-Encoding: gzip` to Convertigo.

- **Browser and shared cache lifetime in seconds for non-fingerprinted static resources; application HTML and fingerprinted assets use automatic policies** (`net.max-age`) : Sets the default static-file cache lifetime in seconds. Since 8.4.7, the default is **60** instead of **10**. HTML entry points, recognized fingerprinted files and the bundled Administration Console use the automatic policies described below.

- **Use DNS reverse search for finding host names** : If checked, this option makes Convertigo perform reverse DNS checks on client IP addresses. Resolved client names will then be used along with IP in log files and Connections page.

{{site.data.alerts.important}}
Check this option only if you are sure the Convertigo Server is able to reach a DNS server that serves reverse DNS requests, or response times will greatly deteriorate.
{{site.data.alerts.end}}

- **Maximum allowed size of a complete multipart request (in bytes). Value -1 indicates no limit** : This parameter allows to define the maximum allowed size of a multipart request to Convertigo, in bytes. Default value is -1, indicating that the request size is not limited.
- **Maximum allowed size of a single uploaded file (in bytes)** : This parameter allows to define the maximum allowed size of one uploaded file when sending a multipart request to Convertigo, in bytes. Default value is 10485760 (10 MiB). Since 8.4.8 it is stored under its own key, `net.upload.max_file_size`; a configuration that only sets `net.upload.max_request_size` keeps applying that value to each file.
- **Maximum total size of the files of one administration upload** (`net.upload.admin.max_size`, 8.4.8+) : Optional limit of the files of one upload to the administration console: project archives, bundles and imports, including the deployments from the Studio. Default value is -1: no limit, the reverse proxy or ingress in front of Convertigo limits the requests. When set, the request can exceed it by 1 MiB of multipart envelope, an upload over it is refused with HTTP 413, and with several instances it also applies to the requests that the console sends to another instance.

{{site.data.alerts.note}}
Since version 6.1.10, Convertigo allows to receive multi-part requests. The programmers can then develop forms that will be used to upload files to Convertigo as input variables of transactions/sequences.<br><br>
The transactions/sequences variables can be defined as a file upload using the <b>Is a file upload</b> property.
{{site.data.alerts.end}}

The reverse proxies, load balancers and ingress in front of Convertigo apply their own size limits and timeouts: see [Large files and timeouts](../large-files-and-timeouts/).

<a id="static-http-cache-847"></a>

#### Static HTTP cache policies (8.4.7+)

Convertigo applies the following browser and shared-cache policies to built
application files under `DisplayObjects/mobile` or `DisplayObjects/pwas`, and to
the bundled Administration Console and Dashboard files:

| Resources | Cache-Control policy |
| --- | --- |
| Recognized fingerprinted application, Admin and Monaco files (the filename contains a generated content hash) | `public, max-age=31536000, immutable` |
| Application and Admin HTML entry points, recognized bootstrap/configuration files, manifests and service workers | `no-cache, must-revalidate` |
| Other static application files without a fingerprint | `public, max-age=<net.max-age>, must-revalidate` (60 seconds by default) |
| Other bundled Admin/Dashboard static files without a fingerprint | `public, max-age=60, must-revalidate`, independently of `net.max-age` |

Since 8.4.9, the fingerprinted bundles of an application (for example
`main-GZ62CSQV.js`, `styles-L7DE6WN3.css`, their `.mjs` and `.map` variants) and the
fingerprinted files of a `media/` folder are recognized in any subfolder of
`DisplayObjects/mobile` and `DisplayObjects/pwas/<application>`, such as the
`scripts/` folder of the PWAs published by No Code Studio. Files of an `assets/`
folder are copied as is: they keep the `net.max-age` lifetime.

Stable Monaco JavaScript entry points also revalidate because they can reference
version-specific files. These policies preserve an explicit `Cache-Control`
header already set by the response, including `no-store` fallback policies. They
do not change sequence, transaction or REST response caching, or the server-side
requestable cache configured in the [Cache page](#cache-page).

`no-cache` allows a browser to keep a file, but requires it to check with the
server before reuse; an unchanged file can receive an HTTP `304` response without
being downloaded again. Fingerprinted files can be reused for a year because
their URLs change when their contents change.

After a server update, an open Admin or Dashboard page can still refer to an old
Svelte or Monaco file. When a required local file is confirmed missing (HTTP
`404` or `410`), a banner offers to **Reload** the page. Save your changes before
confirming: reloading can discard unsaved edits. The page address is preserved,
repeated reloads are limited to one per minute per tab, and backend execution
requests are not replayed automatically. A general network failure does not
trigger this missing-file recovery.

### Proxy

Configure the Convertigo Server unified proxy in the Proxy tab. This tab can be opened by following the procedure [To access a configuration category in the Configuration page](#to-access-a-configuration-category-in-the-configuration-page).

- **Proxy mode**: In this parameter, three different modes are available to configure the proxy:
    - *disabled*: No proxy.
    - *automatic*: Using this mode, it is possible to automatically configure the proxy through a proxy auto-configuration (PAC) file. The URL of this file has to be set in **Autoconfiguration** proxy url parameter. See [Auto-Configuring proxy](#auto-configuring-proxy).
    - *manual*: The proxy must be configured manually by filling different fields:
        - **Proxy port**: Port which has to be used by the proxy,
        - **Proxy host**: Address of the proxy server,
        - **Do not apply proxy settings on**: In this field, it is possible to configure the domains to which the proxy should not be applied: full host names, separated by commas without spaces, for example `localhost,127.0.0.1,intranet.example.com`.

- **Proxy authentication method**: This parameter allows to choose what authentication method the proxy should use. The value is to be chosen amongst the following values:
    - *anonymous*
    - *basic*
    - *NTLM*
- **Username** and **Password**: Finally, these parameters allow to set the credentials to be used by the proxy. 
{{site.data.alerts.note}}
Since version 6.0, Convertigo includes a unified HTTP proxy for the following connectors: HTML connector, HTTP connector and Site Clipper connector.<br><br>
Previously, each connector had its own proxy configuration, configured through its properties. Now that the proxy is unified, only one configuration exists for these connectors.<br><br>
The proxy configuration set thanks to this administration page will be used by all HTTP, HTML and Site Clipper connectors of all Convertigo projects on the server.<br><br>
The server also uses it to clone and update the referenced projects whose Git address starts with <code>http://</code> or <code>https://</code>: in <em>manual</em> mode, and since 8.4.10 in <em>automatic</em> mode.<br><br>
If the proxy asks for a <em>Basic</em> authentication, Java does not send the credentials for an <code>https://</code> address by default, and the clone fails with the status 407. Start Java with the <code>-Djdk.http.auth.tunneling.disabledSchemes=</code> option, with nothing after the equals sign, to send them.
{{site.data.alerts.end}}

**Examples**

##### Configuring a proxy with basic authentication

1. Proxy mode: *manual*
2. Proxy port: *3128*
3. Proxy host: *192.168.100.9*
4. Proxy authentication method: *basic*
5. Username: *steph*
6. Password: *123*

In case of NTLM authentication, if the proxy is related to LDAP, the username must be preceded by domain name.

##### Auto-Configuring proxy

1. Proxy mode: automatic
2. Autoconfiguration proxy url: http://192.168.100.141:18080/qualif/proxy.pac

The PAC file can also be a file of the server: enter its path, or a `file:/` URL. Its
`FindProxyForURL` function chooses the proxy of each destination:

```javascript
function FindProxyForURL(url, host) {
    if (isPlainHostName(host) || dnsDomainIs(host, ".example.com")) {
        return "DIRECT";
    }
    return "PROXY proxy1.example.com:3128; PROXY proxy2.example.com:3128; DIRECT";
}
```

Since 8.4.8, Convertigo reads the entries of the answer in order. It supports
`PROXY host:port` and `DIRECT`, skips the other ones (`SOCKS`, `HTTPS`...) with a
warning in the log, and connects directly when no entry can be used. The connectors use
the first supported entry. The commands started by Convertigo, described below, try the
next entries when a proxy cannot be reached.

When the PAC file cannot be read, Convertigo connects directly and logs a warning. Set
the `cems.ProxyManager` logger to `DEBUG` to see the answer of the PAC file for each URL.

##### Proxy of the commands started by Convertigo

Convertigo runs external commands such as `npm`, for example to build an application.
`npm` uses the proxy of this page in *manual* mode, with the *NTLM* authentication too
since 8.4.2. Since 8.4.8, all the commands that Convertigo runs to build an application use
it, in *manual* and *automatic* modes. There is nothing to configure for `npm`: Convertigo
gives these commands the address of a local relay in the `HTTP_PROXY` and `HTTPS_PROXY`
environment variables, with your exclusions in `NO_PROXY`, and the relay connects to your
proxy. The username and the password of the proxy are not given to the commands.

The commands of your **Process execute** steps do not receive these variables: set the proxy
in the command, or in the **Environment parameters** property of the step.

##### Git projects

Convertigo clones and updates the projects referenced by a Git URL without an external
command. These connections use the proxy in *manual* mode only: in *automatic* mode, they are
direct, whatever the PAC file answers. If the server cannot reach the Git repository
directly, use the *manual* mode.

### SSL

Edit the communication security parameters in SSL tab. This tab can be opened by following the procedure [To access a configuration category in the Configuration page](#to-access-a-configuration-category-in-the-configuration-page).

- **SSL debug output (requires JVM restart); only available for HTTP connectors** : This option, when activated, makes the Java machine write traces about SSL dialogs in Convertigo in *stdout* console.

{{site.data.alerts.note}}
SSL dialogs are used in Convertigo in every connector trying to reach the host it is configured to connect to using SSL, i.e. when the connector's SSL mode property is checked.
{{site.data.alerts.end}} 

{{site.data.alerts.important}}
If you activate this option, you will have to restart the Java machine as it is the one writing traces, it does not take the property into account directly.
{{site.data.alerts.end}}

- **SSL issuers** : This parameter allows to enter a list of SSL issuers to be added to the standard issuers list, used to validate client certificates.

{{site.data.alerts.note}}
The Certificates page of the Administration Console defines certificates positioned on projects requiring them. When Convertigo tries to validate a client certificate, this certificate is validated by a list of issuers. These issuers have to be known for the certificate to be validated completely. The standard list of issuers may be incomplete, this is why this property exists.
{{site.data.alerts.end}}

### Cache

Edit the cache parameters in Cache tab. This tab can be opened by following the procedure [To access a configuration category in the Configuration page](#to-access-a-configuration-category-in-the-configuration-page).

- **Cache manager class** : This parameter allows you to override the cache management Java class by a class of your own in case of file cache type set in the Cache page of the Administration Console.

{{site.data.alerts.important}}
Beware that this option has to be used by very advanced users, or on the advice of the Convertigo team. Otherwise, this could lead to a non-functioning cache feature.
{{site.data.alerts.end}}

- **File cache directory** : This parameter defines the folder where cache files have to be saved, in the case of file cache type set in the Cache page of the Administration Console.

{{site.data.alerts.note}}
Two cache types can be chosen, file or database. For more information on the Cache page of the Administration Console, <a href="#cache-1">see Cache</a>.
{{site.data.alerts.end}}

- **Cache scan delay (in seconds)** : This parameter defines the time in seconds to wait between two cache cleaning processes. It is taken into account for both file and database cache types.

{{site.data.alerts.note}}
Cache cleaning process is the deletion of expired cache entries, found using the expiry date of the cache entry.
{{site.data.alerts.end}}

- **Disable Cache** : This option, when activated, deactivates cache feature for the whole server. The running projects can then be tested out of any cache environment.

- **Allow to cache responses in memory until the next GC** : Allows caching responses in memory using weak references, until the next garbage collection.

### Analytics

Configure analytics persistence and Google Analytics integration in the Analytics tab. This tab can be opened by following the procedure [To access a configuration category in the Configuration page](#to-access-a-configuration-category-in-the-configuration-page).

Since 8.4.7, each active analytics ticket manager uses a separate bounded queue.
The engine property `billing.queue.capacity` defaults to `100000` tickets per
manager and is not displayed in this tab. See [Analytics queues](../appendixes/#analytics-queues-847)
for configuration, overflow handling and shutdown behavior.

This tab includes an Advanced properties section that can be opened by following the procedure [To access the advanced properties of a configuration category](#to-access-the-advanced-properties-of-a-configuration-category). 
In the Advanced properties section, configure the advanced parameters of the analytics feature, i.e. all properties defining the database into which the tickets are stored.

- [Properties](#properties-2)
- [Advanced properties](#advanced-properties-3)

#### Properties

- **Enable persistence analytics (JDBC)** : Enables persistence of analytics data into a JDBC database.

- **Enable google analytics** : Enables Google Analytics tracking integration.

{{site.data.alerts.note}}
The analytics feature in Convertigo server consists in writing in a database one entry, also known as <b>ticket</b>, for each executed transaction or sequence, including its name, relative information, as well as a <b>"score"</b> calculated depending on the connector type. For more information on the analytics feature, see the appendix “Analytics in Convertigo Server”.<br><br>
Technically, Convertigo uses Hibernate to connect to this database. The following properties, that allow configuring the connection to the analytics database, are based on Hibernate configuration.<br><br>
For more information, <a href="https://hibernate.org/orm/documentation/">see the Hibernate documentation</a>.
{{site.data.alerts.end}}

#### Advanced properties

- **Persistence SQL Dialect** : This parameter defines the Hibernate SQL dialect used by JDBC analytics persistence.

{{site.data.alerts.note}}
For more information on the Hibernate Dialects, <a href="https://hibernate.org/orm/documentation/">see the Hibernate documentation</a>.
{{site.data.alerts.end}}

- **Persistence JDBC driver** : JDBC driver used to connect to the analytics database.

{{site.data.alerts.note}}
Other drivers than those existing for SQL connector may be used. They only have to be installed in Convertigo before use.<br>
Request for Convertigo support for installing a new SQL driver in Convertigo.
{{site.data.alerts.end}}

- **Persistence JDBC URL** : JDBC URL used to connect to the analytics database.

- **Persistence JDBC username** and **Persistence JDBC password** : Credentials used to connect to the analytics database.

- **JDBC max retry on connection failed** : Defines the number of retries when a JDBC connection fails.

- **Google Analytics Measurement ID** : Measurement identifier for Google Analytics integration.

- **Google Analytics API Secret** : API secret used for Google Analytics measurement protocol requests.


{{site.data.alerts.note}}
For more information on the Hibernate JDBC configuration, <a href="https://hibernate.org/orm/documentation/">see the Hibernate documentation</a>.
{{site.data.alerts.end}}

### Notifications

Enable the notifications feature in Notifications tab. This tab can be opened by following the procedure [To access a configuration category in the Configuration page](#to-access-a-configuration-category-in-the-configuration-page).

This tab includes an Advanced properties section that can be opened by following the procedure [To access the advanced properties of a configuration category](#to-access-the-advanced-properties-of-a-configuration-category). 
In the Advanced properties section, configure the advanced parameters of the notifications feature.

- [Properties](#properties-3)
- [Advanced properties](#advanced-properties-4)

#### Properties

- **Notify project deployment** : This option, when checked, enables email notifications about project deployments on the Convertigo Server.

{{site.data.alerts.important}}
Beware that checking this option requires filling the Advanced properties.
{{site.data.alerts.end}}

#### Advanced properties

- **Target email** : this property defines the email address to which notifications will be sent.
- **Sender email** (8.4.3+) : this property defines the sender of the notifications, default is `noreply@convertigo.com`. Many SMTP servers require an address of your domain.
- **Subject prefix** (8.4.3+) : this property defines the text at the start of the subject, default is `[convertigo]`. Use it to tell your servers apart, for example `[production]`.
- **Project URL prefix** (8.4.3+) : this property defines the public address of the server, for the link to the project in the message, for example `https://convertigo.example.com/convertigo`. When empty, the **Convertigo Server endpoint URL** is used, or the **Convertigo Server local URL**.
- **SMTP host** : this property defines the SMTP server that sends the notifications.
- **SMTP port** : this property defines the port of the SMTP server, default is 465.
- **SMTP user** : this property defines the username on the SMTP server.
- **SMTP password** : this property defines the password on the SMTP server.

### Mobile builder

Edit the mobile builder parameters in Mobile builder tab. This tab can be opened by following the procedure [To access a configuration category in the Configuration page](#to-access-a-configuration-category-in-the-configuration-page).

This tab includes an Advanced properties section that can be opened by following the procedure [To access the advanced properties of a configuration category](#to-access-the-advanced-properties-of-a-configuration-category). 
In the Advanced properties section, configure the advanced parameters of the mobile builder feature.

- [Properties](#properties-4)
- [Advanced properties](#advanced-properties-5)

#### Properties

- **<b>Mobile builder authentication</b> token** : This property defines the authentication token of the Mobile builder account to use to build the mobile application. The Mobile builder account is nothing more than a PhoneGap build account. It is referenced now by an authentication token. When building a mobile application, a Mobile builder account (PhoneGap build account) is mandatory. Convertigo provides one by default, used by default in Convertigo engine. This **Mobile builder authentication token** property allows you to define your own <b>Mobile builder authentication</b> token. It will be used by default for all mobile applications built by the Convertigo. It can still be overridden by the **Mobile builder authentication token** property in each Mobile application object in Convertigo projects.

{{site.data.alerts.note}}
The Convertigo mobile builder platform performs mobile application build thanks to PhoneGap build platform. Once a PhoneGap build account is configured thanks to the <b>Mobile builder authentication</b> token, do not forget to configure all mobile platforms certificates and keys in accordance. Find below the documentation of properties that need to be filled for mobile platforms certificates and keys.
{{site.data.alerts.end}}

- **Android certificate title, Android certificate password** and **Android keyStore password** : These properties define the Android certificate to use for building Android mobile applications. When building a mobile application for Android platform, an Android certificate (including title and password) is mandatory. When using default Convertigo's Mobile builder account, Convertigo's Android certificate is used. When using your own Mobile builder account, default PhoneGap Android certificate is used. These **Android certificate title, Android certificate password** and **Android keyStore password** properties allow to override the defaults Android certificate title, password and keystore password. They will be used by default for all Android mobile applications built by the Convertigo. They can still be overridden by the **Android certificate title, Android certificate password** and **Android keyStore password** properties in each Android mobile platform object in Convertigo projects.

{{site.data.alerts.note}}
The Android certificate is linked to the PhoneGap build account. Be aware to configure the <b>Mobile builder authentication token</b> and the <b>Android certificate</b> accordingly: the <b>Android certificate</b> must be one of the "Signing keys" declared in the PhoneGap build account.
{{site.data.alerts.end}}


- **iOS certificate title** and **iOS certificate password** : These properties define the iOS certificate to use for building iOS mobile applications. When building a mobile application for iOS platform, an iOS certificate (including title and password) is mandatory. When using default Convertigo's Mobile builder account, Convertigo's iOS certificate is used. When using your own Mobile builder account, default PhoneGap iOS certificate is used. These **iOS certificate title** and **iOS certificate password** properties allow to override the defaults iOS certificate title and password. They will be used by default for all iOS mobile applications built by the Convertigo. They can still be overridden by the **iOS certificate title** and **iOS certificate password** properties in each iOS mobile platform object in Convertigo projects.

{{site.data.alerts.note}}
The iOS certificate is linked to the PhoneGap build account. Be aware to configure the <b>Mobile builder authentication token</b> and the <b>iOS certificate</b> accordingly: the <b>iOS certificate</b> must be one of the "Signing keys" declared in the PhoneGap build account.
{{site.data.alerts.end}}


#### Advanced properties

- **Mobile builder platform URL** : This property defines the URL of the Convertigo mobile builder platform to use when building the mobile applications. This platform is delivered by Convertigo and should not be modified.

{{site.data.alerts.important}}
<b>Beware that this option has to be used by very advanced users, or on the advice of the Convertigo team. Otherwise, this could lead to a non-functioning mobile builder feature.</b>
{{site.data.alerts.end}}

### Full sync

Open **Config > FullSync**, or follow the procedure [To access a configuration category in the Configuration page](#to-access-a-configuration-category-in-the-configuration-page).

- **Use PouchDB for FullSync (prefer CouchDB for production)** enables local PouchDB. It is on by default in desktop Studio and off by default on a Server. Use CouchDB for production FullSync.
- **Couch DB URL for FullSync**: This property defines the URL of the Couch DB server used by Convertigo as the main repository for data replication.
- **Couch DB username for FullSync**: This property defines the default username used by Convertigo for synchronization operations
- **Couch DB password for FullSync**: This property defines the default password used by Convertigo for synchronization operations

{{site.data.alerts.note}}
Couch DB URL property is set to <b>http://127.0.0.1:5984</b> as default value.

Couch DB username and password properties are set to <b>empty</b> as default values.
{{site.data.alerts.end}}

#### Advanced properties

- **Couch DB prefix for all FullSync databases**: This property defines a prefix for the real CouchDB DB name for each FullSync connectors of the server. Set to **myprefix**, the **myfs** FullSync connector will be **myprefix_myfs** CouchDB database. Useful for a shared CouchDB cluster; acts like a **namespace**. Empty prefix means no prefix at all.

{{site.data.alerts.important}}
<b>Prefix name must respect CouchDB database restriction:</b>
<ul><li>Name must begin with a lowercase letter (a-z)</li>
<li>Lowercase characters (a-z)</li>
<li>Digits (0-9)</li>
<li>Any of the characters _, $, (, ), +, -, and /</li></ul>
{{site.data.alerts.end}}

### Session management

Edit the session parameters in Session management tab. This tab can be opened by following the procedure [To access a configuration category in the Configuration page](#to-access-a-configuration-category-in-the-configuration-page).

- **Server-side store for session data (tomcat, redis)** : Chooses where server-side session data is stored.
- **Redis topology for sessions and contexts (single, sentinel)** (`session.redis.topology`, 8.4.7+) : Selects a single Redis endpoint or master discovery through Redis Sentinel. The default is `single`.
- **Redis Sentinel monitored master name (required in sentinel mode)** (`session.redis.sentinel.master`, 8.4.7+) : Name of the master group declared in Sentinel. Empty by default; required for the `sentinel` topology.
- **Redis Sentinel seed nodes** (`session.redis.sentinel.nodes`, 8.4.7+) : Comma-separated `host:port` addresses used to discover the master and other Sentinels. Empty by default; required for the `sentinel` topology. Whitespace separators and bracketed IPv6 addresses such as `[2001:db8::1]:26379` are also accepted. Do not include credentials in these addresses.
- **Redis Sentinel ACL username (optional, distinct from the Redis data username)** (`session.redis.sentinel.username`, 8.4.7+) : Optional username for Convertigo to authenticate to Sentinel. Empty by default; independent of the Redis data username.
- **Redis Sentinel password** (`session.redis.sentinel.password`, 8.4.7+) : Optional password for Convertigo to authenticate to Sentinel. Empty by default; when Sentinel requires authentication, an empty value uses the Redis data password instead. A separate Sentinel password can be configured.
- **Redis hostname used by the session manager in single mode** (`session.redis.host`) : Defines the Redis host for the `single` topology. The default is `localhost`. Ignored in `sentinel` mode.
- **Redis port used by the session manager in single mode** (`session.redis.port`) : Defines the Redis port for the `single` topology. The default is `6379`. Ignored in `sentinel` mode.
- **Redis username (optional)** (`session.redis.username`) : Optional username for Convertigo to authenticate to Redis data nodes (master and replicas).
- **Redis password (optional)** (`session.redis.password`) : Password for Convertigo to authenticate to Redis data nodes. Protect Redis with authentication in production.
- **Redis logical database index** : Redis logical database index used for session storage.
- **Enable SSL/TLS for Redis data nodes and Sentinel connections** (`session.redis.ssl`) : Enables SSL/TLS for all Redis data and Sentinel connections. The default is `false`. The existing `session.redis.ssl.*` truststore, client keystore, certificate verification and protocol settings apply to both services.
- **Redis command timeout in milliseconds** : Command timeout used for Redis operations.
- **Redis key prefix for stored sessions** : Prefix added to Redis keys storing sessions.
- **Name of the HTTP cookie carrying the session token** : Name of the session cookie exposed to clients.
- **Default session TTL in seconds when no timeout is specified** : Default session lifetime when no explicit timeout is set.
- **When Redis is unreachable at startup: none (retry until reachable, not ready meanwhile) or tomcat (local sessions until restart)** (`session.redis.startup.fallback`, 8.4.7+) : Advanced property. The default is `none`. See [Redis unreachable](#redis-unreachable-847).
- **Seconds Redis can be unreachable, once connected, before the supervision reports the session store as KO** (`session.redis.readiness.grace`, 8.4.7+) : Advanced property. The default is `60`. See [Redis unreachable](#redis-unreachable-847).
- **Keep on its instance a session attribute or a context value that fails its Redis serialization, and pin its session to that instance** (`session.redis.pin_on_serialization_failure`, 8.4.10+) : Advanced property. The default is `false`. See [Keeping a session on one instance](#keeping-a-session-on-one-instance-8410).
- **Enable runtime synchronization between instances sharing the same workspace** (`session.shared_workspace.sync.enabled`) : Advanced property. Applies on each instance the changes made by the other instances sharing its workspace. The default is `false`. See [Instances sharing a workspace](#instances-sharing-a-workspace).
- **Disable SSL certificate validation for internal admin forwarding** : Disables certificate validation for internal admin forwarding only.

{{site.data.alerts.note}}
Since Convertigo 8.4.4, Redis-backed sessions preserve <code>java.util.Properties</code> and W3C DOM values (<code>Document</code>, <code>Element</code>, <code>Node</code>, <code>NodeList</code>) stored as session attributes. Restored DOM values are detached copies of the original nodes.
{{site.data.alerts.end}}

#### Redis Sentinel (8.4.7+)

Select `redis` as the session store and `sentinel` as the Redis topology to connect
to an externally managed Redis/Sentinel deployment. The default `single` topology
keeps the existing behavior. The Sentinel properties are advanced Session
management settings; follow the procedure [To access the advanced properties of
a configuration category](#to-access-the-advanced-properties-of-a-configuration-category)
to display them.

For example, the non-secret JVM connection settings are:

```text
-Dconvertigo.engine.session.store.mode=redis
-Dconvertigo.engine.session.redis.topology=sentinel
-Dconvertigo.engine.session.redis.sentinel.master=mymaster
-Dconvertigo.engine.session.redis.sentinel.nodes=sentinel-0.redis.svc.cluster.local:26379,sentinel-1.redis.svc.cluster.local:26379,sentinel-2.redis.svc.cluster.local:26379
```

Also configure `session.redis.password` for the protected Redis data nodes and,
if Sentinel uses different credentials, `session.redis.sentinel.password` and its
optional ACL username. These passwords authenticate two separate connections:
**Convertigo to Redis data nodes** and **Convertigo to Sentinel**. They are not the
Convertigo administration password or the server cryptographic passphrase.
Sentinel's own credentials for monitoring Redis (`sentinel auth-user` and
`sentinel auth-pass`) are configured on the Redis/Sentinel deployment, not in
Convertigo. Keep secrets out of source control and logs; JVM arguments can be
logged by the server launcher. Restart the server after changing its Redis
deployment configuration.

{{site.data.alerts.important}}
The current Redisson client does not support password-protected Sentinel when
Redis data nodes have no password. Convertigo explicitly rejects this
configuration. Use authenticated Redis data nodes in production; their password
and the Sentinel password may be different. Both services without password
authentication are supported; reserve unprotected deployments for appropriately
isolated test environments.
{{site.data.alerts.end}}

Existing database, command timeout, connection pool and key prefix settings remain
applicable in Sentinel mode. Reads and subscriptions use the current master.
Convertigo follows master promotion without restarting its Redis clients; sessions,
contexts, context locks, in-flight request markers and cluster discovery use this
same client. The administration service `engine.ListInstances` reports the
configured topology, monitored master name, seed nodes, current master address and
Redis reachability. Requests can wait or fail during election.

{{site.data.alerts.warning}}
Redis replication is asynchronous. A promoted replica can lose acknowledged
writes that had not yet replicated, including session changes, locks and in-flight
request markers. Sentinel does not guarantee exactly-once business execution;
retry-sensitive operations need application-level protection.
{{site.data.alerts.end}}

All advertised addresses, including promoted replicas and discovered Sentinels,
must be reachable from Convertigo. With TLS/mTLS, all nodes must expose TLS and
trust the configured client certificate where required. With strict certificate
verification, each advertised hostname or IP address must match its certificate.
Mixed plaintext/TLS data and Sentinel topologies are not supported.

Unless configured otherwise, Sentinel advertises the master, the replicas and the
other Sentinels by IP address, while certificates usually list host names. With
the default `STRICT` verification, the connection is then refused and the server
log shows `No subject alternative names matching IP address ...`. Make every node
advertise a host name present in its certificate, for example the stable DNS name
of each pod on Kubernetes:

```text
# on each Redis node
replica-announce-ip redis-1.redis-headless.<namespace>.svc.cluster.local

# on each Sentinel
sentinel resolve-hostnames yes
sentinel announce-hostnames yes
sentinel announce-ip sentinel-1.redis-headless.<namespace>.svc.cluster.local
```

A tested Kubernetes example (Redis and Sentinel in mTLS with the CloudPirates Redis
chart, Convertigo chart values, rolling procedure and measured failover times) is
available in the [Convertigo Helm repository](https://github.com/convertigo/convertigo-helm/tree/master/examples/redis-sentinel).

If the Redis deployment cannot advertise host names, set
`session.redis.ssl.verification.mode=CA_ONLY`: the certificate chain is still
validated and mTLS still requires the client certificate, but the host name is not
checked.

The time Redis stays unavailable during a failover mainly depends on the Sentinel
`down-after-milliseconds` and `failover-timeout` settings. Sessions already
replicated to the promoted replica are kept: users stay signed in.

The [Convertigo Helm chart](https://github.com/convertigo/convertigo-helm/tree/master/stable/convertigo)
exposes these client settings under `sessionStore.redis.topology` and
`sessionStore.redis.sentinel.*`. Set `sessionStore.mode=redis` and
`redis.enabled=false`, and select a Convertigo image supporting Sentinel (8.4.7+).
Deploy Redis/Sentinel using a dedicated chart or an existing Sentinel service;
the Convertigo chart does not install Sentinel. A production topology should have
at least three Sentinels with quorum two, Redis replicas and nodes distributed
across failure domains. See the [Redis Sentinel documentation](https://redis.io/docs/latest/operate/oss_and_stack/management/sentinel/).

#### Redis unreachable (8.4.7+)

When `redis` is the session store, the `engine.Supervision` service
(`/convertigo/admin/services/engine.Supervision`) reports the state of the store
in a `convertigo.session.store` line:

- `OK`: sessions are stored in Redis (also reported with the `tomcat` store);
- `KO`: Redis is not usable, the instance should not receive traffic;
- `DEGRADED`: the instance uses local sessions after a failed startup (`tomcat` fallback).

If Redis cannot be reached when Convertigo starts, `session.redis.startup.fallback`
selects the behavior. It is an advanced Session management property, applied when
the session store starts, and can also be set as a JVM option
(`-Dconvertigo.engine.session.redis.startup.fallback=tomcat`).

| Value | Behavior |
| --- | --- |
| `none` (default) | Convertigo retries in background (increasing delay, up to 30 seconds) and reports `KO`. Requests that need a session receive an HTTP `503` with a `Retry-After` header; stateless requests are served. Once Redis is reachable, Convertigo uses it without restart, reports `OK` and shares its sessions with the other instances. |
| `tomcat` | No retry: Convertigo keeps its sessions in memory until it is restarted and reports `DEGRADED`. Sessions are not shared with the other instances: use it only with a single instance or sticky sessions. |

Once connected, Convertigo keeps reporting `OK` while Redis is unreachable for less
than `session.redis.readiness.grace` seconds (60 by default), so that a Sentinel
failover does not remove every instance from the load balancer; it then reports
`KO` until Redis is reachable again. A load balancer or a readiness probe removes the
instance after this delay plus its own failure threshold. For the requests received
during this time, see [Requests during a Redis outage](#requests-during-a-redis-outage-8410).

Use this line for the readiness of the instance, not for its liveness: restarting
Convertigo does not make Redis reachable. The
[Convertigo Helm chart](https://github.com/convertigo/convertigo-helm/tree/master/stable/convertigo#redis-unreachable-at-startup)
configures its readiness probe this way and exposes these settings as
`sessionStore.redis.startupFallback` and `sessionStore.redis.readinessGrace`.

#### Requests during a Redis outage (8.4.10+)

Since 8.4.10, a request that needs Redis while it does not answer (timeout,
connection refused or lost, server starting or changing role) receives an HTTP
`503`, instead of a new empty session or an unrelated error:

```text
HTTP/1.1 503
Retry-After: 10
Content-Type: text/plain;charset=UTF-8

Session store unavailable, retry later
```

This applies to every entry point: project requests, REST API, SOAP, FullSync and
administration services. The session of the client and its cookie are left as they
were: once Redis answers again, the client continues with the same session. Nothing
changes with the `tomcat` store.

What to do on the client side:

- Send the request again after the delay given by `Retry-After`. A short Redis
  failover can give a few `503` responses.
- Do not repeat blindly a request that writes data: the `503` can come at the end of
  a request that has already done its work. Check the result first, or make the
  request safe to run twice.
- If the request was using a
  [SQL transaction left open](../../programming-guide/backend-developers/#keeping-a-sql-transaction-open),
  send a `ROLLBACK` before starting again.

For example, `curl` waits for the `Retry-After` delay by itself:

```shell
curl --retry 3 "https://convertigo.example.com/convertigo/projects/MyProject/.json?__sequence=GetProducts"
```

A script of a sequence that catches the failure does not change the response: the
client still receives the `503`. On the server, look for `RedisHealth` in the engine
log to find when Redis became unreachable, and why.

#### Projects loading and readiness (8.4.7+)

The same `engine.Supervision` response also reports `convertigo.projects=KO`
while the server loads or migrates the projects in its workspace, then
`convertigo.projects=OK` when loading has finished. A readiness probe must wait
for this line as well as the engine and session store: a running engine cannot
yet serve a project still being loaded. Studio and CLI modes, which do not run
this background loading phase, report `OK`.

Since 8.4.9, a request on a project still being loaded at the engine start waits for
the end of its loading, one minute at most, instead of failing at once.

The Convertigo Helm chart waits while `convertigo.projects=KO`, while remaining
compatible with older images that do not report this line. The supervision HTTP
status alone is not a readiness verdict: the service remains available for
liveness and diagnosis during project loading or Redis startup retries.

#### Instances sharing a workspace

Several Convertigo instances can share one workspace, for example the pods of the
Convertigo Helm chart on a shared volume. Enable
`session.shared_workspace.sync.enabled` on each instance so that a change made on
one of them applies to the others within a few seconds: projects deployed,
reloaded or deleted, users and roles, global symbols, engine properties, cache
settings and, since 8.4.9, license keys. The
[Convertigo Helm chart](https://github.com/convertigo/convertigo-helm/tree/master/stable/convertigo)
sets this property with `sharedWorkspaceSync.enabled`.

Since 8.4.9, changes made in a row on several instances, for example behind a
round-robin load balancer, are all kept: an instance takes into account the
changes of the other instances before saving its own.

Some shared storages, such as NFS with the default client options or s3fs, show a
file written by another instance with a delay. Since 8.4.9, an instance applies a
change once it reads the new version of the file; after one minute, it applies the
change anyway and logs a warning. A project that reads files written by another
instance can wait for them: see
[Reading a file written by another instance](../../programming-guide/backend-developers/#reading-a-file-written-by-another-instance-849).

#### Keeping a session on one instance (8.4.10+)

With the `redis` session store, any instance can serve any request of a session. Some
work exists on one instance only: a running process, an open file, a Java object that
cannot be stored in Redis. Since 8.4.10, a project can pin the session to the instance
that holds this work. The requests of the session then reach this instance, whichever
instance the load balancer chooses, without sticky sessions.

For example, in a **Sequence JS** step of the sequence that starts the work:

```javascript
if (!context.pinInstance("export")) {
    log.debug("No pin: the sessions are not in Redis, or the request has no session");
}
```

And in the sequence that ends it:

```javascript
context.unpinInstance("export");
```

Without the `redis` store, these calls do nothing: the same project runs on a single
server.

`context.pinInstance("export")` pins the session for the current project. The long
form `context.pinInstance(name, projects, reason, onLost)` chooses:

- `projects`: names separated by commas, or an empty text for every project;
- `reason`: a free text;
- `onLost`: the behavior when the instance has stopped.

| `onLost` | When the instance has stopped |
| --- | --- |
| `error` (default) | The requests receive an HTTP `502`, with the `X-C8O-Instance-Unreachable` header. |
| `release` | The pin is removed and another instance serves the request. The response has the `X-C8O-Instance-Released` header, and `context.getReleasedInstance(name)` returns the lost instance: the project can tell the user, or start the work again. |

```javascript
// every project of the session, and go on with another instance if this one stops
context.pinInstance("export", "", "Export in progress", "release");
```

Good to know:

- The pin applies to the project URLs (`/convertigo/projects/...`). The files of the
  applications (`DisplayObjects`) and the REST API (`/convertigo/api/...`) are served
  by the instance chosen by the load balancer.
- The instances must be able to call each other over HTTP.
- A session can have several pins, with different names. A new pin replaces the pin of
  the same name.
- Remove the pin as soon as the work is over: a pinned session does not benefit from
  the other instances.

By default, a session attribute or a context value that cannot be stored in Redis is
not available to the next requests. With `session.redis.pin_on_serialization_failure`
set to `true`, Convertigo keeps the value on its instance and pins the session there,
for every project. If this instance stops, the requests of the session receive an HTTP
`502`. Prefer values that Redis can store, such as texts, numbers and JSON.

The methods are listed in the
[Context API](../../reference-manual/convertigo-mbaas-server/javascript-objects-apis/#context-api-documentation).

## Connections

The left menu contains a link to the **Connections** page. This page displays real-time activity on the Convertigo Server.
This section introduces the Connections page and its main areas:

- [Connections page](#connections-page)
- [Connections table](#connections-table)

### Connections page

The Connections page displays global counters, active HTTP sessions, and active contexts.

{% include image.html file="guide_img/admin-console-18-administration-console-connections-page.png" caption="Figure: Administration Console Connections page" %}

### Connections table

The Connections page is split into three data areas:

- **Global counters**: shows `Contexts In Use`, `Threads In Use`, `Sessions In Use`, and `Max http session inactivity`.
- **Sessions**: lists active HTTP sessions with user, roles, activity, client IP, and actions.
- **Contexts**: lists active request contexts with project/connector/requested object and actions.

At the top of the page, the **Delete all Sessions and Contexts** action clears all active sessions and contexts.

Sorting features are available:

- Global counters can be sorted by clicking each column title.
- Sessions can be sorted by clicking each column title.
- Contexts can be sorted by clicking each column title.

In the **Sessions** area, available actions include opening logs for a session, filtering contexts by session, and deleting a session.

In the **Contexts** area, available actions include opening logs for a context and deleting a context.

To focus the Contexts table on one HTTP session, use the **Filter contexts by this session** action in the corresponding session row.

{{site.data.alerts.note}}
Some actions can be disabled depending on the current user permissions and runtime state.
{{site.data.alerts.end}}

{{site.data.alerts.tip}}
Use the logs action to open runtime traces related to a session or context. For more information, see [Logs](#logs).
{{site.data.alerts.end}}

## Projects

The left menu contains a link to the **Projects** page. This page contains information related to projects currently deployed on the Convertigo Server.

This section introduces the Projects page and its main operations:

- [Projects page](#projects-page)
- [Projects table](#projects-table)

### Projects page

The Projects page displays all deployed projects and available actions.
{% include image.html file="guide_img/admin-console-19-administration-console-projects-page.png" caption="Figure: Administration Console Projects page" %}

### Projects table

The Projects table lists projects deployed on the Convertigo Server.

This section is separated in the following paragraphs:

- [Description of the Projects table](#description-of-the-projects-table)
- [Deploying projects](#deploying-projects)
- [Importing a project from URL](#importing-a-project-from-url)
- [Reloading a project](#reloading-a-project)
- [Exporting a project](#exporting-a-project)
- [Exporting several projects as a bundle](#exporting-several-projects-as-a-bundle)
- [Editing a project](#editing-a-project)
- [Deleting a project](#deleting-a-project)
- [Testing a project](#testing-a-project)

#### Description of the Projects table

For each project, the table includes:

- **Project**: project technical name.
- **Comment**: optional project description.
- **Version**: project version.
- **Exported**: last export date.
- **Deployment**: last deployment date.
- **Actions**:
  - Show undefined global symbols (when applicable)
  - Edit project configuration
  - Reload project
  - Export project
  - Open project dashboard
  - Delete project

At the top of the page:

- **Deploy project** opens a dialog to deploy one `.car`/`.zip` archive or, since 8.4.8, several archives or a bundle. Since 8.4.9, the page then shows the progress of the deployment.
- **Import a Remote Project URL** opens a dialog to import from a remote Git/HTTP source.
- **Export projects** (since 8.4.8) selects several projects to download together as a bundle.

{{site.data.alerts.note}}
Project actions can be disabled depending on user permissions and project state.
{{site.data.alerts.end}}

The page also includes:

- a search field to filter displayed projects,
- sortable columns by clicking table headers (project/comment/version/exported/deployment).

#### Deploying projects
<a id="deploying-a-project"></a><a id="deploying-several-projects-or-a-bundle"></a>

Since Convertigo **8.4.9**, a single dialog deploys one project or several. The
server answers as soon as it has received the archives, and deploys them
afterwards: the page then follows the deployment, project by project. Before
8.4.9, several projects needed the **Deploy several projects or a bundle**
option of the dialog, and the console waited for the end of the deployment.

Deploying requires the <b>Projects</b> <b>Config</b> role (or the Web Admin role).
The same role is needed to follow a deployment: with the read-only <b>Projects</b>
<b>View</b> role, the page does not show the deployments.

##### To deploy one or several projects

1. In the Projects page header, click **Deploy project**.
2. Drop or choose the files to deploy:
   - one `.car` or `.zip` project archive;
   - several project archives, up to 64 files;
   - or one distribution `.zip` (a bundle) that contains project archives or
     project folders.
3. If needed, enable **Assemble XSL files included in style sheets when deploying**.
4. Click **Deploy**.

The dialog closes once the files are sent. The deployment continues on the server,
even if you close the page: see [Following a deployment](#following-a-deployment).
If the server refuses the upload, for example because it is too large, the dialog
stays open and shows why. An archive that cannot be deployed is reported in the
deployment panel.

If a project with the same name already exists, deployment updates the project on the server.

##### Project saved by Convertigo 8.5

Convertigo 8.5 can save a project in [standard YAML](../../programming-guide/devops/#project-file-format-85),
a format that 8.4 does not read.
Since 8.4.10, an 8.4 server refuses to deploy such a project, and the version already
deployed keeps running. The message gives the required version:

```text
Unable to load the project 'MyProject' for a Convertigo version 8.5.0 (standard YAML) superior to the current Convertigo version 8.4.10.m006, from '...'.
```

Deploy the project on a Convertigo 8.5 server, or deploy a version of the project saved
with Convertigo 8.4. When such a project is found in the `projects` folder of the
workspace, it is not loaded and the engine log says:

```text
Project descriptor '...' uses standard YAML and requires Convertigo 8.5.0 or later.
```

{{site.data.alerts.note}}
A <code>&lt;ProjectName&gt;.car</code> archive placed in the <code>projects</code> directory of the workspace is still deployed automatically at engine startup. Since Convertigo 8.4.4, a CAR archive found in this directory (or uploaded through the console) is removed after a successful deployment and kept when the deployment fails, so that it is not deployed again at the next restart. Deleting a project also removes the matching CAR archives of this directory, even when their filename carries a version.
{{site.data.alerts.end}}

##### Several projects and bundles

Since Convertigo **8.4.8**, the console can deploy an application made of several
projects in one operation: several `.car` or project `.zip` files together, or one
distribution `.zip` containing project archives or project folders. Only one
outer bundle level is expanded; archives inside a project remain its files.

A bundle exported by the console contains one `.car` per project and a
`bundle.json` manifest recording the projects, versions and dependency order.
Distribution ZIP files that already contain project archives can be deployed
without repacking them; the manifest is optional for import.

The complete selection is checked before existing projects are replaced. Duplicate
project names or missing declared dependencies are reported before deployment.
A dependency left out of the bundle must already be available on the destination
server. Projects are loaded in dependency order. Cyclic dependency groups are
accepted with a warning: all their sources are installed before loading the group.

Deployment uses the server's normal replacement, backup and automatic-start
settings. It does not enable backups automatically. If a project fails, deployment
stops: projects already deployed and sources already installed remain in place.
There is no rollback of the whole bundle. The status of each project tells what
was done: see [Following a deployment](#following-a-deployment).

The bundle import accepts at most 64 uploaded files, 200 projects and 200,000
entries. The combined expanded content of outer and inner archives is limited to
4 GiB, with a maximum of 1 GiB per entry. Convertigo does not limit the uploaded
size by default (optional `net.upload.admin.max_size` engine property): the
reverse proxy or ingress in front of the server does, and must accept the
request, 1 MiB larger than its archives. See
[Large files and timeouts](../large-files-and-timeouts/).

##### Following a deployment

Since Convertigo **8.4.9**, once the files are sent, a panel titled **Deployment of**
followed by the names of the files appears above the projects table. It shows:

- **Checking the archives…** while the server reads the archives and checks the
  projects and their dependencies;
- **Deploying: n of m project(s) deployed…** with a progress bar;
- at the end, the result (for example **All projects were deployed.**), or the
  reason why the deployment stopped.

It also lists the warnings found in the archives, and the name, version, status
and details of each project:

| Status | Meaning |
| --- | --- |
| **Waiting** | The project waits for its turn. |
| **Installing** | Its sources are being copied into the workspace. |
| **Loading** | The engine is loading the project. |
| **Deployed** | The project is deployed. The details can hold a warning, for example a migrated project that could not be saved. |
| **Failed** | The deployment of this project failed: the details tell why. The deployment stops there. |
| **Installed, not finalized** | Its sources are installed, but the deployment stopped before the project was loaded. Deploy it again. |
| **Not attempted** | The deployment stopped before this project. |
| **Interrupted** | The instance that ran the deployment stopped while it was installing or loading this project. Deploy it again. |

The list of projects is refreshed at the end of the deployment. Click **Dismiss**
to close the panel.

The page follows the deployment until you dismiss it, even after a reload of the
page. When the page opens and follows no deployment, it shows a deployment running
on the server, whoever started it: another administrator, the Studio, the CLI or
a script. If the answer to the upload is lost, for example because a proxy gave up
waiting, the page looks for a running deployment of the same files and follows it.

##### Deploying again during a deployment

- Sending the same archives again while they are being deployed follows the
  running deployment: the dialog closes and the panel shows that deployment. The
  archives are not deployed a second time. Archives are the same
  when their content is the same, whatever their names.
- A project is never deployed by two deployments at the same time. A deployment
  that contains a project already being deployed by another one stops before
  deploying anything, with the message *The project … is already being deployed*.
  Click **Follow that deployment** to follow the running one, and deploy again once
  it has ended.

Deployments are recorded in the `deployments` folder of the configuration of the
workspace (`<workspace>/configuration/deployments`); the server keeps the 50 most
recent deployments that have ended. With several instances sharing the workspace, every instance shows
the same deployments and applies the same rules, whichever instance received the
files. A deployment runs on the instance that received its files. If this instance
stops (restart, crash, scale-down), the deployment is shown as **Interrupted**: at
once when this instance starts again, after about one minute on the other instances.
Its projects can then be deployed again.

##### Deploying from the Studio and the CLI

Since Convertigo **8.4.9**, the deployment wizard of the Studio and the `deploy`
task of the CLI and of the Gradle plugin deploy the same way: they get the answer
once the archive is sent, then follow the deployment until its end. Their
deployments appear in the Projects page too. When a deployment fails, they report
the status of each project.

- If they cannot read the state of the deployment for 3 minutes, for example
  while the server restarts or the network is cut, they stop with an error, but
  the deployment may continue on the server: check the Projects page before
  deploying again.
- The `deploy` task makes up to 5 attempts by default (`convertigo.deploy.retry`
  in Gradle). An attempt sent while the archive is still being deployed follows
  that deployment instead of deploying it again.
- With a server older than 8.4.9, they wait for the end of the deployment, as before.

Scripts and pipelines can follow a deployment the same way: see
[Deploy without waiting for the end of the deployment](../administration-api/#deploy-without-waiting-for-the-end-of-the-deployment).

#### Importing a project from URL

##### To import a project from a remote URL

In the Projects page header, click **Import a Remote Project URL**.

In the import dialog, enter one of the supported formats:

- `<project name>=<git or http URL>[:path=<optional subpath>][:branch=<optional branch>]`
- a Convertigo archive HTTP(S) URL

Click **Import** to start the remote import.

{{site.data.alerts.note}}
Importing a project from a URL requires the <b>Projects</b> <b>Config</b> role (or the Web Admin role). Since Convertigo 8.4.4, the read-only <b>Projects</b> <b>View</b> role can no longer import projects.
{{site.data.alerts.end}}

#### Reloading a project

{{site.data.alerts.tip}}
Reloading a project can interrupt current executions using that project.
{{site.data.alerts.end}}

##### To reload an existing project

In the project row, click the **Reload project** action, then confirm.

#### Exporting a project

##### To export an existing project

In the project row, click the **Export project** action.

A project archive (`.car`) is generated and downloaded.

#### Exporting several projects as a bundle

Since Convertigo **8.4.8**, use **Export projects** in the Projects page header to
enter selection mode. Select the projects to export, then click **Export [n]**
to open the bundle export dialog.

- Enable **Include declared dependencies** to list the projects referenced by
  your selection, including indirect references. All listed dependencies are
  initially selected; uncheck any that must stay outside this export.
- Check the total project count and the **Excluded dependencies** summary.
  Excluded dependencies must already be available on the destination server;
  excluding one does not remove the reference from a project or make it optional.
- Choose the normal project archive options and click **Export**. The downloaded
  ZIP contains one `.car` per project and a `bundle.json` manifest. The **Bundle
  export result** confirms which projects were included and which dependencies
  were excluded.

Dependency selection follows declared project references. A project name used
only in a script or assembled dynamically is not discovered automatically: select
that project explicitly when it belongs in the distribution.

The same bundle can be produced during a build with the
[Gradle projectBundle task](../../programming-guide/backend-developers/#building-a-project-bundle-with-gradle).
The export action on an individual project row still downloads a single `.car`;
the Eclipse Studio's single-project export is unchanged.

#### Editing a project

##### To edit an existing project

In the project row, click **Edit project configuration**.

The selected row expands and displays:

- a **Tree View** panel to browse project objects,
- editable property groups (for example Base properties / Expert / Information),
- **Save changes** and **Cancel changes** actions.

Update the needed properties, then click **Save changes**.

#### Deleting a project

##### To delete an existing project

In the project row, click **Delete project**, then confirm.

#### Testing a project

##### To test an existing project

In the project row, click **Open project dashboard** to open the project runtime/test endpoints.

## Certificates

The left menu contains a link to the **Certificates** page. This page lets you manage certificate entries used by Convertigo authentication flows.

This section introduces the Certificates page and its main elements:

- [Certificates page](#certificates-page)
- [Certificates table](#certificates-table)
- [Mappings](#mappings)

### Certificates page

The page is organized in two parts:

- a certificates management table (top),
- a mappings section (bottom) to associate authentication contexts with certificate entries.

{% include image.html file="guide_img/admin-console-20-administration-console-certificates-page.png" caption="Figure: Administration Console Certificates page" %}

### Certificates table

The certificates table provides one row per certificate/store entry.

For each entry, you can configure:

- **Type** (`Server` or `Client`)
- **Password**
- **Group**
- row **Actions** (update/delete)

Top-level actions are:

- **Install a new certificate**
- **Remove a certificate**
- **Export** and **Import** (since Convertigo 8.4.4)

#### Exporting and importing certificates

Since Convertigo 8.4.4, certificates can be exported as an archive that contains the certificate files together with their configuration (type, password, group) and their project mappings, then imported on another Convertigo Server. When importing, choose either to **Merge** the archive content with the existing entries or to **Replace** them (all current certificate entries and files are replaced by the archive content).

#### Installing a certificate

##### To install a new certificate

**1**. Click **Install a new certificate**.

**2**. Choose or drag a certificate file (`*.pfx`, `*.p12`, `*.cer`, `*.store`).

**3**. Click **Install**.

{% include image.html file="guide_img/admin-console-21-install-certificate-dialog.png" caption="Figure: Install certificate dialog" %}

#### Updating or deleting an entry

##### To update an existing entry

Edit the row fields (**Type**, **Password**, **Group**) then click the row **Update** action.

##### To delete an existing entry

Use the row **Delete** action, then confirm.

### Mappings

The **Mappings** section associates authentication contexts with certificates:

- **Mappings for anonymous users** (project to certificate),
- **Mappings for identified users** (project/server/group/user to certificate).

Use row actions in this section to update or delete mappings.

## Logs

The left menu contains a link to the **Logs** page. This page provides traces of Convertigo engine executions, updated in real-time.

Use this page to:

- monitor runtime activity,
- inspect warnings/errors,
- troubleshoot execution flows while the server is running,
- adjust logger levels for targeted diagnostics.

This section introduces the Logs page and its three operating modes:

- [Logs page](#logs-page)
- [Viewer mode](#viewer-mode)
- [Purge mode](#purge-mode)
- [Log levels mode](#log-levels-mode)

Since 8.4.4, the viewer keeps the last 100,000 lines loaded in the browser, and removes the
oldest ones. To keep more or fewer lines, change **Maximum loaded lines**, in the **Viewer
Configuration** block of the [Log levels mode](#log-levels-mode), from 1,000 to
1,000,000: a high value uses more memory in the browser. This setting belongs to your
browser, and does not change the log files of the server.

### Logs page

The Logs page header shows the active timezone and a mode selector:

- **Viewer**
- **Purge**
- **Log Levels**

{% include image.html file="guide_img/admin-console-22-administration-console-logs-page-viewer-mode.png" caption="Figure: Administration Console Logs page (Viewer mode)" %}

### Viewer mode

**Viewer** is the default mode. It is used to explore and follow logs in real time.

The top toolbar provides:

- a **Preset** selector for date/time ranges,
- start and end date/time fields,
- a **live** toggle to keep the end date synchronized with current time,
- **Server filter** and **Server search** actions.

The main panel provides:

- a logs table,
- fullscreen/search/filter actions,
- navigation actions (scroll top/bottom),
- an **auto tail** toggle.

{% include image.html file="guide_img/admin-console-23-viewer-table-and-filters.png" caption="Figure: Viewer table and filters" %}

#### Log columns

Depending on the current engine log format, the table can expose fields such as:

- **Date**
- **Time**
- **Delta**
- **Category**
- **Thread**
- contextual fields like **user**, **project**, **sequence**, **connector**, **transaction**, **contextid**, **uid**, **uuid**, **clientip**, **clienthostname**
- **Message**

These columns can be sorted and filtered directly from the table header.

#### Using filters and search

Use **Server filter** to apply structured filters and **Server search** for full-text search.

Use the filter/search icons inside the table toolbar to refine loaded rows without changing server log configuration.

##### To inspect a specific execution window

**1**. Select a time range using **Preset** or manual date/time fields.

**2**. Disable **live** mode if you want a fixed historical window.

**3**. Use **Server filter** to narrow by contextual fields (for example project/context/thread).

**4**. Use **Server search** or table search to find keywords/exceptions.

##### To monitor logs live

**1**. Set a short recent time range.

**2**. Enable **live** mode.

**3**. Keep **auto tail** enabled to follow newest entries.

{{site.data.alerts.tip}}
When troubleshooting a single request, start from Connections page actions (open logs for a session/context), then refine in Logs using `contextid`, `uid` or `uuid`.
{{site.data.alerts.end}}

{{site.data.alerts.note}}
Since Convertigo 8.4.4, a live viewer continues when the engine log file is rotated.
{{site.data.alerts.end}}

### Purge mode

Use **Purge** mode to remove archived log files by time segment.

In this mode:

- logs are split into multiple files (steps),
- a slider selects the target step/date,
- the **Purge** action deletes selected logs.

The server also deletes the oldest engine log files by itself, whatever their age. By default, it
keeps about 25 files of 10 MB. To keep the logs longer, raise the
`log4j.appender.CemsAppender.MaxBackupIndex` (number of files) and
`log4j.appender.CemsAppender.MaxFileSize` engine properties, or send the logs to a collector: see
[Centralize the logs](../production-deployment-recommendations/#centralize-the-logs).

##### To purge old logs

**1**. Switch to **Purge** mode.

**2**. Select the target date/step with the slider.

**3**. Click **Purge**.

**4**. Confirm the operation when prompted.

{{site.data.alerts.important}}
Purge permanently removes selected log files. Keep retention requirements and incident forensics needs in mind before deleting logs.
{{site.data.alerts.end}}

### Log levels mode

Use **Log Levels** mode to tune verbosity without editing configuration files manually.

This mode is used to configure:

- global output behavior (**Log into files**, **Log into the standard console output**),
- root level (global logger),
- component-specific levels (for example admin, audit/context, engine, scheduler, security, user-related loggers).

Available levels are:

- **FATAL**
- **ERROR**
- **WARN**
- **INFO**
- **DEBUG**
- **TRACE**

For inherited behavior, use empty value where supported (inherits from root logger).

##### To increase verbosity for targeted troubleshooting

**1**. Switch to **Log Levels** mode.

**2**. Keep the **Root logger** unchanged when possible.

**3**. Increase only the relevant component logger (for example context/engine/scheduler) to **DEBUG** or **TRACE**.

**4**. Reproduce the issue.

**5**. Return the logger to its previous value after analysis.

{{site.data.alerts.note}}
Use targeted logger changes instead of global TRACE to limit performance impact and log volume.
{{site.data.alerts.end}}

For exhaustive property names and defaults, see:

- [Appendix: Logs](../appendixes/#logs)
- [Appendix: Logs advance](../appendixes/#logs-advance)

## FullSync

The left menu entry currently labeled **FS** is the FullSync administration page.
In the menu, this entry is located between **Logs** and **Cache**.

This page is the Administration Console equivalent of **Fauxton** for exploring the CouchDB server configured in **Config > Full sync** settings.

### FullSync page

The FullSync page lets you browse and operate databases available on the configured server.

{% include image.html file="guide_img/admin-console-24-administration-console-fullsync-page-database-list.png" caption="Figure: Administration Console FullSync page (database list)" %}

Use this page to:

- refresh the database list,
- search and sort databases,
- inspect database metrics (**Docs**, **Size**, **Seq**),
- open selected database details,
- access related JSON endpoints.

### Exploring a database

Open a database (for example **actions**) from the list to access its explorer view.

{% include image.html file="guide_img/admin-console-25-fullsync-database-explorer-documents-and-views.png" caption="Figure: FullSync database explorer (documents and views)" %}

In this view, you can:

- list documents from **All Documents**,
- browse **Design Documents** and available **Views**,
- run a view by clicking its name,
- switch result rendering (**Table**, **Metadata**, **JSON**),
- access database JSON/help endpoints.

### Editing a document

Click a document ID to open its JSON editor.

{% include image.html file="guide_img/admin-console-26-fullsync-document-editor.png" caption="Figure: FullSync document editor" %}

Edit the JSON content, then click **Save Changes**.

{{site.data.alerts.important}}
Deleting a database or a document from FullSync permanently removes its content. Ensure you have a backup before deletion.
{{site.data.alerts.end}}

## Cache

The left menu contains a link to the **Cache** page. This page lets you configure how Convertigo stores cached responses.

This section introduces the Cache page and details the following elements:

### Cache page

The Cache page displays the selected cache mode and, when **Database** mode is selected, additional database settings.

{% include image.html file="guide_img/admin-console-27-administration-console-cache-page.png" caption="Figure: Administration Console Cache page" %}

### Cache settings

The Cache page provides:

- a **Cache Type** selector (**File** or **Database**),
- actions (**Apply**, **Create Table and Apply** in Database mode, **Cancel**, **Clear entries**),
- database configuration cards when **Database** is selected.

This section is separated in the following paragraphs:

- [Introducing the cache feature](#introducing-the-cache-feature)
- [Configuring the cache](#configuring-the-cache)
- [Clearing cache entries](#clearing-cache-entries)

#### Introducing the cache feature

The cache feature stores Transaction/Sequence responses to avoid unnecessary backend calls.

Two cache persistence modes are available:

- **File** mode (default)
- **Database** mode

{{site.data.alerts.tip}}
For more information about configuring Transaction or Sequence objects for cache, see "Response lifetime property" in the Reference Manual
{{site.data.alerts.end}}


#### Configuring the cache

##### To configure the cache to file

**1**. Select **File** in the Cache Type section.

**2**. Click **Apply**.

##### To configure the cache to database

**1**. Select **Database** in the Cache Type section.

**2**. In the database configuration area, select the database engine and fill the required connection, authentication, and table fields:

**3**. Click **Create Table and Apply** for the first initialization, or click **Apply** if the cache table already exists.

#### Clearing cache entries

##### To clear all stored cache entries

**1**. Click **Clear entries**.

**2**. Confirm the action if prompted.

## Scheduler

The left menu contains a link to the **Scheduler** page. This page lets you schedule automatic executions by combining:

- a **Job** (what to execute: transaction, sequence, or jobs group),
- a **Schedule** (when to execute: CRON or Run Now),
- a **Scheduled job** (the association between a Job and a Schedule).

This section introduces the Scheduler page and its main tables:

- [Scheduler page](#scheduler-page)
- [Jobs table](#jobs-table)
- [Schedules table](#schedules-table)
- [Scheduled jobs table](#scheduled-jobs-table)

### Scheduler page

The Scheduler page contains three tables:

- **Jobs**
- **Schedules**
- **Scheduled jobs**

{% include image.html file="guide_img/admin-console-28-administration-console-scheduler-page.png" caption="Figure: Administration Console Scheduler page" %}

### Jobs table

The **Jobs** table defines what will be executed.

Use this table to:

- create a **New Job Sequence**, **New Job Transaction**, or **New Jobs Group**,
- enable/disable a job,
- edit or delete an existing job.

A **Jobs Group** runs several jobs from a single schedule. **Parallel Job execution** sets how many
of them run at the same time, from `1` to `100`. With `1`, the default, the jobs run one after the
other, in the alphabetical order of their names. The group ends when its last job ends.

### Schedules table

The **Schedules** table defines when a job should run.

Use this table to:

- create a **New Cron** schedule,
- create a **New Run Now** schedule,
- enable/disable, edit, or delete existing schedules.

The table also displays the next execution time (for CRON schedules) and schedule details.

### Scheduled jobs table

The **Scheduled jobs** table links a Job with a Schedule.

Use this table to:

- create a **New Scheduled Job** association,
- enable/disable, edit, or delete existing scheduled jobs,
- check the **Info** status to see whether the scheduled job is ready to run.

### Exporting and importing the scheduler configuration

Since Convertigo 8.4.4, the Scheduler page provides **Export** and **Import** actions to back up the jobs, schedules and scheduled jobs, or to migrate them to another Convertigo Server. When importing a file, choose either to **Merge** its content with the existing elements (in case of name conflict, the priority is given to the server elements or to the file elements, as selected) or to **Replace** all current scheduler elements by the file content.

### Typical workflow

To schedule an automatic execution:

**1**. Create the target execution in **Jobs**.

**2**. Create the trigger in **Schedules**.

**3**. Create the association in **Scheduled jobs**.

{{site.data.alerts.note}}
Scheduled jobs that use an enabled **Run Now** schedule start immediately (or when re-enabled), then auto-disable after execution.
{{site.data.alerts.end}}

## Roles

The left menu contains a link to the **Roles** page. This page lets you manage Administration Console users and grant per-feature permissions.

This section introduces the Roles page and its main actions:

- [Roles page](#roles-page)
- [Roles table](#roles-table)

### Roles page

The page displays existing users, assigned roles, and user management actions.

{% include image.html file="guide_img/admin-console-29-administration-console-roles-page.png" caption="Figure: Administration Console Roles page" %}

### Roles table

The Roles table lists all Administration Console users.

For each row, the table provides:

- **User** name
- assigned **Roles** as tags
- row **Actions** (edit and delete user)

At the top of the page, available actions are:

- **Add User**
- **Import**
- **Export**
- **Delete All**

#### Adding a user

##### To add a user

**1**. Click **Add User**.

**2**. Fill in **Username** and **Password**.

**3**. Configure permissions in the role matrix:

- **View** grants read access,
- **Config** grants update/configuration rights.

**4**. Choose the Dashboard access level if the user will test requestables. **No**, **View**, **Hidden** and **Private** are the choices next to the Test Platform role. Grant the lowest level that covers their work.

**5**. Click **Add**.

{% include image.html file="guide_img/admin-console-30-add-user-dialog.png" caption="Figure: Add user dialog" %}

#### Editing a user

##### To edit an existing user

**1**. In the target row, click **Edit user**.

**2**. Update password and/or permissions.

**3**. Click **Edit**.

{% include image.html file="guide_img/admin-console-31-edit-user-dialog.png" caption="Figure: Edit user dialog" %}

#### Deleting a user

##### To delete an existing user

**1**. In the target row, click **Delete user**.

**2**. Confirm the deletion.

{% include image.html file="guide_img/admin-console-32-user-deletion-confirmation.png" caption="Figure: User deletion confirmation" %}

#### Importing users

##### To import roles/users from a file

**1**. Click **Import**.

**2**. Select a `.json` export file.

**3**. Choose the import policy and name conflict priority.

**4**. Click **Import**.

{% include image.html file="guide_img/admin-console-33-import-users-dialog.png" caption="Figure: Import users dialog" %}

#### Exporting users

##### To export roles/users

Click **Export** to download the current users/roles definition as a `.json` file.

#### Deleting all users

##### To delete all users

**1**. Click **Delete All**.

**2**. Confirm the operation.

{% include image.html file="guide_img/admin-console-34-delete-all-users-confirmation.png" caption="Figure: Delete all users confirmation" %}

## Keys

The left menu contains a link to the **Keys** page. This page lets you review installed license keys and add new ones.

This section introduces the Keys page and its main actions:

- [Keys page](#keys-page)
- [Keys table](#keys-table)

### Keys page

The Keys page displays all keys grouped by category.

{% include image.html file="guide_img/admin-console-35-administration-console-keys-page.png" caption="Figure: Administration Console Keys page" %}

### Keys table

The Keys table is grouped by key category (for example: **Standard Edition**, **Mobile Builder**, **Full Sync**, **SAP JCO**, ...).

#### Description of the Keys table

For each category, the page displays:

- the category name,
- usage counters (`used`, maximum, and `left`),
- one or more key rows with:
  - the key identifier,
  - current usage (`session(s)` or `connection(s)`),
  - expiration (`Until ...` or `Unlimited`),
  - a delete action.

{% include image.html file="guide_img/admin-console-36-keys-category-details.png" caption="Figure: Keys category details" %}

#### Adding a key

##### To add a key

**1**. In the top-right area of the page, enter the new key in **Enter a new key**.

**2**. Click **Add**.

**3**. The server validates the key and displays a notification. If valid, the key is added to its category and counters are updated.

#### Deleting a key

##### To delete an existing key

**1**. In the target key row, click the delete action.

**2**. Confirm the deletion:
{% include image.html file="guide_img/admin-console-37-key-deletion-confirmation.png" caption="Figure: Key deletion confirmation" %}

**3**. Click **Yes** to delete the key or **No** to abort.

## Global Symbols

The left menu contains a link to the **Symbols** page. This page lets you manage server-level symbols used by Convertigo projects.

This section introduces the Symbols page and its main actions:

- [Global symbols page](#global-symbols-page)
- [Global symbols table](#global-symbols-table)

### Global symbols page

The page displays symbols, environment variables, and management actions.

{% include image.html file="guide_img/admin-console-38-administration-console-symbols-page.png" caption="Figure: Administration Console Symbols page" %}

### Global symbols table

A global symbol is a server-level variable that can be reused in Convertigo object properties.

Use these syntaxes in object values:

- `${symbol_name}`
- `${symbol_name=default_value}`

A symbol is replaced as text in any property, JavaScript code included. In a **Sequence JS** step, add
the quotes yourself: `var url = "${crm.url}";`. For the same reason, `${name}` in a JavaScript template
literal is read as a symbol: use `"Hello " + name` instead.

#### Description of the Global symbols table

The Global Symbols table lists all defined symbols.

For each symbol, the table provides:

- **Name**
- **Value**
- **Actions** (edit / delete)

At the top of the page, available actions are:

- **Add**
- **Add Secret**
- **Import**
- **Export**
- **Delete All**

#### Description of Environment variables table

The lower table lists system environment variables available for symbol values.

{% include image.html file="guide_img/admin-console-39-environment-variables-table.png" caption="Figure: Environment variables table" %}

Use an environment variable in a symbol value with:

- `%env_variable_name%`
- `%env_variable_name=default_value%`, to give a default value

#### Adding a symbol

##### To add a new symbol

**1**. Click **Add** (or **Add Secret** for a masked value).

**2**. Fill in symbol name and value in the dialog, then click **Add**.
{% include image.html file="guide_img/admin-console-40-add-symbol-dialog.png" caption="Figure: Add Symbol dialog" %}
{% include image.html file="guide_img/admin-console-41-add-secret-symbol-dialog.png" caption="Figure: Add Secret Symbol dialog" %}

**3**. The new symbol appears in the table.

#### Secret symbols

A symbol whose name ends with `.secret`, such as `crm.password.secret`, is a secret symbol.
**Add Secret** adds this suffix for you. Its value is encrypted in the
`global_symbols.properties` file and in an export, and the page shows `**********` in its place. Use
its full name in the object properties: `${crm.password.secret}`.

#### Editing a symbol

##### To edit an existing symbol

**1**. In the symbol row, click the edit action.

**2**. Update the value, then click **Save**.
{% include image.html file="guide_img/admin-console-42-edit-symbol-dialog.png" caption="Figure: Edit Symbol dialog" %}

#### Deleting a symbol

##### To delete an existing symbol

**1**. In the symbol row, click the delete action.

**2**. Confirm the deletion:
{% include image.html file="guide_img/admin-console-43-symbol-deletion-confirmation.png" caption="Figure: Symbol deletion confirmation" %}

**3**. Click **Yes** to delete the symbol or **No** to abort.

##### To delete all existing symbols

**1**. Click **Delete All** at the top of the page.

**2**. Confirm the deletion:
{% include image.html file="guide_img/admin-console-44-delete-all-symbols-confirmation.png" caption="Figure: Delete all symbols confirmation" %}

**3**. Click **Yes** to delete all symbols or **No** to abort.

#### Importing symbols

{{site.data.alerts.tip}}
Before import, a backup file of the current symbols configuration is created automatically.
{{site.data.alerts.end}}

##### To import symbols from a configuration file

**1**. Click **Import**.

**2**. In the import dialog, choose the import policy and conflict priority.

**3**. Select a `.properties` file, then click **Import**.
{% include image.html file="guide_img/admin-console-45-symbols-import-dialog.png" caption="Figure: Symbols import dialog" %}

#### Exporting symbols

##### To export symbols to a configuration file

**1**. Click **Export** to enter selection mode.

**2**. Select symbols individually or use **Select All**.
{% include image.html file="guide_img/admin-console-46-symbols-selected-for-export.png" caption="Figure: Symbols selected for export" %}

**3**. Click **Export [n]** to download `global_symbols.properties`, or click **Cancel** to leave export mode.
