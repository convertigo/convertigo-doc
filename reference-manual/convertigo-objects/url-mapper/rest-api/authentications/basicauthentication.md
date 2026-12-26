---
layout: page
title: BasicAuthentication
sidebar: c8o_sidebar
permalink: reference-manual/convertigo-objects/url-mapper/rest-api/authentications/basicauthentication/
metadesc: Uses HTTP Basic credentials to authenticate a call.    The mapper runs this authentication when the target requestable has  Authenticated context requ
ObjGroup: URL Mapper
ObjCatName: authentications
ObjName: BasicAuthentication
ObjClass: com.twinsoft.convertigo.beans.rest.BasicAuthentication
ObjIcon: /images/beans/rest/images/basicauthentication_color_32x32.png
topnav: topnavobj
---
##### Uses HTTP Basic credentials to authenticate a call.

The mapper runs this authentication when the target requestable has **Authenticated context required** enabled. The **Auth requestable** receives the supplied `user` and `password`. Use HTTPS to protect those credentials in transit.


Property | Type | Category | Description
--- | --- | --- | ---
Auth requestable | String | standard | Sets the sequence or transaction that checks the credentials.<br/>Declare single-valued variables named `user` and `password`. The authentication succeeds only if the requestable leaves the session authenticated. In a sequence, use the *Set authenticated user* step with the given user once the credentials have been verified.
Comment | String | standard | Describes the object comment to include in the documentation report.<br/>This property generally contains an explanation about the object.
