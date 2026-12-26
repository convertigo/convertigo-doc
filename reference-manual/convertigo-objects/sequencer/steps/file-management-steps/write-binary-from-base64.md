---
layout: page
title: Write binary from Base64
sidebar: c8o_sidebar
permalink: reference-manual/convertigo-objects/sequencer/steps/file-management-steps/write-binary-from-base64/
metadesc: Decodes Base64 data from a source node and writes the bytes to a file.     Source  selects the Base64 text, for example a column in the response of an
ObjGroup: Sequencer
ObjCatName: file-management-steps
ObjName: Write binary from Base64
ObjClass: com.twinsoft.convertigo.beans.steps.WriteBase64Step
ObjIcon: /images/beans/steps/images/b64W_32x32.png
topnav: topnavobj
---
##### Decodes Base64 data from a source node and writes the bytes to a file.

**Source** selects the Base64 text, for example a column in the response of an *SQL transaction*. If the source selects several nodes, the step writes the first nonempty decoded value. An existing file at the output path is replaced. In **Output file**, choose a file extension that matches the original data format.


Property | Type | Category | Description
--- | --- | --- | ---
Append timestamp | boolean | standard | Adds a timestamp before the file extension (off by default).<br/>If the file has no extension, the suffix is added to the end of the name. The timestamp uses the server clock and the format `yyyyMMddHHmmssSSS`.
Comment | String | standard | Describes the object comment to include in the documentation report.<br/>This property generally contains an explanation about the object.
Is active | boolean | standard | Defines whether the step is active.
Output file | JS expression | standard | Defines the output file path including the file name.<br/>This property is a JavaScript expression that is evaluated during the sequence execution and gives the path and name of the file to write.<br/><br/>This path is either absolute or relative to Convertigo environment. Relative paths starting with:<br/><br/>- `./` are relative to Convertigo workspace,<br/>- `.//` are relative to current project folder.
Output | boolean | expert | Controls whether this step adds its result to the sequence response.<br/>Set to `true` to include the step's result or `false` to keep it out of the response. The default depends on the type of step.<br/><br/>An XML result can still be used as a source by later steps when **Output** is `false`.
Source | XMLVector | expert | Defines the source data to write.<br/>This property allows defining a list of nodes from a previous step used as data root to be written in the file.<br/><br/>A **source** is defined as a reference on a step previously existing in the parent sequence, associated with an XPath applied on the step's result DOM. At runtime, the XPath is applied on the step's current execution result XML and extracts a list of XML nodes resulting from this execution.<br/><br/>If the XPath doesn't match or if the source is left blank, the XML output document of the sequence (i.e., sequence resulting XML) is used as source. In this case, the step behavior can be seen as a sequence output dump.<br/><br/>If REST or SOAP interfaces are used to call parent sequence, the XML output document is normally returned to the sequence caller.
Write Output False | boolean | expert | Defines if the XML should contains Output False elements.<br/>If set to `true` (default), all XML generated from the source is written to the file else only Step flagged as `Output True` will be.
