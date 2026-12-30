---
title: Backend Developers
keywords: pages, authoring, exclusion, frontmatter
last_updated: 26/12/2026
summary: "Build Convertigo back ends with sequences and connectors, expose REST APIs, debug JavaScript in Eclipse, and deploy projects."
sidebar: c8o_sidebar
permalink: /programming-guide/backend-developers/
---
This chapter describes how to use Convertigo backend objects to connect your data.

## Connecting to Data

### Connect to Rest Web Services

Convertigo features the HTTP Connector able to connect and consume Rest API Web Services. 
To create a new REST project, click New > File > Project... > Convertigo Projects > **REST Empty Web service**. This template will do most of the work, but you can also manually create an HTTP Connector in any existing project by Right Click on project  > New > Connector > HTTP Connector. The Connector will be placed in the Connectors folder.

![New REST project](../../images/pguide_img/backend/ws/01_new_project_restws.png)

Choose a name for the project. It contains only letters without accents, digits and underscores, does not start with a digit, and has 64 characters at most. Another name, such as `my-project`, is refused: the Studio shows `Project name must be normalized`.

![REST project name](../../images/pguide_img/backend/ws/02_new_project_restws_name.png)

You have the possibility to give the HTTP connector a name

![REST project connector name](../../images/pguide_img/backend/ws/03_new_project_restws_connector.png)

In next screen, set the address of the Rest Web Service to connect to. Do not type `http://` or `https://`: it depends on the SSL setting.

![REST project connector parameters](../../images/pguide_img/backend/ws/04_new_project_restws_connector_parameters.png)

Last screen is a summary of all entered parameters for the Connector. Click **Finish**

![REST project summary](../../images/pguide_img/backend/ws/05_new_project_restws_summary.png)

The project is created in the Studio, in the **Projects** view

![REST project projects view](../../images/pguide_img/backend/ws/06_restws_projects_view.png)

There are two ways of creating Connector and Transactions. If the Web Service has an OpenAPI (Swagger) definition in YAML or JSON, you can import it, and the transactions are created for you. Otherwise, create the transactions yourself.

#### __Manual transactions__

Right-click the Connector or its **Transactions** folder, then select New > Transaction

![New REST transaction](../../images/pguide_img/backend/ws/07_restws_new_transaction.png)

Depending on the target Rest Web Service choose the appropriate transaction type:
* **XML HTTP Transaction** will consume XML based REST Webservices (Data returned by the web services in XML format), mostly for XML/RPC type of web services
* **JSON HTTP Transaction** will consume jSON based REST Webservices (Data returned by the web services in jSON format), mostly for standard RESTful web services available today.
* **Download HTTP Transaction** will consume Binary based REST Webservices (Data returned by the web services in Binary format), mostly for downloading data in Binary format.
* **HTTP Transaction** will consume a REST based on unknown format. The data will be returned as raw data, you will have to parse by hand.

![New REST transaction type](../../images/pguide_img/backend/ws/08_restws_new_transaction_json.png)

Give the transaction a name, add built-in and/or custom variables (they can be edited or added later). These variables will enable you to invoke the transactions with a given BODY, ContentType or any other POST or GET element in the HTTP Request.

![REST transaction name and variables](../../images/pguide_img/backend/ws/09_restws_new_transaction_json_name.png)

Once the Transaction is created, you can right-click the transaction > Execute or press F5 key to execute transaction to test it and get results.

Also you can add a **Test Case** to it (Right Click o Transaction->New->Test Case) and set values in Variables to test your Transaction with a Given set of Input Variables. To set the value in a Variable, give the value in the **Default Value** Test Case variable's property.

![REST transaction response](../../images/pguide_img/backend/ws/10_restws_new_transaction_json_response.png)

#### __Importing REST WS schema__

Right-click your project > **Import REST WS reference**

![REST import reference](../../images/pguide_img/backend/ws/11_restws_import_reference.png)

Enter URL of the REST schema or browse a local file to import

![REST reference url file](../../images/pguide_img/backend/ws/12_restws_import_reference_url_file.png)

API methods are automatically created as transactions of the corresponding type

![REST imported transactions](../../images/pguide_img/backend/ws/13_restws_import_reference_created.png)

You can easily create the **Call Transaction** Step by dragging and dropping the transaction a sequence with **CTRL key** (Windows) or **Command KEY** (Mac) pressed

![REST call transaction step](../../images/pguide_img/backend/ws/14_restws_call_transaction_step.gif)

To update transaction schema to be used in Sequence **Source picker**, execute the transaction at least once, right-click it and select **Update schema from current connector data**

![REST transaction update schema](../../images/pguide_img/backend/ws/15_restws_source_picker.png)

Double-click your **Call Transaction** Step to refresh and display schema in the Source picker tab

![REST transaction updated schema](../../images/pguide_img/backend/ws/16_restws_source_picker_updated.png)

### Connect to SOAP Web Services

Convertigo HTTP connector is able to connect to SOAP Web Services (XML messaging) through the import of a WSDL file or url.

To create a new SOAP project, click New > File > Project... > Convertigo Projects > **SOAP Web service**.

![SOAP Web Service New project](../../images/pguide_img/backend/soap/01_soap_new_project.png)

Give your project a name

![SOAP Web Service New project name](../../images/pguide_img/backend/soap/02_soap_new_project_name.png)

Next screen will ask for an URL or a file to the distant SOAP Web Service WSDL.

![SOAP Web Service New project WSDL](../../images/pguide_img/backend/soap/03_soap_new_project_wsdl.png)

The HTTP Connector is automatically created and named. **XML HTTP Transaction** are also automatically created and named by the SOAP method name and prefixed by a '**C**'

![SOAP Web Service project created](../../images/pguide_img/backend/soap/04_soap_new_project_created.png)

You can right-click the transaction > Execute or press F5 key to execute transaction to test it and get results. Left Panel is the Raw response of the WS and right panel is the XML or JSON response as seen in the transaction itself

![SOAP Web Service transaction execute](../../images/pguide_img/backend/soap/05_soap_transaction_execute.png)

You can test the other WS methods that require variable values using Test Cases.

![SOAP Web Service transaction testcase](../../images/pguide_img/backend/soap/06_soap_transaction_testcase.png)

You can easily create the **Call Transaction** Step by dragging and dropping the transaction a sequence with **CTRL key** (Windows) or **Command Key** (Mac) pressed

![SOAP Web Service Call Step](../../images/pguide_img/backend/soap/07_soap_call_transaction_step.gif)

No need to update the transaction schema for the Sequence Source Picker, it was automatically created when the WSDL was imported.

![SOAP Web Service Source Picker](../../images/pguide_img/backend/soap/08_soap_call_step_source_picker.png)

In the Project Explorer view, you will see the SOAP templates in the **soap-templates** folder. This can be edited at your convenience (variable name, etc...).

![SOAP Web Service SOAP template](../../images/pguide_img/backend/soap/09_soap_explorer_templates.png)
### Connect to SQL Databases

The SQL Connector is able to connect to different Database Servers:  

| Supported Database   | Driver                                                           |
|----------------------|------------------------------------------------------------------|
| mySQL                | com.mysql.jdbc.Driver / com.mysql.cj.jdbc.Driver (V8+)           |
| MariaDB              | org.mariadb.jdbc.Driver                                          |
| Microsoft SQL Server | net.sourceforge.jtds.jdbc.Driver                                 |
| Oracle               | oracle.jdbc.driver.OracleDriver                                  |
| PostgreSQL           | org.postgresql.Driver                                            |
| HSQLDB               | org.hsqldb.jdbcDriver                                            |
| IBM DB2 on AS/400    | com.ibm.as400.access.AS400JDBCDriver                             |
| IBM DB2              | com.ibm.db2.jcc.DB2Driver                                        |  


**JNDI** Database access is also available. In this case, declare the database as a resource of the application server that runs Convertigo.

You can also add any other JDBC driver dynamically by adding the driver's **JAR** file in the **/libs** folder of your project. When you project will be deployed to the Convertigo server, it will be usable from your project. You will just have to know explicitly the driver URL to access it.

{{site.data.alerts.note}}
Some Drivers are not shipped with Convertigo due to license restrictions. You will have to provide them in the **/libs** directory of your project. This is the case for the Oracle Driver, the MYSQL Driver and the DB2 Drivers. Alternatively you can use the MariaDB driver instead of the MySQL driver for MySQL databases. This driver is 100% compatible and avoids licensing issues.
{{site.data.alerts.end}}

#### Create a SQL Connector based project
To create a new SQL project, click New > File > Project... > Convertigo Projects > **SQL project**

![New SQL project](../../images/pguide_img/backend/sql/01_new_project_sql.png)

Choose a name for the project

![SQL project name](../../images/pguide_img/backend/sql/02_new_project_sql_name.png)

You have the possibility to give the SQL connector a name

![SQL project connector name](../../images/pguide_img/backend/sql/03_new_project_sql_connector.png)

In next screen, choose the **JDBC driver** for your database connection and enter **JDBC URL** from proposed template. Fill in **Username** and **Password**, if needed. You can test the connection to the database using the **Test connection** button.

![SQL project connector parameters](../../images/pguide_img/backend/sql/04_new_project_sql_parameters.png)

The project is created in the Studio, in the **Projects** view

![SQL project projects view](../../images/pguide_img/backend/sql/05_new_project_sql_created.png)

