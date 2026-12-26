---
layout: page
title: IfFileExistsThenElse
sidebar: c8o_sidebar
permalink: reference-manual/convertigo-objects/sequencer/steps/flow-control-steps/iffileexiststhenelse/
metadesc: Defines an  IF...THEN...ELSE...  conditional step looking for the existence of a file or a directory.    The  IfFileExistsThenElse  step is one of the
ObjGroup: Sequencer
ObjCatName: flow-control-steps
ObjName: IfFileExistsThenElse
ObjClass: com.twinsoft.convertigo.beans.steps.IfFileExistThenElseStep
ObjIcon: /images/beans/steps/images/ifFileExists_32x32.png
topnav: topnavobj
---
##### Defines an `IF...THEN...ELSE...` conditional step looking for the existence of a file or a directory.

The *IfFileExistsThenElse* step is one of the Convertigo Sequencer conditional steps. This step contains two child steps (*Then* and *Else*) which are executed depending on whether the file or directory defined through the **Source** property exists or not:

- *Then* step and child steps are executed when the source file or directory exists.
- *Else* step and child steps are executed when the source file or directory does not exist.

**Note:** In Convertigo Studio, when an *IfFileExistsThenElse* step is created in a sequence, it can be easily replaced by an *IfFileExists*, using the right-click menu on the step and choosing the option **Change to** > **IfFileExists**. The **Source** property remains the same and the steps present in the sub-steps are:

- steps present in the *Then* step are moved to the *IfFileExists*,
- steps present in the *Else* step are deleted.


Property | Type | Category | Description
--- | --- | --- | ---
Comment | String | standard | Describes the object comment to include in the documentation report.<br/>This property generally contains an explanation about the object.
Is active | boolean | standard | Defines whether the step is active.
Source | JS expression | standard | Defines the path of the file or directory which existence has to be checked.<br/>This property is a JavaScript expression that is evaluated during the sequence execution and gives the path of the file or directory which existence has to be checked.<br/><br/>This path is either absolute or relative to Convertigo environment. Relative paths starting with:<br/><br/>- `./` are relative to Convertigo workspace,<br/>- `.//` are relative to current project folder.
Output | boolean | expert | Controls whether this step adds its result to the sequence response.<br/>Set to `true` to include the step's result or `false` to keep it out of the response. The default depends on the type of step.<br/><br/>An XML result can still be used as a source by later steps when **Output** is `false`.
