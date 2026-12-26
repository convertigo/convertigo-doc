---
layout: page
title: Object
sidebar: c8o_sidebar
permalink: reference-manual/convertigo-objects/sequencer/steps/json-steps/object/
metadesc: Builds a JSON object from child steps.    Add child steps to produce the properties of the object. The  Key  sets its name when placed inside a JSON o
ObjGroup: Sequencer
ObjCatName: json-steps
ObjName: Object
ObjClass: com.twinsoft.convertigo.beans.steps.JsonObjectStep
ObjIcon: /images/beans/steps/images/jsonobject_32x32.png
topnav: topnavobj
---
##### Builds a JSON object from child steps.

Add child steps to produce the properties of the object. The **Key** sets its name when placed inside a JSON object. Set **Output** to `true` to include the result.

In XML, the step creates an element with `type="object"` and records the JSON key as `originalKeyName`. Later steps can use the element as a source.


Property | Type | Category | Description
--- | --- | --- | ---
Comment | String | standard | Describes the object comment to include in the documentation report.<br/>This property generally contains an explanation about the object.
Is active | boolean | standard | Defines whether the step is active.
Key | SmartType | standard | Defines the key name used for its Object parent owner.<br/>This property is a "smart type" property, that allows to specify the key.<br/><br/>A "smart type" property can be of one of the following types:<br/><br/>- a **text**: the value is therefore a hard-coded text value,<br/>- a **JavaScript expression**: the value is therefore a JavaScript expression that is evaluated at sequence execution,<br/>- a **source**: the value is a source and can be picked using the source picker. A **source** is defined as a reference on a step previously existing in the parent sequence, associated with an XPath applied on the step's result DOM. At runtime, the XPath is applied on the step's current execution result XML and extracts a list of XML nodes resulting from this execution.<br/><br/>**Note:**<br/><br/>- If you use the **source** type for this property, the XPath application on target XML should give a text result. Otherwise, the first node's text content is taken.
Output | boolean | expert | Controls whether this step adds its result to the sequence response.<br/>Set to `true` to include the step's result or `false` to keep it out of the response. The default depends on the type of step.<br/><br/>An XML result can still be used as a source by later steps when **Output** is `false`.
