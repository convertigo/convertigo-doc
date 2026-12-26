---
layout: page
title: Set response status
sidebar: c8o_sidebar
permalink: reference-manual/convertigo-objects/sequencer/steps/others/set-response-status/
metadesc: Sets the numeric status of the sequence's HTTP response.    The last status set in the request replaces an earlier one. This does not stop the sequenc
ObjGroup: Sequencer
ObjCatName: others
ObjName: Set response status
ObjClass: com.twinsoft.convertigo.beans.steps.SetResponseStatusStep
ObjIcon: /images/beans/steps/images/setResponseStatus_32x32.png
topnav: topnavobj
---
##### Sets the numeric status of the sequence's HTTP response.

The last status set in the request replaces an earlier one. This does not stop the sequence. The step records the code and optional text in a `status` element for later steps. **Output** is `false` by default.


Property | Type | Category | Description
--- | --- | --- | ---
Comment | String | standard | Describes the object comment to include in the documentation report.<br/>This property generally contains an explanation about the object.
Is active | boolean | standard | Defines whether the step is active.
Status code | SmartType | standard | Sets the numeric HTTP response status code.<br/>Use literal text, a JavaScript expression or a source that gives an integer such as `204`. Leave it empty to keep the current HTTP status.
Status text | SmartType | standard | Sets the descriptive text recorded with the status code.<br/>Use literal text, a JavaScript expression or a source. The text is available in the step's `status/text` XML element and in engine logging. Convertigo sends the numeric HTTP status code without a custom reason phrase.
Output | boolean | expert | Controls whether this step adds its result to the sequence response.<br/>Set to `true` to include the step's result or `false` to keep it out of the response. The default depends on the type of step.<br/><br/>An XML result can still be used as a source by later steps when **Output** is `false`.
