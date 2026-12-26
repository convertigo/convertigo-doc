---
layout: page
title: UseVariable
sidebar: c8o_sidebar
permalink: reference-manual/convertigo-objects/mobile-application/ngx-components/action-components/usevariable/
metadesc: Connects a value in the parent to an input of the shared component.
ObjGroup: Mobile Application
ObjCatName: action-components
ObjName: UseVariable
ObjClass: com.twinsoft.convertigo.beans.ngx.components.UIUseVariable
ObjIcon: /images/beans/ngx/components/images/uiusevariable_32x32.png
topnav: topnavobj
---
##### Connects a value in the parent to an input of the shared component.


Property | Type | Category | Description
--- | --- | --- | ---
Binding | BindingType | standard | Chooses one-way or two-way binding.<br/>One-way binding is the default and passes a value to the component. Use two-way binding with a writable parent variable when the shared component emits the matching `<variableName>Change` event.
Comment | String | standard | Describes the object comment to include in the documentation report.<br/>This property generally contains an explanation about the object.
Is active | boolean | standard | Defines whether the component is active.
Var value | MobileSmartSourceType | standard | Defines the variable value.
