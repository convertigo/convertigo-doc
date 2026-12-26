---
layout: page
title: Input variables
sidebar: c8o_sidebar
permalink: reference-manual/convertigo-objects/sequencer/steps/others/input-variables/
metadesc: Defines an XML element containing dynamically the input variables of parent  Sequence .    Placed at the beginning of a  Sequence , this step allows s
ObjGroup: Sequencer
ObjCatName: others
ObjName: Input variables
ObjClass: com.twinsoft.convertigo.beans.steps.InputVariablesStep
ObjIcon: /images/beans/steps/images/inputVariablesstep_32x32.png
topnav: topnavobj
---
##### Defines an XML element containing dynamically the input variables of parent **Sequence**.

Placed at the beginning of a **Sequence**, this step allows steps ordered after to use the **Sequence** input variables as source.


Property | Type | Category | Description
--- | --- | --- | ---
Comment | String | standard | Describes the object comment to include in the documentation report.<br/>This property generally contains an explanation about the object.
Is active | boolean | standard | Defines whether the step is active.
Node name | String | standard | Defines the tag name of the generated XML element.<br/>This property can contain any name, no words are reserved, and must follow the rules on XML naming:<br/><br/>- it can contain letters, numbers, and other characters,<br/>- it cannot start with a number,<br/>- it cannot contain spaces nor punctuation character.
Output | boolean | expert | Controls whether this step adds its result to the sequence response.<br/>Set to `true` to include the step's result or `false` to keep it out of the response. The default depends on the type of step.<br/><br/>An XML result can still be used as a source by later steps when **Output** is `false`.