To create a new SQL query, create a new SQL transaction. Right-click the Connector or its **Transactions** folder, then select New > Transaction

![SQL project new transaction](../../images/pguide_img/backend/sql/06_sql_new_transaction.png)

There is currently only one transaction type, choose **SQL transaction**

![SQL project new transaction type](../../images/pguide_img/backend/sql/07_sql_new_transaction_type.png)

In the final wizard page, you have the possibility to write your SQL query. Enclose transaction variables (dynamic values) with brackets **{my_variable}**, this will also automatically creates the variables.

![SQL project transaction query](../../images/pguide_img/backend/sql/08_sql_new_transaction_query.png)

**my_id** transaction variable has been automatically created in the SQL transaction. Convertigo variables are String based variables. Some Database Servers need the data to be casted to the correct type (**::integer** for PostgreSQL query, for example)

![SQL project transaction variables](../../images/pguide_img/backend/sql/081_sql_query_variables.png)

If you double-click the SQL connector this will open a Tab with the Connector buttons and the transaction response data.  
If you haven't checked already, there is a button to test connection to your database.

![SQL project connector test connection](../../images/pguide_img/backend/sql/09_sql_test_connection.png)

Right-click the transaction > Execute or press F5 key to execute transaction and get result

![SQL project transaction response](../../images/pguide_img/backend/sql/10_sql_new_transaction_response.png)

If your transaction requires dynamic data, use Test cases as below

![SQL project test case response](../../images/pguide_img/backend/sql/10.1_sql_new_transaction_response.png)

![SQL project test case response](../../images/pguide_img/backend/sql/15_sql_testcase_variables.png)

You can easily create the **Call Transaction** Step by dragging and dropping the transaction a sequence with CTRL key down

![SQL call transaction step](../../images/pguide_img/backend/sql/11_sql_call_transaction_step.gif)

To update transaction schema to be used in Sequence **Source picker**, execute the transaction at least once, right-click it and select **Update schema from current connector data** or **Update schema from transaction definition**

![SQL transaction update schema](../../images/pguide_img/backend/sql/12_sql_source_picker.png)

Double-click your **Call Transaction** Step to refresh and display schema in the Source picker tab

![SQL transaction updated schema](../../images/pguide_img/backend/sql/14_sql_source_picker_updated.png)

#### Keeping a SQL transaction open

By default, each query is committed as soon as it is executed. To commit or cancel
several queries together, use the **Auto-commit** property (**Expert** category) of
the [SQL transaction](../../reference-manual/convertigo-objects/databases/sql/sql-transaction/):

- to group the queries of **one** SQL transaction object, select
  `enabled, once at the end`;
- to group the queries of **several** SQL transaction objects, select
  `disabled, manual commit` on each of them, then run a SQL transaction whose query is
  `COMMIT` or `ROLLBACK`.

For example, a sequence that creates an order calls these SQL transactions, one after
the other:

SQL transaction | Query | Auto-commit
--- | --- | ---
InsertOrder | `INSERT INTO orders (id, customer) VALUES ({id}, {customer})` | `disabled, manual commit`
InsertOrderLine | `INSERT INTO order_lines (order_id, product) VALUES ({id}, {product})` | `disabled, manual commit`
Commit | `COMMIT` | any value since 8.4.10, `disabled, manual commit` before
Rollback | `ROLLBACK` | any value since 8.4.10, `disabled, manual commit` before

The sequence calls **Commit** when everything succeeded, and **Rollback** otherwise.

Rules to follow:

- **Same context**: the queries and the `COMMIT` or `ROLLBACK` must run in the same
  context, since the database connection belongs to the context. The **Call
  Transaction** steps of a sequence share one context when their **Context name** is
  empty, except inside a **Parallel** step.
- **Same Auto-commit**: a query run in this context with
  `enabled, after each query` also commits what was left open.
- **Stop at the first error**: when a query of the group fails, the changes left open
  are rolled back. Do not run the following queries of the group.
- **Finish what you start**: end with `COMMIT` or `ROLLBACK` in every case, errors
  included, and in the same request if you can. An open transaction holds a database
  connection, and often locks.

##### If the open transaction is lost

Since 8.4.10, Convertigo reports an open SQL transaction that no longer exists,
instead of running the next queries as if nothing had happened. The next query of the
context fails, `COMMIT` and `ROLLBACK` included. The `message` or the `details` of the error
contains one of these texts:

Text | Cause
--- | ---
`The SQL transaction left open is over: its changes are rolled back` | The connection to the database was lost.
`The SQL transaction left open by a previous request of the context '<name>' on the instance <id> is lost: its changes are rolled back` | The Convertigo instance that held the transaction has stopped.

The database has cancelled the pending changes: run the whole group of queries again.
The context can be used again at once. A connection lost while no change is pending is
replaced, without any error.

##### With several Convertigo instances

