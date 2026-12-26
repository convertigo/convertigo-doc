---
layout: page
title: JsonSource
sidebar: c8o_sidebar
permalink: reference-manual/convertigo-objects/sequencer/steps/javascript-steps/jsonsource/
metadesc: Reads a JSON value into a JavaScript variable.    Select an earlier step and a JSON path to read its JSON directly, or select XML nodes with XPath and
ObjGroup: Sequencer
ObjCatName: javascript-steps
ObjName: JsonSource
ObjClass: com.twinsoft.convertigo.beans.steps.JsonSourceStep
ObjIcon: /images/beans/steps/images/jsonsource_32x32.png
topnav: topnavobj
---
##### Reads a JSON value into a JavaScript variable.

Select an earlier step and a JSON path to read its JSON directly, or select XML nodes with XPath and convert them to a JavaScript value. Multiple XPath matches become an array. An empty XPath result becomes `null`.

The variable is named by **Variable name** and is available in the JavaScript scope of the running sequence.


Property | Type | Category | Description
--- | --- | --- | ---
Comment | String | standard | Describes the object comment to include in the documentation report.<br/>This property generally contains an explanation about the object.
Is active | boolean | standard | Defines whether the step is active.
Variable name | String | standard | Defines the name of the JavaScript variable.<br/>If this variable exists in scope, its value is overridden. If the variable doesn't exist in scope, it is created.
Output | boolean | expert | Controls whether this step adds its result to the sequence response.<br/>Set to `true` to include the step's result or `false` to keep it out of the response. The default depends on the type of step.<br/><br/>An XML result can still be used as a source by later steps when **Output** is `false`.
Source | XMLVector | expert | Defines the source to extract.<br/>This property allows defining a list of nodes from a previous step that are set in a JavaScript variable, as described in the main description of this step.<br/><br/>A **source** is defined as a reference on a step previously existing in the parent sequence, associated with an XPath applied on the step's result DOM. At runtime, the XPath is applied on the step's current execution result XML and extracts a list of XML nodes resulting from this execution.<br/><br/>If the XPath doesn't match or if the source is left blank, depending on the step, the variable is created:<br/><br/>- as an empty `NodeList` with no data (for *jSource* step),<br/>- `null` (for *jSimpleSource* step).
