---
layout: page
title: Field
sidebar: c8o_sidebar
permalink: reference-manual/convertigo-objects/sequencer/steps/json-steps/field/
metadesc: Creates a JSON string, number, boolean or null.    Set the  Key ,  Value  and  Type . The key names a property when this step is inside a JSON object.
ObjGroup: Sequencer
ObjCatName: json-steps
ObjName: Field
ObjClass: com.twinsoft.convertigo.beans.steps.JsonFieldStep
ObjIcon: /images/beans/steps/images/jsonfield_32x32.png
topnav: topnavobj
---
##### Creates a JSON string, number, boolean or null.

Set the **Key**, **Value** and **Type**. The key names a property when this step is inside a JSON object. Inside a JSON array, the field supplies an item.

The XML result stores the value as text and records its JSON type. Set **Output** to `true` to include it in the response.


Property | Type | Category | Description
--- | --- | --- | ---
Comment | String | standard | Describes the object comment to include in the documentation report.<br/>This property generally contains an explanation about the object.
Is active | boolean | standard | Defines whether the step is active.
Key | SmartType | standard | Defines the key name used for its Object parent owner.<br/>This property is a "smart type" property, that allows to specify the key.<br/><br/>A "smart type" property can be of one of the following types:<br/><br/>- a **text**: the value is therefore a hard-coded text value,<br/>- a **JavaScript expression**: the value is therefore a JavaScript expression that is evaluated at sequence execution,<br/>- a **source**: the value is a source and can be picked using the source picker. A **source** is defined as a reference on a step previously existing in the parent sequence, associated with an XPath applied on the step's result DOM. At runtime, the XPath is applied on the step's current execution result XML and extracts a list of XML nodes resulting from this execution.<br/><br/>**Note:**<br/><br/>- If you use the **source** type for this property, the XPath application on target XML should give a text result. Otherwise, the first node's text content is taken.
Type | JsonFieldType | standard | Defines the `type` for the value JSON transformation.<br/>This property defines `string` as default type.<br/><br/>This value can be updated. Possible type values are the following:<br/><br/>- `string`,<br/>- `number`,<br/>- `boolean`,<br/>- `null`.
Value | SmartType | standard | Sets the value to convert to the selected JSON type.<br/>Use literal text, a JavaScript expression evaluated at run time, or a source from an earlier step. If an XPath source returns several nodes, the step takes the text of the first one.
Output | boolean | expert | Controls whether this step adds its result to the sequence response.<br/>Set to `true` to include the step's result or `false` to keep it out of the response. The default depends on the type of step.<br/><br/>An XML result can still be used as a source by later steps when **Output** is `false`.