Since 8.4.10, when the sessions are
[stored in Redis](../../operating-guide/using-convertigo-administration-console/#session-management),
a transaction left open at the end of a request keeps its session on the instance that
holds the connection, until the `COMMIT`, the `ROLLBACK` or the end of the context. The
next requests of the session reach this instance, whatever the load balancer does.

This applies to the project URLs (`/convertigo/projects/...`), not to the REST API
(`/convertigo/api/...`): there, always finish the transaction in the request that
started it.

#### Generate a CRUD interface from a SQL table

Since 8.4.8, the SQL connector's **Design** tab can generate transactions, sequences and a reusable NGX grid and form. See [Generate an NGX CRUD interface](./sql-crud-ui/) for the generation options and component bindings.

### Connect to NoSQL Databases

| Database | Connector |
| --- | --- |
| FullSync, the database synchronized with mobile applications | [FullSync connector](../../reference-manual/convertigo-objects/fullsync/fullsync-connector/) |
| Another CouchDB database | [CouchDB connector](../../reference-manual/convertigo-objects/databases/couchdb/couchdb-connector/) |
| Any other NoSQL database with an HTTP API | [HTTP connector](#connect-to-rest-web-services) |

With the first two, the transactions read and write JSON documents: [GetDocument](../../reference-manual/convertigo-objects/fullsync/document-transactions/getdocument/), [PostDocument](../../reference-manual/convertigo-objects/fullsync/document-transactions/postdocument/), [PostBulkDocuments](../../reference-manual/convertigo-objects/fullsync/document-transactions/postbulkdocuments/) and [GetView](../../reference-manual/convertigo-objects/fullsync/other-transactions/getview/). *PostDocument* writes each of its variables as a field of the document. The variables whose name starts with `_use_` are parameters of the transaction, for example `_use_docid`, the identifier of the document read by *GetDocument*. For a complete example, see [Importing data to FullSync databases](#importing-data-to-fullsync-databases).

### Connect to No Code databases

The **NoCode Databases** view of the Studio opens the No Code databases (Baserow) of your Convertigo account, and generates the sequences that read and write a table:

1. Open **Window > Show View > Other... > Convertigo > NoCode Databases**.
2. In the view, open a table, and the view of this table that `List` must read.
3. Select your project in the **Projects** view, then click **Import into '<your project>'**.
4. Choose the sequences to create or update: `List`, `Create`, `Read`, `Update` and `Delete`. Their names start with the names of the database and of the table.
5. Choose the **Accessibility** of the new sequences, and keep **Authentication required** selected if only signed-in users can call them. By default, the sequences are **Hidden** and require authentication. These settings do not change a sequence that already exists.
6. Click **Apply**.

The sequences call the [lib_BaseRow](https://github.com/convertigo/c8oprj-lib-baserow) library.

To use your own Baserow server:

1. Before you open the view, set the `lib_baserow.server`, `lib_baserow.port` and `lib_baserow.https` [global symbols](../../operating-guide/using-convertigo-administration-console/#global-symbols).
2. Create a database token in Baserow, and save it in the `lib_baserow.apikey.secret` symbol. The generated sequences send it to the server.
3. Import the **lib_BaseRow** library in the Studio, as described in its [installation notes](https://github.com/convertigo/c8oprj-lib-baserow#installation).

With your Convertigo account, the view does steps 2 and 3 for you.

### Connect to SAP NetWeaver Systems

The [SAP connector](../../reference-manual/convertigo-objects/sap/sap-connector/) calls the BAPIs of an SAP system through the SAP Java Connector (JCo). Convertigo does not ship this library.

1. Download SAP JCo 3 from SAP, for the system of your server.
2. Install `sapjco3.jar`, without renaming it, and its native library (`libsapjco3.so` on Linux):
   * with the Docker image, in the `/workspace/lib/` folder, then restart the container;
   * in the Studio, in the `plugins/com.twinsoft.convertigo.studio_<version>/lib/` folder of its installation, instead of the file of the same name, then restart the Studio;
   * on another server, in the `WEB-INF/lib/` folder of the web application, instead of the file of the same name, then restart the server.

   Except with the Docker image, which does it for you, the folder of the native library must be in the library path of the system: `PATH` on Windows, `LD_LIBRARY_PATH` on Linux.
3. In the project, create an SAP connector and set **Application server host**, **System number**, **Client**, **User name** and **User password**. Use [global symbols](../../operating-guide/using-convertigo-administration-console/#global-symbols) for the values that change from one server to another.
4. Add an [SAP transaction](../../reference-manual/convertigo-objects/sap/sap-transaction/) for each BAPI, then call it from a Sequence.

**Most common error:** the connector works in the Studio and not on the server. The library must be installed on both, each with the native library of its own system.

### Understanding Data schemas

In Convertigo, all data coming from connectors are described by **Schemas**. This description is based on the XML Schema [https://www.w3schools.com/xml/schema_intro.asp](https://www.w3schools.com/xml/schema_intro.asp), and is automatically handled by Convertigo Studio. 

**Schemas** Can be displayed in the **Schema View**

![SOAP Web Service Schema View](../../images/pguide_img/backend/soap/10_soap_schema_view.png)

By Default, Convertigo is not aware of the Structure (Schema) of data retrieved from a Connector, except when :

* The Connectors have been created from some Structured definition files (Import SOAP or REST YAML/JSON Swagger web Services)
* The Connector has been Created by importing SAP BAPI Transactions
  
The **Schemas** Are used in various parts  of Convertigo Studio and mainly in all **Source Pickers** to display the Structure of the data to bind from Step to Step or to bind from a Service to a FrontEnd UI.

This is why it is important to describe the Data Schema of Connector's transactions to Convertigo. This easy to do as Convertigo provides 2 commands to generate Schemas:

* Execute a Transaction to retrieve some data (F5 when the Transaction is selected), Right Click on a Transaction, and use the **Update Schema from Current Connector data**. This will use the current data displayed in the connector as model to generate a response Schema for this Transaction. The response schema will be seen in the Schema view as **&lt;ConnectorName&gt;_&lt;TransactionName&gt;_ResponseData**.

    {{site.data.alerts.note}}
    Note that transaction's request data schemas are Automatically generated by Convertigo as &lt;ConnectorName&gt;_&lt;TransactionName&gt;_RequestData.
    {{site.data.alerts.end}}

* You can also use the **Update Schema from Transaction definition** command. This will only work on Connectors where Convertigo can introspect the underlying data models, for example SQL Connector transactions.

Once the **Schemas** are generated, you will be able to explore all the data structures in the **Schema View** and to use them in the **Source Picker** (back end data binding) and the **Ngx Picker** (Front End data binding).

Note also that Schemas for **Sequences** are automatically generated by Convertigo by exploring the **Sequence** Data structure steps. You will find them in the **Schema** view as **&lt;SequenceName&gt;_RequestData** and **&lt;SequenceName&gt;_ResponseData**

## Building Backend Services

In Convertigo Back end services are called **Sequences** You can have as many **Sequences** in your projects, when called each Sequence will perform a backend flow executed on the Convertigo servers. Sequences can call Transactions to retrieve  or push data to connectors, perform data structure transformations and compute business logic.

Sequences building blocks are called **Steps**. Each step is executed one after the other (this is why we call this a Sequence). Some steps will build data structures (JSON and XML Steps), some will control the flow of execution (Flow Control Steps) and others will handle miscellaneous tasks like authentications, session management and others.

Sequences can have Input variables that will be used during the execution to provide data used for flow control or for pushing this data to connectors. In a Sequence all variables are Strings, as the connectors are responsible for typing the data to the correct format.

Sequences can call Connector's transactions and of course other Sequences (Sub Sequences) from the same project or from any other project in your workspace. This enables the concept of Sequences libraries projects providing sequences performing various tasks. By convention a library project is named as **lib_&lt;MyLibraryProject&gt;**

Do not give two sequences of a project names that differ only by the letter case, such as `SendMail` and `Sendmail`: the Studio accepts them, but every call runs the first one. The same rule applies to connectors and transactions.

### Calling Transactions

One of the most common tasks performed by a **Sequence** is to call a Connector's transaction. You can do this by using the [Call Transaction Step](../../reference-manual/convertigo-objects/sequencer/steps/convertigo-request-steps/call-transaction/)


![Step Call Transaction](../../images/pguide_img/backend/steps/step_call_transaction.png)


A Sequence can call a transaction from its own project or from any other project installed in your workspace. When executed the [Call Transaction Step](../../reference-manual/convertigo-objects/sequencer/steps/convertigo-request-steps/call-transaction/) will provide the data returned by the Connector as a **Source** to any other following step in the Sequence.

#### Default connector and default transaction (8.5+)

Since Convertigo 8.5, a project does not need a default connector, and a connector does not need a
default transaction. A project that only contains sequences needs no connector at all: if you added
an empty connector only to avoid the error *There is no default connector defined for project*, you
can delete it, if all the servers that run the project use Convertigo 8.5.

A default is only used when a request names no sequence, and leaves out the connector or the
transaction. It is also used when the source of a Call Transaction step names no connector or no
transaction. Convertigo then runs:

1. the default connector, or the only connector of the project;
2. in this connector, the default transaction, or the only transaction.

When there are several and none is the default, nothing runs and the request gets an error. Name the
transaction in the request with `__connector` and `__transaction`, or choose a default in the Studio:
right-click the connector or the transaction, then **Default connector** or **Default transaction**.

A project that already has its defaults works as before.

### Understanding the "Source" concept

**Sources** are a key concept in Convertigo. The basic idea is that each **Step** can provide data to the following steps in the execution flow. So, a given step can 'Source' some data from an other step previously executed.

The **Source Picker Tool** will display the data structure tree provided by a step when you right click on a step ->Show in Picker

![Step Call Transaction Source Picker](../../images/pguide_img/backend/soap/08a_soap_call_step_source_picker.png)

If you want to link (We can also say 'Source') data provided by a step to an other Step, you will just have to Drag & Drop the wanted tree element **TXT** to the destination steps.

![Source Picker Drag](../../images/pguide_img/backend/steps/step_call_transaction_drag_source.gif) 

An other way to do this is to use the **Source** property of a Step and click on the [...] button to open source selector window.

![Step Element Drag Source](../../images/pguide_img/backend/steps/step_element_source.png)

Select the Step from where you want to 'Source' data from. (All Red Steps can not be sourced as they will be executed after your step) And pick in the tree data structure the **TXT** element you want to bind to your step.

![SOAP Web Service New project name](../../images/pguide_img/backend/steps/step_element_source_select_manually.png)

#### XPath models

**XPaths** are a way to point to the data structure elements values we will want to source. This follows a standard syntax described [here](https://www.w3schools.com/xml/xpath_syntax.asp). In most cases, the source picker generates a valid XPath for you. You can include a dynamic JavaScript expression using **{% raw %}{{{ expression }}}{% endraw %}**. You can find below some very common XPath Use cases:

|XPath  sample | Usage |
|--------|-------|
|/data1/data2/data3/text() | Will select the **data3** node value if there is only one **data3** occurrence in the structure or all **data3** values (concatenated) if there are several occurrences of **data3** |
|/data1/data2/data3[1]/text() | Will select all the first **data3** occurrence value |
|/data1/data2/data3[@originalKeyName = 'MyKey']/text() | Will select the **data3** occurrence having an attribute **'originalKeyName'** equal to **'MyKey'**. Convertigo adds this attribute when it changes the JSON key to name the element: the key `my-key` becomes the element `my_key`. The **Object**, **Array** and **Field** steps always add it |
|/data1//data4/text() | Will select all **data4** node values that are under the **data1** node whatever is their tree depth |
|/data1/data2/data3[@name = '{% raw %}{{{ myVarName.toLowerCase() }}}{% endraw %}']/text() | Will select the **data3** occurrence having a attribute **'name'** equal to the dynamic JavaScript expression **myVarName.toLowerCase()** |

**XPaths** are a powerful selector tools to be able to 'Source' data from any structure.

### Build logic flows

Sequences can have logic flows such as If/Then/Else decisions, Iterators and loops, or Parallel executions. The execution is based on a graphic tree as follows:
* For **If** steps, every step under a If node will be executed if the If condition matches. If not the flow will continue to steps on the same level.
* For **If / Then / Else** steps, every step under the **Then** Step will be executed if the If condition matches. If not, all the steps under the **Else** will be executed. At the end the flow will continue to steps on the same level.
* For **Iterators** and **loops** all steps under an **Iterator** Step will be executed repeatedly for each Iteration. When the iterations are finished the flow will continue to the step at the same level.
* For **Parallel** steps, Each step under a **Parallel** Step will be executed at the same time. The sequence will resume to the next Step at the same level when all the Steps finished their executions.

![SOAP Web Service New project name](../../images/pguide_img/backend/steps/steps_flow.png)

### Iterate on patterns

Sequences can use iterators or Loops Steps to perform several times step executions. The most used step for this is the [Iterator](../../reference-manual/convertigo-objects/sequencer/steps/flow-control-steps/iterator/) Step. The step's **source** property will be used to know on what occurrences the Iterator Step should loop. You can use the **Source Picker** to bind the Iterator's source to any previous step data structure holding multiple occurrences of data. for example if a **Call Transaction** Step returns this data structure :

```xml
<clients>
    <item>
        <id>1</id>
        <name>test</name>
    </item>
    <item>
        <id>2</id>
        <name>test2</name>
    </item>
</clients>
```

| XPath | Will iterate on |
|-------|---------------|
|/clients/item | All **item** objects in **clients** |
|/clients/item/name | All **name** of **item** objects in **clients** |
|//item | All **item** objects |
|/clients/item[contains(./name/text(), 'test')] | All **item** objects where the **name** field contains the 'test' string |

As you see you can use the full power of **XPath** expressions to fine tune your iteration patterns. If you remember, all Steps can be a 'Source' to other Steps. This is also true for the **Iterator** step. The step can be sourced to get current Iteration data.

This is why in any Step under an **Iterator** you can source it from the Iterator with a given XPath. for example if the Iterator iterates on **/clients/item** :

| XPath | data |
|-------|---------------|
|./id/text() | Will represent the **id** value of the current  iterated **item** in **clients** |
|./name/text() | Will represent the **name** value of the current  iterated **item** in **clients** |


### Understanding variables

Any Sequence in Convertigo can have input variables. These variables can be used all along the Sequence execution flow and passed to Subsequences or Transactions. Variables can be accessed within the Sequence in 2 ways :

* By Using the [Input Variables](../../reference-manual/convertigo-objects/sequencer/steps/others/input-variables/) step. This step is generally the  first step in a sequence and represents all the Input Variables of the sequence. Any other step can 'Source' a given variable from this step.
* The variable is also automatically inserted in the JavaScript scope of the Sequence. You can access it within any [SequenceJS](../../reference-manual/convertigo-objects/sequencer/steps/javascript-steps/sequence-js/) or within any **jXXXX** type of step such as [jIf](../../reference-manual/convertigo-objects/sequencer/steps/flow-control-steps/jif/) or [jDoWhile](../../reference-manual/convertigo-objects/sequencer/steps/flow-control-steps/jdowhile/)

Variables are not typed and are always considered as Strings. It is the Sequence (And Connector) responsibility to handle type conversions properly. For example, if a variable is passed to a SQL connector Transaction, CAST it in the SQL request of the Transaction to the type of the table column.

Sequences variables will also appear in the Front End builder as [CallSequence](../../reference-manual/convertigo-objects/mobile-application/ngx-components/action-components/callsequence/) Variables you will be able to bind to UI components.

### Compute data & business logic

#### Integrating JavaScript code
To write JavaScript code in a Sequence use the **Sequence JS** step. There is completion for some standard JS objects and functions.

![Step Call Transaction Source Picker](../../images/pguide_img/backend/js/sequence_js_math_completion.png)

![Step Call Transaction Source Picker](../../images/pguide_img/backend/js/sequence_js_math_floor_completion.png)

Once a JavaScript variable is declared, it is available in all JS Steps of the Sequence.
Variables of a sequence are automatically added to the JavaScript scope of the Sequence and are available as Strings by their name.  

JavaScript variables can come from JS Steps too (JSimpleSource, etc...) and are accessible in a Sequence JS step where they can be modified. You can also access JS variables and modify them directly in a jElement Step, for example, in the '**Expression**' property of the Step, but this is a one line editor. For longer script, use preferably a **Sequence JS** step.

![Step Call Transaction Source Picker](../../images/pguide_img/backend/js/sequence_js_random_number_result.png)

##### Calling some java code

To write Java invocation code in a Sequence use the **Sequence JS** step. You will just have to write the full package name to reference the Java class. For the standard JDK classes there is completion for the classes and methods.

![Step Call Transaction Source Picker](../../images/pguide_img/backend/js/sequence_js_java_completion.png)

![Step Call Transaction Source Picker](../../images/pguide_img/backend/js/sequence_js_java_sleep.png)

##### Using third party java libraries

To use external Java libraries, copy the classes or JAR files in a folder called '**libs**' in your project. Then, write your Java invocation code in a **Sequence JS** step. There will be no completion though. You will just have to write the full package name prefixed with the word '**Packages**'.

Since Convertigo 8.5, a replaced library is used without restart, and a project can also contain Java sources or declare the jars to download: see [Add your own Java code or library](../../reference-manual/convertigo-mbaas-server/javascript-objects-apis/#add-your-own-java-code-or-library).

![Step Call Transaction Source Picker](../../images/pguide_img/backend/js/sequence_js_load_jar_libs.png)

Often, to display and use properly variables data, you will have to convert them to Strings. To do so, just add an empty string to it (empty double quotes).

![Step Call Transaction Source Picker](../../images/pguide_img/backend/js/sequence_js_number_non_cast.png)

![Step Call Transaction Source Picker](../../images/pguide_img/backend/js/sequence_js_number_string_cast.png)

##### Using third party JavaScript libraries

To use an external JS library, copy the JS file in your project and in a **Sequence JS** Step use function '**include("<path_to_js_file>")**' to load file. This will automatically eval script in the Sequence JS scope and you can use it in a **Sequence JS** Step or in **JS element** Steps.

![Step Call Transaction Source Picker](../../images/pguide_img/backend/js/sequence_js_external_lib.png)

**include** runs the file again for each request. To run it only once, put the call in **use("<JavaScript code>")**: it runs the code given as text the first time, then returns the same result to all the requests until the project is reloaded. Use it for a library that keeps no data of a request, and whose file ends with the value to share:

```javascript
// js/prices.js in the project
({
    withTax: function (amount) { return amount * 1.2; }
})
```

```javascript
// in a Sequence JS step
var prices = use("include('js/prices.js')");
var total = prices.withTax(100);
```

#### Returning JSON arrays and types

A sequence builds XML, converted to JSON for a client that asks for JSON. When an element is repeated, the result is an array. A list that contains a single item then becomes an object, and the client must handle both cases.

To always return an array, use the [Array](../../reference-manual/convertigo-objects/sequencer/steps/json-steps/array/), [Object](../../reference-manual/convertigo-objects/sequencer/steps/json-steps/object/) and [Field](../../reference-manual/convertigo-objects/sequencer/steps/json-steps/field/) steps of the **JSON** category. They also set the type of each value.

With the XML steps, add an [Attribute](../../reference-manual/convertigo-objects/sequencer/steps/xml-steps/attribute/) step to the element, with `type` in its **Node name** property. The value of the attribute is the JSON type: `object`, `array`, `string`, `boolean`, `number`, `integer`, `long`, `float`, `double` or `null`. For example, this XML:

```xml
<orders type="array">
    <order type="object">
        <id>1001</id>
        <amount type="number">120</amount>
    </order>
</orders>
```

gives this JSON, where the name of the items, `order`, does not appear:

```json
{"orders": [{"id": "1001", "amount": 120}]}
```

The types are used when the **JSON requester output** property of the project is `use type attributes`, its value in a new project.

### Reading & Writing data files
Convertigo has different Steps to Read or Write data files from different formats (XML, CSV, JSON). You can also write your own data file reader/writer in a Sequence JS step using Java.

#### Read JSON Step
Use the [Read JSON](../../reference-manual/convertigo-objects/sequencer/steps/file-management-steps/read-json/) Step to load data from a JSON file.
![Step READ JSON](../../images/pguide_img/backend/read_write_file/read_json.png)

| Property | Description |
|----------|-------------|
| **Key**      | Fill this property with a value for the parent object. |
| **Source**   | This property is a Javascript field to fill with a file path. It can be an **absolute** path or a **relative** path using **./** (relative to the workspace folder) or **.//** (relative to the project folder) |
| **JSON Sample**      | Fill this property with the result JSON structure in order to have a schema usable in the Source picker. |

If you double-click the [Read JSON](../../reference-manual/convertigo-objects/sequencer/steps/file-management-steps/read-json/) Step, it will update the Source picker schema.

#### Write JSON Step
Use the [Write JSON](../../reference-manual/convertigo-objects/sequencer/steps/file-management-steps/write-json/) Step to write data to a JSON file.
![Step WRITE JSON](../../images/pguide_img/backend/read_write_file/write_json.png)

| Property | Description |
|----------|-------------|
| **Encoding**      | Set the **Encoding** property with a value for the charset encoding (ISO-8859-1, UTF-8, ...). |
|   **Output file**     | This property is a Javascript field to fill with a file path. It can be an **absolute** path or a **relative** path using **./** (relative to the workspace folder) or **.//** (relative to the project folder) |


#### Read CSV Step
Use the [Read CSV](../../reference-manual/convertigo-objects/sequencer/steps/file-management-steps/read-csv/) Step to load data from a CSV file.
![Step READ CSV](../../images/pguide_img/backend/read_write_file/read_csv.png)

| Property | Description |
|----------|-------------|
| **Column tag**      |  Defines the columns tag name. Default value is **col**. Unused if **Title line** is set to **true**  |
| **Encoding**   | Set the **Encoding** property with a value for the charset encoding (ISO-8859-1, UTF-8, ...). |
| **Line tag**  |  Defines the lines tag name. Default value is **line**.  |
|   **Source**   |  This property is a Javascript field to fill with a file path. It can be an **absolute** path or a **relative** path using **./** (relative to the workspace folder) or **.//** (relative to the project folder)  |
|   **Separator**   |  Defines the CSV separator. Default value is **,**.  |
|   **Title line**   |  Defines whether the CSV file has a title line or not. If exists, the keys are named by the first title line of CSV file. Default value is **false**.   |
|    **Vertical direction**  |  Defines the array reading direction. Default value is **false** (horizontal) |

If you double-click the [Read CSV](../../reference-manual/convertigo-objects/sequencer/steps/file-management-steps/read-csv/) Step, it will update the Source picker schema.

#### Write CSV Step
Use the [Write CSV](../../reference-manual/convertigo-objects/sequencer/steps/file-management-steps/write-csv/) Step to write data to a CSV file.
![Step WRITE CSV](../../images/pguide_img/backend/read_write_file/write_csv.png)

| Property | Description |
|----------|-------------|
| **Append timestamp**   | If **true**, a timestamp is added to the name of the file, before its extension: `orders.csv` becomes `orders.<timestamp>.csv`. Its format is `yyyyMMddHHmmssSSS` since Convertigo 8.5. In 8.4, it is `yyyymmddHHmmssSSS`, where `mm` is the minutes in both places: it does not contain the month, and the files do not sort by date. Default value is **false** |
| **Encoding**   | Set the **Encoding** property with a value for the charset encoding (ISO-8859-1, UTF-8, ...). |
|   **Output file**     | This property is a Javascript field to fill with a file path. It can be an **absolute** path or a **relative** path using **./** (relative to the workspace folder) or **.//** (relative to the project folder) |
| **Separator**   | Defines the CSV separator. Default value is **;**, while the **Read CSV** step reads **,** by default. |
| **Append Result**   | If **true**, add data result at the end of the file. Default value is **false** |
| **End line type**   | Define the new line character for each row in file. Default value is **windows** |

#### Read XML Step
Use the [Read XML](../../reference-manual/convertigo-objects/sequencer/steps/file-management-steps/read-xml/) Step to load data from an XML file.
![Step READ XML](../../images/pguide_img/backend/read_write_file/read_xml.png)

| Property | Description |
|----------|-------------|
| **Source**   | This property is a Javascript field to fill with a file path. It can be an **absolute** path or a **relative** path using **./** (relative to the workspace folder) or **.//** (relative to the project folder) |

If you double-click the [Read XML](../../reference-manual/convertigo-objects/sequencer/steps/file-management-steps/read-xml/) Step, it will update the Source picker schema.

#### Write XML Step
Use the [Write XML](../../reference-manual/convertigo-objects/sequencer/steps/file-management-steps/write-xml/) Step to write data to an XML file.
![Step WRITE XML](../../images/pguide_img/backend/read_write_file/write_xml.png)

| Property | Description |
|----------|-------------|
| **Append timestamp**   | If **true**, a timestamp is added to the name of the file, before its extension: `orders.xml` becomes `orders.<timestamp>.xml`. Its format is `yyyyMMddHHmmssSSS` since Convertigo 8.5. In 8.4, it is `yyyymmddHHmmssSSS`, where `mm` is the minutes in both places: it does not contain the month, and the files do not sort by date. Default value is **false** |
| **Default root tag name**   | Defines the root element tag name. Default value is **document** |
| **Encoding**   | Set the **Encoding** property with a value for the charset encoding (ISO-8859-1, UTF-8, ...). |
|   **Output file**     | This property is a Javascript field to fill with a file path. It can be an **absolute** path or a **relative** path using **./** (relative to the workspace folder) or **.//** (relative to the project folder) |
| **Append Result**   | If **true**, add data result at the end of the file. Default value is **false** |

#### Write B64 Binary Step
Use the [WriteBase64](../../reference-manual/convertigo-objects/sequencer/steps/file-management-steps/write-binary-from-base64/) Step to write data to a binary file.
![Step WRITE B64](../../images/pguide_img/backend/read_write_file/write_b64.png)

| Property | Description |
|----------|-------------|
| **Append timestamp**   | If **true**, a timestamp is added to the name of the file, before its extension: `invoice.pdf` becomes `invoice.<timestamp>.pdf`. Its format is `yyyyMMddHHmmssSSS` since Convertigo 8.5. In 8.4, it is `yyyymmddHHmmssSSS`, where `mm` is the minutes in both places: it does not contain the month, and the files do not sort by date. Default value is **false** |
|   **Output file**     | This property is a Javascript field to fill with a file path. It can be an **absolute** path or a **relative** path using **./** (relative to the workspace folder) or **.//** (relative to the project folder) |
| **Source**   | Selects a Base64 text in the result of a previous step of the sequence. The step decodes it and writes the binary file. |

#### Read Text file
If you need to read data from a Text file or any other data format not covered by existing Steps you can write your own Java code, for example:
![Step READ TEXT](../../images/pguide_img/backend/read_write_file/read_java.png)
#### Write Text file
If you need to write data to a Text file or any other data format not covered by existing Steps you can write your own Java code, for example:
![Step READ TEXT](../../images/pguide_img/backend/read_write_file/write_java.png)

#### Reading a file written by another instance (8.4.9+)

When several instances
[share a workspace](../../operating-guide/using-convertigo-administration-console/#instances-sharing-a-workspace),
some shared storages, such as NFS with the default client options or s3fs, show a
file written by another instance with a delay: the file is still missing, or still
has its previous content. Before reading such a file in a **Sequence JS** step, wait
until it is visible:

```javascript
var SharedFileUtils = com.twinsoft.convertigo.engine.util.SharedFileUtils;
if (!SharedFileUtils.awaitVisible(path)) {
    // the file is still missing after 3 seconds
}
```

- `awaitVisible(path)` takes the absolute path of the file. It returns `true` at once
  when the file is visible, and waits 3 seconds at most otherwise.
- `awaitVisible(path, timeout)` sets the longest wait, in milliseconds.
- `awaitVisible(path, 0, -1, sha256, timeout)` also waits for the expected content,
  given by its SHA-256 in hexadecimal, for example computed by the instance that
  wrote the file with `SharedFileUtils.sha256(path)`.

On a storage that shows the files at once, the call costs a single check. Otherwise,
each attempt lists the folder of the file, and reads the file when a SHA-256 is
given: avoid it on large files and in folders of thousands of files.

### Understanding session management

A Session represents the relation between a Convertigo Server Client (Mobile App, Web App or API Consumer) to the Backend. Each time a client invokes a backend service a session is established. The server keeps the sessions, and the client receives an HTTP cookie for its session. A client that sends this cookie with its next calls keeps the same session.

Sessions enables Stateful programming having the Convertigo Server to hold some backend client data across multiple service invocations. This does not mean that Stateful programming is mandatory, you can also be stateless by explicitly destroying sessions after each service invocation.

Sessions are automatically handled by Convertigo Server and are kept alive using the **HTTP session Timeout**  property in the project (See [Project](../../reference-manual/convertigo-objects/common/project) Object). If no requests come from a client for a given session after the Timeout, the session will be automatically closed.

#### Stateful programming

This is the default mode for Convertigo Applications. When a client invokes a service (Sequence), a session will be established between this client and the Convertigo server. All subsequent calls will be done within this same session.

One of the main usage of sessions are Authentication mechanisms. By default sessions are not Authenticated, preventing Sequences having the **Authenticated context required** property set to **true** to run. At any time, If a Sequence calls the [SetAuthenticatedUser](../../reference-manual/convertigo-objects/sequencer/steps/http-session-management/set-authenticated-user) step, the session will be authenticated and any Sequence having the **Authenticated context required** property set to **true** will be allowed to run. 

As the current authenticated user is kept in the session, you can at any time use the [GetAuthenticatedUser](../../reference-manual/convertigo-objects/sequencer/steps/http-session-management/get-authenticated-user) step to retrieve the current authenticated user from the session. You can also use the session steps to store and retrieve data from the session.

| Step | Description|
|------|------------|
|[GetFromSession](../../reference-manual/convertigo-objects/sequencer/steps/http-session-management/get-from-session) | Get A String from the current Session |
|[GetObjectFromSession](../../reference-manual/convertigo-objects/sequencer/steps/http-session-management/get-object-from-session) | Get a JavaScript Object from the current session |
|[SetInSession](../../reference-manual/convertigo-objects/sequencer/steps/http-session-management/set-in-session) | Set a String an the current session |
|[SetObjectInSession](../../reference-manual/convertigo-objects/sequencer/steps/http-session-management/set-object-in-session) | Set a JavaScript Object in the current session |

{{site.data.alerts.note}}
Sessions are use for Licensing control for Concurrent session licensing Schemes (B2C Licensing). Your Convertigo Server license will authorize a limited amount of sessions. Be sure to set your project's Session timeout to a reasonable amount to make sure they will be automatically closed on user inactivity. The Default is 30 minutes (1800 Seconds).
{{site.data.alerts.end}}

#### Stateless programming

Stateless programming is done by just closing the session explicitly after having executed a Sequence. In this case Convertigo server will not hold data across different service (Sequence) invocations. This is sometimes used for RESTful APIs, where the client holds the state. In this mode, your Sequences must be allowed to run without an authenticated user: set their **Authenticated context required** property to **false**.

The Sequence must then check itself that the caller is allowed to run it, for example with a token or an API key sent by the client.

To explicitly close a session after a Sequence execution add as the last step a **RemoveSession** Step.

##### Calling a sequence without session (8.5+)

A webhook, a script or another server often keeps no cookie: each of its calls opens a new session,
which counts in the license until it expires. To avoid it, the caller adds `__removeSession` to the
request:

```bash
curl "https://my.server/convertigo/projects/MyProject/.json?__sequence=MySequence&__removeSession"
```

Since Convertigo 8.5, such a request creates no session: the response has no `JSESSIONID` cookie, and
the request counts in the license only while it runs. Calls sent together do not wait for each other.

- What the sequence stores in the session, including the authenticated user, is lost at the end of the
  request. The sequences and transactions it calls still share it. The caller must therefore
  authenticate each request, for example with a token in a header.
- If the caller sends the cookie of a valid session, the request uses this session, then ends it,
  unless it still holds a context or is logged in to the administration.
- To keep the session after the request, do not send this parameter, or send `__removeSession=false`.

By default, the operations of a REST API also create no session: see their **Terminate session**
property. Unlike `__removeSession`, they never use the session of the caller, even if it sends its
cookie.

### Setting up FullSync on back-ends

#### Importing data to FullSync databases

**Goal:** copy data of a back end, for example a SQL table, into a FullSync database, and run the import again without creating duplicates.

1. In the FullSync connector, create a [PostBulkDocuments](../../reference-manual/convertigo-objects/fullsync/document-transactions/postbulkdocuments/) transaction with these properties, and with a variable `_use_json_base`:
   * **Policy**: *merge*, to update the documents that already exist.
   * **Update if changed**: *true*, to write only the documents that changed.
   * **Acl Policy**: *Anonymous*, to synchronize the documents with every user. With *From authenticated user*, they belong to the user who runs the import.
2. Create a Sequence that reads the data and gives each document a stable `_id`, made from the key of the back end.
3. Call the transaction once, with all the documents in `_use_json_base`.
4. Run the Sequence from the [scheduler](../../operating-guide/using-convertigo-administration-console/#scheduler) to import regularly.

Example, with a transaction named `SaveOrders`. The Sequence `ImportOrders` has two steps:

* A *Sequence JS* step. Replace `rows` with the result of your connector:

```javascript
var rows = [
  { number: "1001", customer: "Smith", amount: 120 },
  { number: "1002", customer: "Garcia", amount: 80 }
];
var docs = [];
for (var i = 0; i < rows.length; i++) {
  docs.push({
    _id: "order-" + rows[i].number,
    type: "order",
    customer: rows[i].customer,
    amount: rows[i].amount
  });
}
var _use_json_base = JSON.stringify(docs);
```

* A *Call Transaction* step on `SaveOrders`, with the variable `_use_json_base`. The variable has no source, so it takes the JavaScript variable of the same name.

The first run creates both documents. A second run with the same data writes nothing, so the devices have nothing to synchronize.

**Most common error:** each import creates the documents again. They have no `_id`, so the database gives them a new one each time.

#### Creating Views on data

A FullSync view contains a map function and, optionally, a reduce function that
aggregates the emitted values. CouchDB can call a custom reduce function with
`rereduce = true` to combine partial results. In that case, `values` contains the
partial aggregates, not the original emitted values: a count function must sum
those counts rather than return `values.length` again.

##### Checking legacy count functions (8.4.7+)

The default count reduce created by older Studios ignored `rereduce`. A view could
therefore appear correct in the Studio but return an incorrect count on CouchDB
once it indexed enough documents, including when querying grouped results.

Since 8.4.7, newly created default count functions handle partial results, and the
Studio's embedded FullSync also exercises custom reduce functions with
`rereduce`. **Existing view functions are not migrated automatically.**

To repair an unchanged old default count function in the Eclipse Studio:

1. Open the FullSync connector's design document and its **Views** folder in the project tree.
2. Select a view marked `(! legacy reduce ignores rereduce !)`.
3. Right-click the view and choose **Fix legacy count reduce**, then confirm. An open reduce editor is saved and closed before the replacement is checked.
4. Save the project and redeploy it to the target server to keep and publish the repaired function.

The action only replaces the recognized old default template. If you have
customized the function, review its `rereduce` behavior yourself; the Studio does
not overwrite custom logic. For a simple row count, the built-in `_count` reduce
is another option supported by CouchDB and PouchDB.

#### Monitoring client data changes

**Goal:** run a Sequence on the server when a device synchronizes the documents it created or changed, for example to update a back end.

1. Create a Sequence with a **multi-valued** variable named `doc`. It receives the list of the documents.
2. In this Sequence, add an [Input variables](../../reference-manual/convertigo-objects/sequencer/steps/others/input-variables/) step, then an [Iterator](../../reference-manual/convertigo-objects/sequencer/steps/flow-control-steps/iterator/) step with the source `./doc/item` of the *Input variables* step.
3. Under the *Iterator*, add the steps that process one document, for example a *Call Transaction*. Their variables take their source in the *Iterator*: `./customer`, `./amount`.
4. In the FullSync connector, add a **Listener** and select this Sequence:

| Listener | Runs the Sequence for |
| --- | --- |
| [FullSync Update Listener Filter](../../reference-manual/convertigo-objects/fullsync/fullsync-update-listener-filter/) | The documents created or changed. All of them with the default filter `_doc_ids`. |
| [FullSync Update Listener View](../../reference-manual/convertigo-objects/fullsync/fullsync-update-listener-view/) | The documents created or changed that a view selects. |
| [FullSync Delete Listener View](../../reference-manual/convertigo-objects/fullsync/fullsync-delete-listener-view/) | The deleted documents that a view selects. |

The Sequence runs in the background, with the user of the device, and receives at most **Chunk size** documents at a time (10 by default). Its input looks like this:

```xml
<doc>
  <item type="object">
    <type type="string">order</type>
    <customer type="string">Lee</customer>
    <amount type="integer">42</amount>
    <_id type="string">1c024317-397d-4b55-954b-911da4e5450c</_id>
  </item>
</doc>
```

The device does not receive the result or the errors of the Sequence: look for them in the logs of the server.

**Most common error:** the Sequence never runs with a *View* listener. The view must emit the identifier of the document as its key: `emit(doc._id, null)`.

The changes written by a transaction of the server do not run the listeners.

### Optionally expose Services as RESTful services

Start with [Build your first REST API](../first-rest-api/) for a small example you can run in Studio.

**Goal:** give another application a REST API, with its own paths, HTTP methods, status codes and an OpenAPI definition, on top of your Sequences.

You do not need this for a Convertigo front end, which calls Sequences directly. Use it when the caller is another application, a partner or an API gateway.

The API is described in the project by a **UrlMapper** object:

| Object | Role | In the example |
| --- | --- | --- |
| [UrlMapper](../../reference-manual/convertigo-objects/url-mapper/urlmapper/) | One per project. Its **Path prefix** starts all the URLs of the API. | `/orders-api/v1` |
| [PathMapping](../../reference-manual/convertigo-objects/url-mapper/rest-api/mappings/pathmapping/) | A path below the prefix. `{name}` is a path variable. | `/orders/{id}` |
| [Operation](../../reference-manual/convertigo-objects/url-mapper/rest-api/operations/) | An HTTP method of the path, and the Sequence or Transaction it runs. | `GET` runs `GetOrder` |
| [Parameter](../../reference-manual/convertigo-objects/url-mapper/rest-api/parameters/) | A query, header, form or body value, sent to a variable of the Sequence. | `currency` |
| [OperationResponse](../../reference-manual/convertigo-objects/url-mapper/rest-api/responses/operationresponse/) | The status code to answer when an XPath matches the result of the Sequence. | `//notFound` answers `404` |

The API is then available on the server at `/convertigo/api`, followed by the prefix and the path: `https://<server>/convertigo/api/orders-api/v1/orders/1001`.

#### Creating the API

1. Create the Sequences. Set their **Accessibility** to *Private* (a new Sequence is *Public*): they can be called through the API, and not directly by their name. See [Private requestables](../../reference-manual/convertigo-mbaas-server/interfaces-to-convertigo/#calling-private-requestables-847).
2. Right-click the project, choose **New > URL mapper**, and set its **Path prefix**. The paths are shared by all the projects of a server, so choose a prefix that no other project uses, with a version number.
3. Add a **PathMapping** for each path, and set its **Mapping path**. A path variable such as `{id}` goes to the variable of the same name in the Sequence.
4. Add an operation to each path (**GetOperation**, **PostOperation**, **PutOperation**, **DeleteOperation**…) and select the Sequence in its **Target requestable** property.
5. Right-click the operation and choose **Import variables from target requestable** to create its parameters, or add them one by one. A parameter goes to the variable of the same name, or to the one selected in **Mapped variable name**.
6. Add an **OperationResponse** for each status code other than `200`, and set its **XPath condition**. The first response whose XPath matches is used.
7. Deploy the project, then test the API with `curl` or with the Swagger console.

#### Example: an orders API

This project, `OrdersAPI`, reads and creates orders. The data is in the code, so that you can run it as is.

**Sequence `GetOrder`**, *Private*, with the variables `id` and `currency`:

| Step | Setting |
| --- | --- |
| *Sequence JS* | the code below |
| *IfThenElse* | condition `order != undefined` |
| ↳ *Then*: *Complex* `order` with four *jElement* steps | `id` = `id`, `customer` = `order.customer`, `amount` = `order.amount`, `currency` = `currency` |
| ↳ *Else*: *jElement* `notFound` | `"No order " + id` |

```javascript
var orders = {
  "1001": { customer: "Smith", amount: 120 },
  "1002": { customer: "Garcia", amount: 80 }
};
var order = orders[id];
if (!currency) {
  currency = "EUR";
}
```

**Sequence `CreateOrder`**, *Private*, with the variable `order`, which receives the JSON body as a text:

| Step | Setting |
| --- | --- |
| *Sequence JS* | `var data = JSON.parse(order);` |
| *IfThenElse* | condition `data.customer != undefined` |
| ↳ *Then*: *Complex* `created` with three *jElement* steps | `id` = `"1003"`, `customer` = `data.customer`, `amount` = `data.amount` |
| ↳ *Else*: *jElement* `invalid` | `"The customer is missing"` |

**UrlMapper**, with the **Path prefix** `/orders-api/v1`:

| PathMapping | Operation | Target requestable | Parameters | Responses |
| --- | --- | --- | --- | --- |
| `/orders/{id}` | *GetOperation* | `OrdersAPI.GetOrder` | *QueryParameter* `currency` | `//notFound`: `404`<br>`/document/error`: `500` |
| `/orders` | *PostOperation* | `OrdersAPI.CreateOrder` | *BodyParameter* `order`, with **Input content** set to *Do not convert* | `//created`: `201`<br>`//invalid`: `400`<br>`/document/error`: `500` |

The calls, on a server at `http://localhost:28080`:

```bash
API=http://localhost:28080/convertigo/api/orders-api/v1

curl -i "$API/orders/1001?currency=USD"
curl -i "$API/orders/9999"
curl -i -H 'Content-Type: application/json' -d '{"customer":"Lee","amount":42}' "$API/orders"
curl -i -H 'Content-Type: application/json' -d '{"amount":42}' "$API/orders"
```

The first call answers `200`:

```json
{
 "order": {
  "id": "1001",
  "customer": "Smith",
  "amount": "120",
  "currency": "USD"
 }
}
```

The next ones answer `404` with `notFound`, `201` with `created`, and `400` with `invalid`.

#### Protecting the API

To ask for a user name and a password:

1. Create a Sequence with the variables `user` and `password`, which checks them and, if they are right, calls the [SetAuthenticatedUser](../../reference-manual/convertigo-objects/sequencer/steps/http-session-management/set-authenticated-user/) step.
2. Add a [BasicAuthentication](../../reference-manual/convertigo-objects/url-mapper/rest-api/authentications/basicauthentication/) object to the UrlMapper, and select this Sequence in its **Auth requestable** property.
3. Set **Authenticated context required** to *true* on every Sequence to protect.

```bash
curl -i "$API/my-orders"                  # 401
curl -i --user demo "$API/my-orders"      # asks for the password, then 200
```

{{site.data.alerts.important}}
The third step is the one that protects the Sequence. Without it, the credentials are not checked and the operation runs for every caller.
{{site.data.alerts.end}}

By default, the session ends after each call (**Terminate session** property of the operation), so the caller sends its credentials each time.

#### Publishing the definition of the API

| Address | Content |
| --- | --- |
| `/convertigo/openapi?YAML&__project=OrdersAPI` | The OpenAPI definition, for an API gateway or a client generator. Use `JSON` instead of `YAML` for a JSON file. |
| `/convertigo/swagger/dist/index.html?url=<encoded address of the definition>` | The Swagger console, to read and try the API in a browser. |

The definition gives clients the address `/convertigo/openapi` instead of `/convertigo/api`: the operations answer at both. A call to `/openapi` also adapts the JSON to the schema of the response, for example to keep a list with a single item as an array. A call to `/api` skips this step, and is faster.

#### Common errors of a REST API

* **An error of the Sequence answers `200`.** When a step fails, for example on a body that is not valid JSON, the result holds an `error` element but the status stays `200`. Add a response with the XPath `/document/error` and the status `500` to every operation.
* **`404` with an HTML page.** No operation matches the method and the path. Check that the URL contains `/api`, then the **Path prefix**, then the path, and that the project is deployed.
* **The body cannot be read in the JavaScript steps.** By default, a JSON body is converted to XML, to be used as the source of other steps. Set **Input content** to *Do not convert* and use `JSON.parse`, as in the example.
* **The answer is JSON although the caller asks for XML.** The **Output content** property of the operation is *Json* by default. Choose *Use header specific* to follow the `Accept` header.

### Deploying & testing projects on Servers

**Goal:** put a project on a Convertigo server, then check that it answers there.

A project is deployed as an archive, a `.car` file, which holds the project and its built front end. The Studio, the administration console, Gradle and `curl` all send the same archive.

| Deploy with | When |
| --- | --- |
| The Studio | You try your work on a development or test server. |
| The administration console | You received an archive, or you do not have the Studio. |
| Gradle | A CI builds and deploys the project from its Git repository. |
| The administration API | A script deploys an archive that is already built. |

#### Deploying from the Studio

1. Save the project, and change its version if needed: the version is displayed in the list of projects of the server.
2. Right-click the project and choose **Deploy**.
3. Enter the address of the server, for example `https://<server>/convertigo`, and the account of an administrator.
4. For a project with a front end, keep **Build in production mode (recommended)**.
5. Start the deployment and wait for its end.

To only create the archive, right-click the project and choose **Export**. It can then be deployed from the **Projects** page of the administration console: see [Deploying projects](../../operating-guide/using-convertigo-administration-console/#deploying-projects).

#### Deploying from a CI

With the Gradle files of the project (see [Setting up gradle tasks](../devops/#setting-up-gradle-tasks)), one command builds the front end, creates the archive and deploys it:

```bash
./gradlew deploy \
  -Pconvertigo.mobileBuilder.mode=production \
  -Pconvertigo.deploy.server=https://<server>/convertigo \
  -Pconvertigo.deploy.user=admin \
  -Pconvertigo.deploy.password="$C8O_PASSWORD"
```

Keep the password in the secrets of the CI, here in the variable `C8O_PASSWORD`. Without a server address, the task is skipped with a warning and nothing is deployed.

#### Example: deploy an archive and test it

This script deploys `OrdersAPI.car`, the project of the [REST API example](#example-an-orders-api), then checks an answer of the API. It stops with an error if one of the steps fails.

```bash
#!/usr/bin/env bash
# Usage: C8O_PASSWORD=... ./deploy-and-test.sh OrdersAPI.car
# Requires Bash, curl and Python 3.
set -euo pipefail
CAR=$1
C8O_URL=${C8O_URL:-http://localhost:28080/convertigo}
JAR=$(mktemp)
trap 'rm -f "$JAR"' EXIT

admin() {
  local service=$1; shift
  curl -sS --fail-with-body -b "$JAR" -c "$JAR" "$@" "$C8O_URL/admin/services/$service"
}

# 1. log in: a refused login also answers 200, so check the text
printf %s "$C8O_PASSWORD" | admin engine.Authenticate \
  -d authType=login -d "authUserName=${C8O_USER:-admin}" \
  --data-urlencode authPassword@- | grep -q '<authenticated>true</authenticated>' \
  || { echo "Login refused" >&2; exit 1; }

# 2. deploy
admin projects.Deploy -F "file=@$CAR" | grep 'successfully deployed'

# 3. test
curl -sS --fail "$C8O_URL/api/orders-api/v1/orders/1001" | python3 -c '
import json, sys
order = json.load(sys.stdin).get("order", {})
if order.get("customer") != "Smith":
    sys.exit("Unexpected order response")
'
echo "Deployed and tested"
```

[Administration API](../../operating-guide/administration-api/) describes these services, the accounts limited to deployment, and how to follow a long deployment.

#### Testing on the server

1. In the administration console, open the **Projects** page and check the version of the project.
2. Open the front end at `https://<server>/convertigo/projects/<project>/DisplayObjects/mobile/index.html`.
3. Run the Sequences from the [Dashboard](../../operating-guide/using-convertigo-dashboard/) of the server, or call a public Sequence with `curl`:

   ```bash
   curl "https://<server>/convertigo/projects/<project>/.json?__sequence=<sequence>&<variable>=<value>"
   ```

4. If the answer is not the expected one, read the [logs](../../operating-guide/using-convertigo-administration-console/#logs-page) of the server.

#### Application deployed without its build (8.5+)

The front end of an NGX project must be built before the deployment: a production build in the Studio
or in a CI. Without this build, users got a page asking to run it in a Studio.

Since Convertigo 8.5, the server can build it. Set its **What this server builds** property
(`server_build`) to `all`:

- When a project without build is loaded, at the deployment or at startup, the server builds its
  application in the background, one project at a time. The first build downloads the packages and takes
  a few minutes.
- Meanwhile, the address of the application answers with the HTTP status 503 and a page that tells the
  state of the build. This page reloads when the application is ready.
- Several servers that share a workspace build the application once.
- If the build fails, the engine log contains its last lines. The server tries again when the project is
  loaded again.

An application already built is never built again. By default, the property is `none`: the server
builds nothing, and the page tells that the application is not built. See
[What a server builds](../../reference-manual/convertigo-mbaas-server/javascript-objects-apis/#what-a-server-builds-85)
for the other values.

#### Common errors of a deployment

* **It works in the Studio and not on the server.** The project uses a [global symbol](../../operating-guide/using-convertigo-administration-console/#global-symbols), a connection or a referenced project that exists only in the Studio. Declare the symbols and deploy the referenced projects on the server.
* **A private Sequence answers in the Studio and is refused on the server.** The Studio can run a *Private* Sequence for the developer, and an administrator can run it from the console of the server. The other callers are refused. Set the **Accessibility** to *Public* or *Hidden* if a client calls it directly.
* **The page of the application is not found, or is an old one.** The archive holds no build of the front end. Deploy again with a production build.

### Debugging & Monitoring

Debugging a sequence can consist of adding Log steps or more complex custom logs throughout its execution. It is also possible to perform a Step by Step execution of a sequence by using its Debug mode feature.
#### Setting log levels

Setting log levels for the different loggers will permit you to [debug your sequences](#debugging--monitoring) or to see only important your [custom logs](#adding-custom-logs) as milestones throughout execution.
Lowering log levels will be used to save CPU and I/O disk, but debugging an application will be harder.
Raising log levels will consume more CPU, I/O disk ans disk space, but it will be easier to debug an application or to follow the application flow.
Each log levels display logs from **ERROR** up to the target level.
**ERROR** is the lowest log level and **TRACE** is the higher.
##### Studio
![Log Level Studio](../../images/pguide_img/backend/logs/custom_logs_level_studio_05.png)

##### Server
![Log Level Server](../../images/pguide_img/backend/logs/custom_logs_level_server_06.png)
#### Adding custom logs

Throughout sequence execution you can add [Logs](https://doc.convertigo.com/documentation/latest/reference-manual/convertigo-objects/sequencer/steps/others/log/) Steps to place different messages, data or debug values in Convertigo logs.

![Log Step](../../images/pguide_img/backend/logs/custom_logs_step_01.png)

![Log Step](../../images/pguide_img/backend/logs/custom_logs_step_02.png)

You may also use the **log** object in a **sequence JS** step to add logs when using more complex code. The different log methods are *error(String)*, *warn(String)*, *info(String)*, *debug(String)*, *trace(String)*. They affect the **Context** logger.

![JS Log](../../images/pguide_img/backend/logs/custom_logs_js_03.png)

![JS Log](../../images/pguide_img/backend/logs/custom_logs_js_04.png)

**Note:** To be able to see your different log levels, you must set the target logger high enough to see logs and below levels. For example, if you set the **Context** logger level to **WARN**, you will only see logs *ERROR* and *WARN*. If you set it to **TRACE** you will see *ERROR*, *WARN*, *INFO*, *DEBUG* and *TRACE* logs. See [Setting log levels](#setting-log-levels) for more details.

#### Finding broken sources and inactive objects

Since 8.4.6, the Studio finds the objects whose source is broken, and the objects that are
not active. Open the **Search** dialog, then its **Convertigo Search** tab, and check
**Broken sources** or **Inactive objects**. When both are checked, only the objects that
match both are found. The text to search can stay empty.

#### Finding where an object is used

Select an object in the **Projects** view: the **References** view shows the objects that use it, and the objects it uses. It handles projects, connectors, transactions, sequences, screen classes, and the shared components and shared actions of an application. Click an object in the **Source** or **Target** column to select it in the **Projects** view.

#### Web log viewer in the Studio

The **Engine Log** view of the Studio shows the logs of its engine. Since 8.5, it is the log
viewer of the [administration console](../../operating-guide/using-convertigo-administration-console/),
with the same filters. If the view is closed, open the **Convertigo** menu, then **Open engine log
viewer**. A workspace of a previous Studio gets the new viewer without any change.

The former view is still available: open **Window > Show View > Other...**, then **Convertigo >
Engine Log (SWT legacy)**.

In the Studio 8.4.4 and later 8.4 versions, the former view is the default one, and the web viewer is a
preview: open the **Convertigo** menu, then **Open web log viewer preview**.

#### Debug mode

Convertigo integrates a Step by Step Sequencer debugger.

Double-click a Sequence to open its interface in the right panel.\
You will see a toolbar with buttons:

![Debug Mode Toolbar](../../images/pguide_img/backend/debug/debug_mode_bar.png)

1. **Debug mode** toggle button: To activate/deactivate debug mode.
2. **Continuous debug mode** button: Stops Step by Step mode and execute all Steps continuously.
3. **Pause the debug process** button: Pauses the **Continuous debug mode**.
4. **Step by step debug mode** button: Click here to execute and reach next Step in Sequence.
5. **Execute again** button: Launches the debug of the Sequence.
6. **Stop the current sequence** button: Stops execution of the Sequence.
7. **XML requester** button: Displays the response of the Sequence in XML.
8. **JSON requester** button: Displays the response of the Sequence in JSON.
9. **Show the full result** button: A big response is truncated. Click this button to display all of it.

To debug a Sequence, first step is to click the **Debug mode** button (1).

![Debug Mode Step 1](../../images/pguide_img/backend/debug/debug_mode_step_01.png)

Next step is to click the **Execute again** button (5)

![Debug Mode Step 2](../../images/pguide_img/backend/debug/debug_mode_step_02.png)

Then, to run the Steps one by one, click the **Step by step debug mode** button. The current Step will be highlighted in green.

![Debug Mode Step 3](../../images/pguide_img/backend/debug/debug_mode_step_03.png)

![Debug Mode Step 4](../../images/pguide_img/backend/debug/debug_mode_step_04.png)

The Sequence response will also be displayed step by step.

![Debug Mode Step 5](../../images/pguide_img/backend/debug/debug_mode_step_05.png)

Finally, when reaching the last Step in Sequence you will get the response in the viewer.

![Debug Mode Step 6](../../images/pguide_img/backend/debug/debug_mode_step_06.png)

#### JavaScript debugger (8.5+)

**Backend Debug** works inside JavaScript run by the Studio engine, including
Sequence JS steps, script expressions, transaction handlers, and project scripts
loaded with `include()` or `use()`. Use the sequence editor's [Debug mode](#debug-mode)
when you want to move between Convertigo steps.

##### Set a breakpoint and inspect a request

1. In the **Convertigo** perspective, select the **Backend Debug** tab. If it is
   closed, open **Window > Show View > Other… > Convertigo > Backend Debug**. Then
   choose **Start debugger** in the view's toolbar.
2. In **Projects**, double-click the **Sequence JS** step to open its JavaScript.
   In a test step, for example, write:

   ```javascript
   var items = 3;
   var total = items * 2;
   var message = "Total: " + total;
   ```

   Save the script. Double-click in the left margin of the editor, beside the
   line that assigns `total`, to add a breakpoint.
3. Run the Sequence, Transaction or test case from its Studio editor. The
   JavaScript editor highlights the paused line. In **Call Stack**, select a
   frame to see its variables in **Scope**. In the example, `items` is `3`.
4. Choose **Step over** to execute the assignment. `total` is now `6`. Use
   **Add watch** in **Watch** to follow `total` during later pauses. In the
   debugger's **Console**, enter `total + 1` and press Enter to see `7`. An
   evaluation runs in the selected frame and can change the request's data.
5. Choose **Continue** to resume. **Step into** follows a call into its code and
   **Step out** runs until the current function returns. Use **Pause next** to
   stop at the next JavaScript line, or **Break on exceptions** to pause when
   the script throws an exception.
6. Choose **Stop debugger** when finished. It detaches the debugger and lets
   a paused request resume.

##### Limits

- Start the request in its Eclipse editor. This attaches the debugger to that
  execution and runs it even when a cached response would otherwise be available.
  Inspect one paused request at a time.
- A pause resumes automatically after 120 seconds by default. Set
  `javascript.debugger.pause_timeout` to a value from `1` to `3600` seconds to
  change it.
- Verify the breakpoint is enabled and on an executable line if the script has
  changed. Breakpoints in a project `.js` file use its path within the project.
- The view debugs requests run by the engine embedded in Studio. It does not
  connect to a separate Convertigo Server. Keep `javascript.debugger` at its
  default, `false`, on your servers: Studio does not need it.

## Building a project bundle with Gradle

Since Convertigo **8.4.8**, the Convertigo Gradle plugin provides the
`projectBundle` task. It produces the same ZIP of project CAR files and
`bundle.json` manifest as the
[Administration Console bundle export](../../operating-guide/using-convertigo-administration-console/#exporting-several-projects-as-a-bundle).
Use version **8.4.8 or later** of the plugin with the matching Convertigo engine.

In a project already configured to use the Convertigo Gradle plugin, add:

```groovy
projectBundle {
    projects = ['MyApplication']
    includeDependencies = true
    excludeProjects = ['SharedLibrary']
    destinationFile = file('build/application-bundle.zip')
    includeTestCases = false
    includeStubs = true
}
```

Then run:

```shell
./gradlew projectBundle
```

An empty `projects` list uses the current project. The task saves that project
before exporting, and every selected or referenced project to include must be
available to the engine used by the build. With `includeDependencies = true`,
selection follows declared references recursively. `includeProjects` can add
other project roots, for example projects whose names are used only in scripts.
`excludeProjects` omits selected dependencies; a root project cannot also be
excluded. Every omitted dependency must already be available on the destination
server. These choices do not edit the project references.

Choose a destination under `build` or outside project sources. The existing
`car` and `exportDependencies` tasks retain their behavior. Since 8.4.9, the
`deploy` task gets the answer of the server once the archive is sent, then
follows the deployment until its end; with an older server, it waits for the end
of the deployment as before. See
[Deploying from the Studio and the CLI](../../operating-guide/using-convertigo-administration-console/#deploying-from-the-studio-and-the-cli).
For all bundle options and the import limits, see the
[Gradle plugin bundle reference](https://github.com/convertigo/convertigo/blob/hotfix/gradle-plugin/README.md).

To get separate CAR files instead of one bundle, run the `car` and `exportDependencies`
tasks:

```shell
./gradlew car exportDependencies
```

`car` exports the current project, and `exportDependencies` exports each other project
loaded by the build, the template of the application included. The files are written in the
`build` folder: deploy the dependencies first, then the project.

A `car { }` block of `build.gradle` changes the options of the `car` task only. Give the
options as Gradle parameters to apply them to both tasks:

```shell
./gradlew car exportDependencies -Pconvertigo.car.includeTestCases=false
```
