---
layout: page
title: Serial
sidebar: c8o_sidebar
permalink: reference-manual/convertigo-objects/sequencer/steps/flow-control-steps/serial/
metadesc: Defines a step executing child steps in series.    All child steps of a  Serial  step are executed one after another, it is similar to the basic behav
ObjGroup: Sequencer
ObjCatName: flow-control-steps
ObjName: Serial
ObjClass: com.twinsoft.convertigo.beans.steps.SerialStep
ObjIcon: /images/beans/steps/images/serial_32x32.png
topnav: topnavobj
---
##### Defines a step executing child steps in series.

All child steps of a *Serial* step are executed one after another, it is similar to the basic behavior of step execution when they are positioned just under the parent *Generic Sequence*.

A *Serial* step is completed (i.e. the sequence will continue flow execution) when all child steps have been completed. This means the step following a *Serial* step starts right after the last child step is completed.


Property | Type | Category | Description
--- | --- | --- | ---
Comment | String | standard | Describes the object comment to include in the documentation report.<br/>This property generally contains an explanation about the object.
Is active | boolean | standard | Defines whether the step is active.
Output | boolean | expert | Controls whether this step adds its result to the sequence response.<br/>Set to `true` to include the step's result or `false` to keep it out of the response. The default depends on the type of step.<br/><br/>An XML result can still be used as a source by later steps when **Output** is `false`.
