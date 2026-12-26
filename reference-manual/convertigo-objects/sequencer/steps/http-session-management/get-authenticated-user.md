---
layout: page
title: Get authenticated user
sidebar: c8o_sidebar
permalink: reference-manual/convertigo-objects/sequencer/steps/http-session-management/get-authenticated-user/
metadesc: Gets the authenticated user ID from the context/session.    The  Get authenticated user  step allows to retrieve in an XML Element the authenticated u
ObjGroup: Sequencer
ObjCatName: http-session-management
ObjName: Get authenticated user
ObjClass: com.twinsoft.convertigo.beans.steps.GetAuthenticatedUserStep
ObjIcon: /images/beans/steps/images/getAuthenticatedUser_32x32.png
topnav: topnavobj
---
##### Gets the authenticated user ID from the context/session.

The *Get authenticated user* step allows to retrieve in an XML Element the authenticated user ID from the context/session, if the context/session is authenticated. Otherwise, it returns an empty value.

The element is named after the value of the **Node name** property.


Property | Type | Category | Description
--- | --- | --- | ---
Comment | String | standard | Describes the object comment to include in the documentation report.<br/>This property generally contains an explanation about the object.
Is active | boolean | standard | Defines whether the step is active.
Node name | String | standard | Defines the tag name of the generated XML element.<br/>This property can contain any name, no words are reserved, and must follow the rules on XML naming:<br/><br/>- it can contain letters, numbers, and other characters,<br/>- it cannot start with a number,<br/>- it cannot contain spaces nor punctuation character.
Output | boolean | expert | Controls whether this step adds its result to the sequence response.<br/>Set to `true` to include the step's result or `false` to keep it out of the response. The default depends on the type of step.<br/><br/>An XML result can still be used as a source by later steps when **Output** is `false`.
