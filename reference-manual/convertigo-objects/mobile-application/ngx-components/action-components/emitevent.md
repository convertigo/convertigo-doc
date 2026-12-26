---
layout: page
title: EmitEvent
sidebar: c8o_sidebar
permalink: reference-manual/convertigo-objects/mobile-application/ngx-components/action-components/emitevent/
metadesc: Defines a  EmitEvent  action component.  This component helps emiting an event from a shared component giving its name and optional data Object in (TS
ObjGroup: Actions
ObjCatName: action-components
ObjName: EmitEventAction
ObjClass: ion_objects.json
ObjIcon: /images/beans/ngx/components/dynamic/images/emiteventaction_32x32.png
topnav: topnavobj
---
##### Defines a <i>EmitEvent</i> action component. <br/>

This component helps emiting an event from a shared component giving its name and optional data Object in (TS) mode, e.g.:<br/>
<code>{user: 'user89', id: 89}</code><br/>
The event may be handled by an existing <i>Event</i> component added to a <i>Use Shared</i> component.

Name | Description 
--- | ---
Asynchronous | If set to true, the event will be published asynchronously.
Data | The event data Object (be sure to use a json object) in (TS) mode.
Event | The event to emit.
Comment | Describes the object comment to include in the documentation report.  <p>This property generally contains an explanation about the object.</p>
Is active | Defines whether the component is active.

