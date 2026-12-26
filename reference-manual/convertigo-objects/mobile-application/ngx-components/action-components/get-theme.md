---
layout: page
title: Get Theme
sidebar: c8o_sidebar
permalink: reference-manual/convertigo-objects/mobile-application/ngx-components/action-components/get-theme/
metadesc: Defines a  GetTheme  action component.   This component resolves current theme mode from root classes, global state, localStorage and system preferenc
ObjGroup: Actions
ObjCatName: action-components
ObjName: GetThemeAction
ObjClass: ion_objects.json
ObjIcon: /images/beans/ngx/components/dynamic/images/getthemeaction_32x32.png
topnav: topnavobj
---
##### Defines a <i>GetTheme</i> action component. <br/>

 This component resolves current theme mode from root classes, global state, localStorage and system preference.<br/>
You can access the selected value from the next action in chain with <code>out.dark</code>, <code>out.mode</code> and <code>out.source</code>.

Name | Description 
--- | ---
Apply theme | Apply resolved theme by calling SetThemeAction.
Dark class | CSS dark class used for root class lookup/application.
Emit resize when apply | Dispatch resize event when applyTheme is enabled.
Fallback dark | Fallback mode when no source provides theme value.
Global property | Name of the property read/set on this.global for theme state.
Light class | CSS light class used for root class lookup/application.
Persist when apply | Persist resolved theme when applyTheme is enabled.
Storage key | Local storage key used to retrieve theme state.
Use global property | Enable lookup from this.global when root classes do not provide value.
Use root classes | Enable lookup from document root classes first.
Use storage | Enable lookup from local storage when no value is currently active.
Use system theme | Enable fallback to system color scheme when no value is found.
Comment | Describes the object comment to include in the documentation report.  <p>This property generally contains an explanation about the object.</p>
Is active | Defines whether the component is active.

