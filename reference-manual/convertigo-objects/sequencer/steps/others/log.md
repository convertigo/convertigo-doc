---
layout: page
title: Log
sidebar: c8o_sidebar
permalink: reference-manual/convertigo-objects/sequencer/steps/others/log/
metadesc: Produces output data in log file.    This step outputs a message in the Convertigo logger defined in the  Logger  property, for the log level defined 
ObjGroup: Sequencer
ObjCatName: others
ObjName: Log
ObjClass: com.twinsoft.convertigo.beans.steps.LogStep
ObjIcon: /images/beans/steps/images/log_32x32.png
topnav: topnavobj
---
##### Produces output data in log file.

This step outputs a message in the Convertigo logger defined in the **Logger** property, for the log level defined in the **Level** property.

The message to output is generated from the JavaScript expression defined in **Expression** property.


Property | Type | Category | Description
--- | --- | --- | ---
Comment | String | standard | Describes the object comment to include in the documentation report.<br/>This property generally contains an explanation about the object.
Expression | JS expression | standard | Defines the expression evaluated to give the text to output.<br/>This property is a JavaScript expression that is evaluated during the sequence execution and gives the text string to output in log file.
Is active | boolean | standard | Defines whether the step is active.
Level | String | standard | Sets the severity of this log message.<br/>The default is `INFO`. Choose `ERROR`, `WARN`, `INFO`, `DEBUG` or `TRACE`. The selected logger must accept that level for the step to evaluate and log the message.
Logger | String | standard | Defines the `logger` on which the log applies.<br/>This property defines `Context` logger as default logger.<br/><br/>This value can be updated. Possible logger values are the following:<br/><br/>- `Engine`: the message will be seen as output by the Convertigo Engine,<br/>- `Context`: the message will be seen as output by the running Context,<br/>- `Context.User`: the message will be seen as output in the running Context, defined by the User,<br/>- `Context.Audit`: the message will be seen as output in the running Context, in a separate Audit logger.
Output | boolean | expert | Controls whether this step adds its result to the sequence response.<br/>Set to `true` to include the step's result or `false` to keep it out of the response. The default depends on the type of step.<br/><br/>An XML result can still be used as a source by later steps when **Output** is `false`.
