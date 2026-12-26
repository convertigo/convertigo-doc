---
layout: page
title: Delete file
sidebar: c8o_sidebar
permalink: reference-manual/convertigo-objects/sequencer/steps/file-management-steps/delete-file/
metadesc: Deletes a file or a directory.    The  Delete  step removes a file or a directory. 
ObjGroup: Sequencer
ObjCatName: file-management-steps
ObjName: Delete file
ObjClass: com.twinsoft.convertigo.beans.steps.DeleteStep
ObjIcon: /images/beans/steps/images/delete_32x32.png
topnav: topnavobj
---
##### Deletes a file or a directory.

The *Delete* step removes a file or a directory.


Property | Type | Category | Description
--- | --- | --- | ---
Comment | String | standard | Describes the object comment to include in the documentation report.<br/>This property generally contains an explanation about the object.
Is active | boolean | standard | Defines whether the step is active.
Output | boolean | expert | Controls whether this step adds its result to the sequence response.<br/>Set to `true` to include the step's result or `false` to keep it out of the response. The default depends on the type of step.<br/><br/>An XML result can still be used as a source by later steps when **Output** is `false`.
Source | JS expression | expert | Defines the path of the file or directory to delete.<br/>This property is a JavaScript expression that is evaluated during the sequence execution and gives the path of the file or directory to delete.<br/><br/>This path is either absolute or relative to Convertigo environment. Relative paths starting with:<br/><br/>- `./` are relative to Convertigo workspace,<br/>- `.//` are relative to current project folder.
