---
layout: page
title: Sequence JS
sidebar: c8o_sidebar
permalink: reference-manual/convertigo-objects/sequencer/steps/javascript-steps/sequence-js/
metadesc: Defines a scripting step.    This helpful step allows to handle JavaScript code that will be executed in the sequence scope. This JavaScript code is a
ObjGroup: Sequencer
ObjCatName: javascript-steps
ObjName: Sequence JS
ObjClass: com.twinsoft.convertigo.beans.steps.SimpleStep
ObjIcon: /images/beans/steps/images/jsimple_32x32.png
topnav: topnavobj
---
##### Defines a scripting step.

This helpful step allows to handle JavaScript code that will be executed in the sequence scope. This JavaScript code is able to:

- initialize variables,
- perform complex calculations,
- access the context object to get useful properties such as `contextID`, `httpSession`, `isCacheEnabled`,  `lockPooledContext`, etc.,
- use some context methods to manipulate the result XML DOM, encode and decode data, abort sequence, etc.


Property | Type | Category | Description
--- | --- | --- | ---
Comment | String | standard | Describes the object comment to include in the documentation report.<br/>This property generally contains an explanation about the object.
Expression | JS expression | standard | Defines the expression evaluated to give the step value.<br/>This property is a JavaScript expression that is evaluated during the sequence execution and gives the step's result.
Is active | boolean | standard | Defines whether the step is active.
Output | boolean | expert | Controls whether this step adds its result to the sequence response.<br/>Set to `true` to include the step's result or `false` to keep it out of the response. The default depends on the type of step.<br/><br/>An XML result can still be used as a source by later steps when **Output** is `false`.
