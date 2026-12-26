---
layout: page
title: PublishEvent
sidebar: c8o_sidebar
permalink: reference-manual/convertigo-objects/mobile-application/ngx-components/action-components/publishevent/
metadesc: Defines a  PublishEvent  action component.  This component helps publishing an event giving its topic and optional data Object in (TS) mode, e.g.   {u
ObjGroup: Actions
ObjCatName: action-components
ObjName: PublishEventAction
ObjClass: ion_objects.json
ObjIcon: /images/beans/ngx/components/dynamic/images/publisheventaction_color_32x32.png
topnav: topnavobj
---
##### Defines a <i>PublishEvent</i> action component. <br/>

This component helps publishing an event giving its topic and optional data Object in (TS) mode, e.g.:<br/>
<code>{user: 'user89', id: 89}</code><br/>
The event may be handled by an existing <i>Subscribe Handler</i> component in any available page.

Name | Description 
--- | ---
Asynchronous | If set to true, the event will be published asynchronously.
Event data | The event data Object (be sure to use a json object) in (TS) mode.
Event topic | The event topic
Comment | Describes the object comment to include in the documentation report.  <p>This property generally contains an explanation about the object.</p>
Is active | Defines whether the component is active.

