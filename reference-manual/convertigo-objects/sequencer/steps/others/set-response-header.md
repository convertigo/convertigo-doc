---
layout: page
title: Set response header
sidebar: c8o_sidebar
permalink: reference-manual/convertigo-objects/sequencer/steps/others/set-response-header/
metadesc: Sets an HTTP response header for the current request.    Set  Header name  and  Header value . Using the same name again replaces its pending value. I
ObjGroup: Sequencer
ObjCatName: others
ObjName: Set response header
ObjClass: com.twinsoft.convertigo.beans.steps.SetResponseHeaderStep
ObjIcon: /images/beans/steps/images/setResponseHeader_32x32.png
topnav: topnavobj
---
##### Sets an HTTP response header for the current request.

Set **Header name** and **Header value**. Using the same name again replaces its pending value. If **Header name** is empty, the step does not set a header. The `header` XML result, with the name and the value, is available to later steps even when **Output** is `false` (default).


Property | Type | Category | Description
--- | --- | --- | ---
Comment | String | standard | Describes the object comment to include in the documentation report.<br/>This property generally contains an explanation about the object.
Header name | SmartType | standard | Defines the header's name.<br/>This property is a "smart type" property, that allows to define the name of the header to set on the response.<br/><br/>A "smart type" property can be of one of the following types:<br/><br/>- a **text**: the value is therefore a default text value,<br/>- a **JavaScript expression**: the value is therefore a JavaScript expression that is evaluated at sequence execution,<br/>- a **source**: the value is a source and can be picked using the source picker. A **source** is defined as a reference on a step previously existing in the parent sequence, associated with an XPath applied on the step's result DOM. At runtime, the XPath is applied on the step's current execution result XML and extracts a list of XML nodes resulting from this execution.
Header value | SmartType | standard | Defines the header's value.<br/>This property is a "smart type" property, that allows to define the value of the header to set on the response.<br/><br/>A "smart type" property can be of one of the following types:<br/><br/>- a **text**: the value is therefore a default text value,<br/>- a **JavaScript expression**: the value is therefore a JavaScript expression that is evaluated at sequence execution,<br/>- a **source**: the value is a source and can be picked using the source picker. A **source** is defined as a reference on a step previously existing in the parent sequence, associated with an XPath applied on the step's result DOM. At runtime, the XPath is applied on the step's current execution result XML and extracts a list of XML nodes resulting from this execution.
Is active | boolean | standard | Defines whether the step is active.
Output | boolean | expert | Controls whether this step adds its result to the sequence response.<br/>Set to `true` to include the step's result or `false` to keep it out of the response. The default depends on the type of step.<br/><br/>An XML result can still be used as a source by later steps when **Output** is `false`.
