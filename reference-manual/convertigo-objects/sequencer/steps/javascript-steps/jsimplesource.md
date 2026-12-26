---
layout: page
title: jSimpleSource
sidebar: c8o_sidebar
permalink: reference-manual/convertigo-objects/sequencer/steps/javascript-steps/jsimplesource/
metadesc: Defines a step extracting a string from a source into a variable in Javascript scope.    The  jSimpleSource  step gets a single node from the source d
ObjGroup: Sequencer
ObjCatName: javascript-steps
ObjName: jSimpleSource
ObjClass: com.twinsoft.convertigo.beans.steps.SimpleSourceStep
ObjIcon: /images/beans/steps/images/jsimplesource_32x32.png
topnav: topnavobj
---
##### Defines a step extracting a string from a source into a variable in Javascript scope.

The *jSimpleSource* step gets a single node from the source defined in the **Source** property and sets a JavaScript variable in the current executed sequence JavaScript scope. This variable contains a `String`.

The variable is named after the **Variable name** property value. It exists while the sequence is running.

If no node matches, the variable is `null`.


Property | Type | Category | Description
--- | --- | --- | ---
Comment | String | standard | Describes the object comment to include in the documentation report.<br/>This property generally contains an explanation about the object.
Is active | boolean | standard | Defines whether the step is active.
Variable name | String | standard | Defines the name of the JavaScript variable.<br/>If this variable exists in scope, its value is overridden. If the variable doesn't exist in scope, it is created.
Output | boolean | expert | Controls whether this step adds its result to the sequence response.<br/>Set to `true` to include the step's result or `false` to keep it out of the response. The default depends on the type of step.<br/><br/>An XML result can still be used as a source by later steps when **Output** is `false`.
Source | XMLVector | expert | Defines the source to extract.<br/>This property allows defining a list of nodes from a previous step that are set in a JavaScript variable, as described in the main description of this step.<br/><br/>A **source** is defined as a reference on a step previously existing in the parent sequence, associated with an XPath applied on the step's result DOM. At runtime, the XPath is applied on the step's current execution result XML and extracts a list of XML nodes resulting from this execution.<br/><br/>If the XPath doesn't match or if the source is left blank, depending on the step, the variable is created:<br/><br/>- as an empty `NodeList` with no data (for *jSource* step),<br/>- `null` (for *jSimpleSource* step).
