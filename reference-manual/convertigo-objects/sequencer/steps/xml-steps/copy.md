---
layout: page
title: Copy
sidebar: c8o_sidebar
permalink: reference-manual/convertigo-objects/sequencer/steps/xml-steps/copy/
metadesc: Imports a copy of XML elements sourced from a previous step.    The  Copy  step duplicates and imports a list of nodes from a previously executed step
ObjGroup: Sequencer
ObjCatName: xml-steps
ObjName: Copy
ObjClass: com.twinsoft.convertigo.beans.steps.XMLCopyStep
ObjIcon: /images/beans/steps/images/copystep_32x32.png
topnav: topnavobj
---
##### Imports a copy of XML elements sourced from a previous step.

The *Copy* step duplicates and imports a list of nodes from a previously executed step to the sequence XML output. The XML elements resulting from this step can be used as a source by another step.

The list of nodes to duplicate is set thanks to a source defined in **Source** property.


Property | Type | Category | Description
--- | --- | --- | ---
Comment | String | standard | Describes the object comment to include in the documentation report.<br/>This property generally contains an explanation about the object.
Is active | boolean | standard | Defines whether the step is active.
Output | boolean | expert | Controls whether this step adds its result to the sequence response.<br/>Set to `true` to include the step's result or `false` to keep it out of the response. The default depends on the type of step.<br/><br/>An XML result can still be used as a source by later steps when **Output** is `false`.
Source | XMLVector | expert | Defines the source to copy.<br/>This property allows defining a list of nodes from a previous step that are copied by this step.<br/><br/>A **source** is defined as a reference on a step previously existing in the parent sequence, associated with an XPath applied on the step's result DOM. At runtime, the XPath is applied on the step's current execution result XML and extracts a list of XML nodes resulting from this execution.<br/><br/>If the XPath doesn't match or if the source is left blank, the step has no data to work on: nothing is copied in the sequence output.
