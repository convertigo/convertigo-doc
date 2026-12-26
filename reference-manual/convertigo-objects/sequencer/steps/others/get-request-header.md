---
layout: page
title: Get request header
sidebar: c8o_sidebar
permalink: reference-manual/convertigo-objects/sequencer/steps/others/get-request-header/
metadesc: Reads an HTTP request header into the step's  header  element.    Set the header to read in  Header name . The element has a  name  child and a  value
ObjGroup: Sequencer
ObjCatName: others
ObjName: Get request header
ObjClass: com.twinsoft.convertigo.beans.steps.GetRequestHeaderStep
ObjIcon: /images/beans/steps/images/getRequestHeader_32x32.png
topnav: topnavobj
---
##### Reads an HTTP request header into the step's `header` element.

Set the header to read in **Header name**. The element has a `name` child and a `value` child. The lookup ignores case. If the named header is absent, the `value` child is empty. If it has several values, the `value` child contains a list as text, such as `[a, b]`.

The result is available as a step source even when **Output** is `false` (default).


Property | Type | Category | Description
--- | --- | --- | ---
Comment | String | standard | Describes the object comment to include in the documentation report.<br/>This property generally contains an explanation about the object.
Header name | SmartType | standard | Defines the header's name.<br/>This property is a "smart type" property, that allows to define the name of the header to retrieve from the request.<br/><br/>A "smart type" property can be of one of the following types:<br/><br/>- a **text**: the value is therefore a default text value,<br/>- a **JavaScript expression**: the value is therefore a JavaScript expression that is evaluated at sequence execution,<br/>- a **source**: the value is a source and can be picked using the source picker. A **source** is defined as a reference on a step previously existing in the parent sequence, associated with an XPath applied on the step's result DOM. At runtime, the XPath is applied on the step's current execution result XML and extracts a list of XML nodes resulting from this execution.
Is active | boolean | standard | Defines whether the step is active.
Output | boolean | expert | Controls whether this step adds its result to the sequence response.<br/>Set to `true` to include the step's result or `false` to keep it out of the response. The default depends on the type of step.<br/><br/>An XML result can still be used as a source by later steps when **Output** is `false`.
