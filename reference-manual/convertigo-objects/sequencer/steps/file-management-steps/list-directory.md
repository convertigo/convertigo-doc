---
layout: page
title: List directory
sidebar: c8o_sidebar
permalink: reference-manual/convertigo-objects/sequencer/steps/file-management-steps/list-directory/
metadesc: Lists the visible files directly inside a directory.    Set the directory in  Source directory . The step omits subdirectories and hidden files. Each 
ObjGroup: Sequencer
ObjCatName: file-management-steps
ObjName: List directory
ObjClass: com.twinsoft.convertigo.beans.steps.ListDirStep
ObjIcon: /images/beans/steps/images/listdir_32x32.png
topnav: topnavobj
---
##### Lists the visible files directly inside a directory.

Set the directory in **Source directory**. The step omits subdirectories and hidden files. Each `file` element contains the file name and has a `size` attribute in bytes and a `lastModified` timestamp in milliseconds since the Unix epoch.


Property | Type | Category | Description
--- | --- | --- | ---
Comment | String | standard | Describes the object comment to include in the documentation report.<br/>This property generally contains an explanation about the object.
Is active | boolean | standard | Defines whether the step is active.
Sort by | FileSortByPolicy | standard | Defines the way to sort file entries.<br/>Directory files may be sorted by name (default), size or last modified time.
Source directory | JS expression | standard | Defines the source directory path.<br/>This property is a JavaScript expression that is evaluated during the sequence execution and gives the path of the directory which content has to be listed.<br/><br/>This path is either absolute or relative to Convertigo environment. Relative paths starting with:<br/><br/>- `./` are relative to Convertigo workspace,<br/>- `.//` are relative to current project folder.
Output | boolean | expert | Controls whether this step adds its result to the sequence response.<br/>Set to `true` to include the step's result or `false` to keep it out of the response. The default depends on the type of step.<br/><br/>An XML result can still be used as a source by later steps when **Output** is `false`.
