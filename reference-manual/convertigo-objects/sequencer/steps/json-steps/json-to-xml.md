---
layout: page
title: JSON to XML
sidebar: c8o_sidebar
permalink: reference-manual/convertigo-objects/sequencer/steps/json-steps/json-to-xml/
metadesc: Converts a JSON value to typed XML.    This step creates an XML element from a JavaScript value or JSON text. A later step can read it or  Output  can
ObjGroup: Sequencer
ObjCatName: json-steps
ObjName: JSON to XML
ObjClass: com.twinsoft.convertigo.beans.steps.JsonToXmlStep
ObjIcon: /images/beans/steps/images/jsontoxml_32x32.png
topnav: topnavobj
---
##### Converts a JSON value to typed XML.

This step creates an XML element from a JavaScript value or JSON text. A later step can read it or **Output** can include it in the response.

When the parent sequence enables **JSON native output**, eligible objects and arrays can be sent as JSON without building their XML. Use a JSON path to read those values from later steps.


Property | Type | Category | Description
--- | --- | --- | ---
Comment | String | standard | Describes the object comment to include in the documentation report.<br/>This property generally contains an explanation about the object.
Is active | boolean | standard | Defines whether the step is active.
JSON Object | SmartType | standard | Sets the JSON value to convert.<br/>- **Text**: Enter JSON text, such as `{"count":2}`.<br/>- **JavaScript**: Return a JavaScript value, such as an object or array. To convert a string containing JSON, parse it first in the expression.<br/>- **Source**: Select a node containing JSON text from an earlier step. When the XPath matches several nodes, the step takes the first node's text.
Key | SmartType | standard | Defines the key name used for its Object parent owner.<br/>This property is a "smart type" property, that allows to specify the key.<br/><br/>A "smart type" property can be of one of the following types:<br/><br/>- a **text**: the value is therefore a hard-coded text value,<br/>- a **JavaScript expression**: the value is therefore a JavaScript expression that is evaluated at sequence execution,<br/>- a **source**: the value is a source and can be picked using the source picker. A **source** is defined as a reference on a step previously existing in the parent sequence, associated with an XPath applied on the step's result DOM. At runtime, the XPath is applied on the step's current execution result XML and extracts a list of XML nodes resulting from this execution.<br/><br/>**Note:**<br/><br/>- If you use the **source** type for this property, the XPath application on target XML should give a text result. Otherwise, the first node's text content is taken.
Array children TagName | String | expert | Sets the XML tag for array items when building XML (default: `item`).
JSON Sample | String | expert | Sets the example JSON object or array used to build the XML schema. When empty, the schema builder can use a literal value from **JSON Object**. This property does not supply run-time data.
Output | boolean | expert | Controls whether this step adds its result to the sequence response.<br/>Set to `true` to include the step's result or `false` to keep it out of the response. The default depends on the type of step.<br/><br/>An XML result can still be used as a source by later steps when **Output** is `false`.
