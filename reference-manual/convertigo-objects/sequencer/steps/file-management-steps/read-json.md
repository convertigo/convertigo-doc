---
layout: page
title: Read JSON
sidebar: c8o_sidebar
permalink: reference-manual/convertigo-objects/sequencer/steps/file-management-steps/read-json/
metadesc: Reads a UTF-8 JSON file into the step's XML.    The step removes a leading byte-order mark and converts the JSON value to typed XML. Later steps can u
ObjGroup: Sequencer
ObjCatName: file-management-steps
ObjName: Read JSON
ObjClass: com.twinsoft.convertigo.beans.steps.ReadJSONStep
ObjIcon: /images/beans/steps/images/jsonR_32x32.png
topnav: topnavobj
---
##### Reads a UTF-8 JSON file into the step's XML.

The step removes a leading byte-order mark and converts the JSON value to typed XML. Later steps can use the resulting data as a source.

If the file does not exist, the step produces `readjson_error` with a `message` child.


Property | Type | Category | Description
--- | --- | --- | ---
Comment | String | standard | Describes the object comment to include in the documentation report.<br/>This property generally contains an explanation about the object.
Is active | boolean | standard | Defines whether the step is active.
Key | SmartType | standard | Defines the key name used for its Object parent owner.<br/>This property is a "smart type" property, that allows to specify the key.<br/><br/>A "smart type" property can be of one of the following types:<br/><br/>- a **text**: the value is therefore a hard-coded text value,<br/>- a **JavaScript expression**: the value is therefore a JavaScript expression that is evaluated at sequence execution,<br/>- a **source**: the value is a source and can be picked using the source picker. A **source** is defined as a reference on a step previously existing in the parent sequence, associated with an XPath applied on the step's result DOM. At runtime, the XPath is applied on the step's current execution result XML and extracts a list of XML nodes resulting from this execution.<br/><br/>**Note:**<br/><br/>- If you use the **source** type for this property, the XPath application on target XML should give a text result. Otherwise, the first node's text content is taken.
Source | JS expression | standard | Defines the path of the file to read.<br/>This property is a JavaScript expression that is evaluated during the sequence execution and gives the path of the file to read.<br/><br/>This path is either absolute or relative to Convertigo environment. Relative paths starting with:<br/><br/>- `./` are relative to Convertigo workspace,<br/>- `.//` are relative to current project folder.
Array children TagName | String | expert | Sets the XML tag for array items (default: `item`).
JSON Sample | String | expert | Defines a sample of the expected JSON, used to extract the schema of the response.
Output | boolean | expert | Controls whether this step adds its result to the sequence response.<br/>Set to `true` to include the step's result or `false` to keep it out of the response. The default depends on the type of step.<br/><br/>An XML result can still be used as a source by later steps when **Output** is `false`.
Replace 'step' element | boolean | expert | Defines if the root 'step' element should be replaced by its content.<br/>If 'true', the current Step will append the content of the file to the current Sequence, if 'false' the content is added to a 'step' element appended to the current Sequence.
