---
layout: page
title: Parallel
sidebar: c8o_sidebar
permalink: reference-manual/convertigo-objects/sequencer/steps/flow-control-steps/parallel/
metadesc: Runs child steps in parallel.    Each child step runs in its own thread. Use  Max. threads  to limit how many run at once. When this step is directly 
ObjGroup: Sequencer
ObjCatName: flow-control-steps
ObjName: Parallel
ObjClass: com.twinsoft.convertigo.beans.steps.ParallelStep
ObjIcon: /images/beans/steps/images/parallel_32x32.png
topnav: topnavobj
---
##### Runs child steps in parallel.

Each child step runs in its own thread. Use **Max. threads** to limit how many run at once. When this step is directly under the sequence, the next step starts once all the children have ended.

The resources of a child step are released when it ends, so a step outside the *Parallel* step cannot use it as a source. To use the results:

- put the *Parallel* step inside a *Complex* step,
- add the results to the output of the child steps, which goes into the *Complex* step,
- use the *Complex* step as the source.

A *Call transaction* or *Call sequence* step in a parallel branch runs in a context named automatically, which is removed at the latest when the sequence ends. Set the **Context name** property of the call to name the context and keep it for later calls.


Property | Type | Category | Description
--- | --- | --- | ---
Comment | String | standard | Describes the object comment to include in the documentation report.<br/>This property generally contains an explanation about the object.
Is active | boolean | standard | Defines whether the step is active.
Max. threads | JS expression | standard | Limits simultaneous child execution in a parallel step.<br/>Enter a number or a JavaScript expression. Leave it empty or set it to `-1` for no per-step limit. With `0` or any value less than `-1`, no child starts. With a positive limit, children wait for an available thread.
Output | boolean | expert | Controls whether this step adds its result to the sequence response.<br/>Set to `true` to include the step's result or `false` to keep it out of the response. The default depends on the type of step.<br/><br/>An XML result can still be used as a source by later steps when **Output** is `false`.
