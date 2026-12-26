---
layout: page
title: Write XML
sidebar: c8o_sidebar
permalink: reference-manual/convertigo-objects/sequencer/steps/file-management-steps/write-xml/
metadesc: Writes XML content in an XML file.    The  Write XML  step allows outputting XML content in an XML file on the disk. It can either create a new XML fi
ObjGroup: Sequencer
ObjCatName: file-management-steps
ObjName: Write XML
ObjClass: com.twinsoft.convertigo.beans.steps.WriteXMLStep
ObjIcon: /images/beans/steps/images/xmlW_32x32.png
topnav: topnavobj
---
##### Writes XML content in an XML file.

The *Write XML* step allows outputting XML content in an XML file on the disk. It can either create a new XML file or update an existing XML file.


Property | Type | Category | Description
--- | --- | --- | ---
Append timestamp | boolean | standard | Adds a timestamp before the file extension (off by default).<br/>If the file has no extension, the suffix is added to the end of the name. The timestamp uses the server clock and the format `yyyyMMddHHmmssSSS`.
Comment | String | standard | Describes the object comment to include in the documentation report.<br/>This property generally contains an explanation about the object.
Default root tag name | String | standard | Sets the root element when creating or replacing the output XML file.<br/>The step writes the selected source elements under this root. An empty value gives `document`. When appending to an existing XML file, the step keeps its existing root.
Encoding | String | standard | Sets the character encoding for text output.<br/>The default is `UTF-8`. Enter an encoding explicitly for portable text output. The binary Base64 writer decodes bytes directly and does not use this setting.
Is active | boolean | standard | Defines whether the step is active.
Output file | JS expression | standard | Defines the output file path including the file name.<br/>This property is a JavaScript expression that is evaluated during the sequence execution and gives the path and name of the file to write.<br/><br/>This path is either absolute or relative to Convertigo environment. Relative paths starting with:<br/><br/>- `./` are relative to Convertigo workspace,<br/>- `.//` are relative to current project folder.
Append Result | boolean | expert | Controls whether to add data to an existing output file.<br/>With `false` (default), the writer replaces the file. With `true`, the CSV writer adds rows, the XML writer adds children under the existing root, and the JSON writer can append items to an existing JSON array.<br/><br/>The Base64 writer always writes a complete binary file.
Output | boolean | expert | Controls whether this step adds its result to the sequence response.<br/>Set to `true` to include the step's result or `false` to keep it out of the response. The default depends on the type of step.<br/><br/>An XML result can still be used as a source by later steps when **Output** is `false`.
Source | XMLVector | expert | Defines the source data to write.<br/>This property allows defining a list of nodes from a previous step used as data root to be written in the file.<br/><br/>A **source** is defined as a reference on a step previously existing in the parent sequence, associated with an XPath applied on the step's result DOM. At runtime, the XPath is applied on the step's current execution result XML and extracts a list of XML nodes resulting from this execution.<br/><br/>If the XPath doesn't match or if the source is left blank, the XML output document of the sequence (i.e., sequence resulting XML) is used as source. In this case, the step behavior can be seen as a sequence output dump.<br/><br/>If REST or SOAP interfaces are used to call parent sequence, the XML output document is normally returned to the sequence caller.
Write Output False | boolean | expert | Defines if the XML should contains Output False elements.<br/>If set to `true` (default), all XML generated from the source is written to the file else only Step flagged as `Output True` will be.
