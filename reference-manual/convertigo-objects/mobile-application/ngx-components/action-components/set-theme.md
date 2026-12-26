---
layout: page
title: Set Theme
sidebar: c8o_sidebar
permalink: reference-manual/convertigo-objects/mobile-application/ngx-components/action-components/set-theme/
metadesc: Defines a  SetTheme  action component.   This component applies light/dark mode, updates root CSS classes and persists selection. When  Dark  is empty
ObjGroup: Actions
ObjCatName: action-components
ObjName: SetThemeAction
ObjClass: ion_objects.json
ObjIcon: /images/beans/ngx/components/dynamic/images/setthemeaction_32x32.png
topnav: topnavobj
---
##### Defines a <i>SetTheme</i> action component. <br/>

 This component applies light/dark mode, updates root CSS classes and persists selection.<br/>
When <b>Dark</b> is empty, resolution order is: global property, localStorage (optional), system preference (optional), fallback.

Name | Description 
--- | ---
Dark | Theme mode to apply (true/false). Leave empty to auto resolve.
Dark class | CSS class applied on root element in dark mode.
Emit resize | Dispatch a resize event after theme application.
Fallback dark | Fallback mode when no source provides theme value.
Global property | Name of the property set on this.global with selected theme state.
Light class | CSS class applied on root element in light mode.
Persist theme | Persist selected theme state to local storage.
Set root class | Apply dark/light CSS class on document root element.
Storage key | Local storage key used to persist/retrieve theme state.
Use storage | Enable lookup from local storage when dark is not provided.
Use system theme | Enable fallback to system color scheme when no explicit value is available.
Comment | Describes the object comment to include in the documentation report.  <p>This property generally contains an explanation about the object.</p>
Is active | Defines whether the component is active.

