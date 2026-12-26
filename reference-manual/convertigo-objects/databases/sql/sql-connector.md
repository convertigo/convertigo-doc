---
layout: page
title: SQL connector
sidebar: c8o_sidebar
permalink: reference-manual/convertigo-objects/databases/sql/sql-connector/
metadesc: Establishes connections with an SQL database.    The  SQL connector  enables Convertigo to connect to any database and execute requests.  The access t
ObjGroup: Databases
ObjCatName: 
ObjName: SQL connector
ObjClass: com.twinsoft.convertigo.beans.connectors.SqlConnector
ObjIcon: /images/beans/connectors/images/sqlconnector_color_32x32.png
topnav: topnavobj
---
##### Establishes connections with an SQL database.

The *SQL connector* enables Convertigo to connect to any database and execute requests.

The access to the target database is configured using the **Driver** property and the **Database URL** property. Credentials may be defined in the **User name** and the **User password** properties, if required.

With pooling enabled, connections are opened on demand and can be reused. **Max. connections** sets the maximum size of each pool.

The pooled connections are by default kept opened after the transaction execution. This behavior can be inverted using the **Keep connection alive** property.

The pooled connections can also be automatically tested before execution using the **Test connection** property.

Idle connections can be detected and automatically reset using the **Idle connection search delay** property.

The connection pool can be disabled using the **Enable connection pool** property.

Choose `JNDI` in **Driver** to use a data source configured in the servlet container. Its own configuration determines the JDBC driver and pooling.

In Studio, declare the JNDI resource in `studio/context.xml` under the engine workspace. For a server deployment, declare it in the Tomcat context for Convertigo.


