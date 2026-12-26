---
layout: page
title: Create directory
sidebar: c8o_sidebar
permalink: reference-manual/convertigo-objects/sequencer/steps/file-management-steps/create-directory/
metadesc: Creates a new directory.    The  Create directory  step creates a new directory on disk. 
ObjGroup: Sequencer
ObjCatName: file-management-steps
ObjName: Create directory
ObjClass: com.twinsoft.convertigo.beans.steps.CreateDirectoryStep
ObjIcon: /images/beans/steps/images/createDirectory_32x32.png
topnav: topnavobj
---
##### Creates a new directory.

The *Create directory* step creates a new directory on disk.


Property | Type | Category | Description
--- | --- | --- | ---
Comment | String | standard | Describes the object comment to include in the documentation report.<br/>This property generally contains an explanation about the object.
Is active | boolean | standard | Defines whether the step is active.
Create non existent parent directories | boolean | expert | Defines whether the non existent but necessary parent directories should be created or not.<br/>By default, this property is set to `true`: parents directories specified in path but not existing on disk are also created.<br/><br/>If set to `false`, the directory will be created only if all parent directories are existing.
Destination | JS expression | expert | Defines the destination path.<br/>This property is a JavaScript expression that is evaluated during the sequence execution and gives the path of the destination folder.<br/><br/>This path is either absolute or relative to Convertigo environment. Relative paths starting with:<br/><br/>- `./` are relative to Convertigo workspace,<br/>- `.//` are relative to current project folder.
Output | boolean | expert | Controls whether this step adds its result to the sequence response.<br/>Set to `true` to include the step's result or `false` to keep it out of the response. The default depends on the type of step.<br/><br/>An XML result can still be used as a source by later steps when **Output** is `false`.
