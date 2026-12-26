---
layout: page
title: IfExist
sidebar: c8o_sidebar
permalink: reference-manual/convertigo-objects/sequencer/steps/flow-control-steps/ifexist/
metadesc: Defines an  IF  conditional step looking for node(s) on a source.    The  IfExist  step is one of Convertigo Sequencer conditional steps. This step co
ObjGroup: Sequencer
ObjCatName: flow-control-steps
ObjName: IfExist
ObjClass: com.twinsoft.convertigo.beans.steps.IfExistStep
ObjIcon: /images/beans/steps/images/if_32x32.png
topnav: topnavobj
---
##### Defines an `IF` conditional step looking for node(s) on a source.

The *IfExist* step is one of Convertigo Sequencer conditional steps. This step contains other steps executed only if the source defined through the **Source** property exists.

**Note:** In Convertigo Studio, when an *IfExist* step is created in a sequence, it can be easily replaced by an *IfExistThenElse*, using the right-click menu on the step and choosing the option **Change to** > **IfExistThenElse**. The **Source** property remains the same and the steps present in the *IfExist* are moved to the *Then* sub-step.


Property | Type | Category | Description
--- | --- | --- | ---
Comment | String | standard | Describes the object comment to include in the documentation report.<br/>This property generally contains an explanation about the object.
Is active | boolean | standard | Defines whether the step is active.
Output | boolean | expert | Controls whether this step adds its result to the sequence response.<br/>Set to `true` to include the step's result or `false` to keep it out of the response. The default depends on the type of step.<br/><br/>An XML result can still be used as a source by later steps when **Output** is `false`.
Source | XMLVector | expert | Defines the source to work on.<br/>This property allows defining a list of nodes from a previous step on which current step performs tests.<br/><br/>A **source** is defined as a reference on a step previously existing in the parent sequence, associated with an XPath applied on the step's result DOM. At runtime, the XPath is applied on the step's current execution result XML and extracts a list of XML nodes resulting from this execution.<br/><br/>If the XPath doesn't match or if the source is left blank, the step has no data to work on: the test fails.