Property | Type | Category | Description
--- | --- | --- | ---
Comment | String | standard | Describes the object comment to include in the documentation report.<br/>This property generally contains an explanation about the object.
Database URL | String | standard | Defines the database URL.<br/>This property defines the URL needed to connect to the database using the driver class. The database URL syntax depends on the driver class selected in **Driver** property:<br/><br/>- `com.ibm.as400.access.AS400JDBCDriver` needs a URL of the form: `jdbc:as400://<server_name>:<port(optional)>/<default_schema>;<properties(optional)>`.<br/>- `com.mysql.cj.jdbc.Driver` (or `com.mysql.jdbc.Driver`) needs a URL of the form: `jdbc:mysql://<server_name>:<port(optional)>/<database_name>`.<br/>- `net.sourceforge.jtds.jdbc.Driver` needs a URL of the form: `jdbc:jtds:sqlserver://<server_name>:<port(optional)>/<database_name>`.<br/>- `org.hsqldb.jdbcDriver` needs a URL of the form: `jdbc:hsqldb:file:/<file_path>/<database_name>`.<br/>- `com.ibm.db2.jcc.DB2Driver` needs a URL of the form: `jdbc:db2://<server_name>:<port(optional)>/<database_name>`.<br/>- `oracle.jdbc.driver.OracleDriver` can use a Thin URL such as `jdbc:oracle:thin:@//<host>:<port>/<service>`. Configure the credentials in the connector.<br/>- `org.mariadb.jdbc.Driver`: `jdbc:mariadb://<server>:<port>/<database>`. Convertigo also accepts the legacy `jdbc:mysql:` prefix with this driver.<br/>- `org.postgresql.Driver`: `jdbc:postgresql://<server>:<port>/<database>`.<br/>- `JNDI` uses a resource name such as `jdbc/myDataSource`. Convertigo looks up relative names under `java:comp/env/`.
Driver | String | standard | Defines the `JDBC` driver class to use.<br/>The following drivers can be selected:<br/><br/>- `com.ibm.as400.access.AS400JDBCDriver`: IBM AS400 database.<br/>- `com.mysql.cj.jdbc.Driver` or the legacy `com.mysql.jdbc.Driver`: MySQL database.<br/>- `net.sourceforge.jtds.jdbc.Driver`: Microsoft SQL Server database.<br/>- `org.hsqldb.jdbcDriver`: HSQLDB database (one is included in the Studio for demos and samples).<br/>- `com.ibm.db2.jcc.DB2Driver`: IBM DB2 Server database.<br/>- `oracle.jdbc.driver.OracleDriver`: ORACLE database.<br/>- `org.mariadb.jdbc.Driver`: MariaDB database.<br/>- `org.postgresql.Driver`: PostgreSQL database.<br/>- `JNDI`: Data source managed by the servlet container. Set **Database URL** to the name of the data source.<br/><br/>**Note:** You can refer to appendix *SQL drivers and related jar files* in the Operating Guide for more information about driver classes and related jar files.
Max. connections | int | standard | Sets the maximum number of pooled connections, with a minimum of eight because a live context can keep its connection.<br/>This maximum is that of each pool: when the calls override the connection string, each database and user has its own pool, and at most as many unused pools are kept, with their connections. With the default value, a connector can thus keep 100 connections that nobody uses. If all these databases are on the same server, make sure that it accepts them, or lower this property and the number of databases used by the connector: a server that is full refuses the next connections.
User name | String | standard | Defines the user name needed for connecting to the database.<br/>This user must exist in the target database and have sufficient authorizations to performs requests executed by transactions.
User password | String | standard | Defines the user password needed for connecting to the database.<br/>This password must correspond to user name defined in the **User name** property.
Billing Java class | String | expert | Sets the Java class used for billing.<br/>Enter the fully qualified name of an `AbstractBiller` implementation with a public no-argument constructor, available to the engine.
Carioca authentication | boolean | expert | Defines whether the connector requires a Carioca authentication.<br/>Set to `true` if you require that only Carioca-authenticated users be able to use this connector.
Connection testing query | String | expert | Defines the SQL query to execute to test the connection to the database (optional).<br/>The *SQL connector* connection pool needs to check the validity of opened connections. This optional property defines the SQL query to execute on a new opened connection to check the connection's validity.<br/><br/>Convertigo uses this query when validating a pooled connection. If it is blank, the default query depends on **Driver**:<br/><br/>- `com.ibm.as400.access.AS400JDBCDriver`: `SELECT * FROM SYSIBM.SQLSCHEMAS FETCH FIRST 1 ROWS ONLY`.<br/>- `com.mysql.cj.jdbc.Driver`, `com.mysql.jdbc.Driver` and `org.mariadb.jdbc.Driver`: `SELECT * FROM INFORMATION_SCHEMA.TABLES LIMIT 1`.<br/>- `net.sourceforge.jtds.jdbc.Driver`: `SELECT TOP 1 * FROM INFORMATION_SCHEMA.TABLES`.<br/>- `org.hsqldb.jdbcDriver`: `SELECT TOP 1 * FROM INFORMATION_SCHEMA.SYSTEM_TABLES`.<br/>- `com.ibm.db2.jcc.DB2Driver`: `SELECT * FROM SYSCAT.TABLES FETCH FIRST 1 ROWS`.<br/>- `oracle.jdbc.driver.OracleDriver`: `SELECT 1 FROM DUAL`.<br/>- Other drivers: `SELECT 1 AS dbcp_connection_test`. For `JNDI`, set the validation query on the data source.
Enable connection pool | boolean | expert | Defines whether the connection pool is used or not to access target database.<br/>Enables connection reuse for JDBC connections managed by Convertigo. JNDI data sources manage their own pooling.<br/><br/>If set to `true`, the connection pool is enabled and connections are retrieved from the pool. If set to `false`, the connection pool is disabled and connections are created on-demand. Default value is `true`.<br/><br/>The pool is closed when the project is reloaded, deployed again or deleted: the next transaction opens a new pool with the current connection settings. Transactions running at that time end normally.<br/><br/>Each database and user has its own pool: a call that overrides the connection string never uses a connection of another one. In a sequence, the next calls of the same context go on with this string, until one gives another string. The other contexts use the connection string of the connector, and so do successive direct calls with the Redis session store. The connector keeps at most as many unused pools as a pool has connections (see **Max. connections**), the last used ones, and closes the others.
End transaction | String | expert | Selects a cleanup transaction to run when the server removes a context.<br/>When a context ends in server mode, Convertigo runs this transaction for each connector the context opened and that has an end transaction configured. Use it for cleanup such as closing a remote application session.
Idle connection search delay | long | expert | Defines the number of seconds to wait between searches for idle connections in the connection pool (in seconds).<br/>The *SQL connector* connection pool can automatically search for idle connections and remove them from the pool so they are re-started. This property allows the programmer to set a time delay between two searches.<br/><br/>Default value is `60` seconds. To disable the idle connection search, set this value to `0`.
Keep connection alive | boolean | expert | Controls whether Convertigo keeps the pool after releasing a connection.<br/>With `true` (default), eligible connections can be reused from the pool. With `false`, closing the connector connection also requests removal of its pool when pooled connections are no longer in use.
Test connection | boolean | expert | Defines whether the connection pool should test or not the connection before providing it.<br/>The *SQL connector* connection pool can test the connection before providing it to the requesting transaction for execution. This property allows the programmer to enable or disable this automatic check.<br/><br/>Default value is `false`, i.e. the automatic test of each connection is disabled.
