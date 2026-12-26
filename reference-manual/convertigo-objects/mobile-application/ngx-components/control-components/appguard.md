---
layout: page
title: AppGuard
sidebar: c8o_sidebar
permalink: reference-manual/convertigo-objects/mobile-application/ngx-components/control-components/appguard/
metadesc: Runs actions before entering or leaving a page.    Use it for example to keep a page for authenticated users. Add an  AppGuard  under the application.
ObjGroup: Controls
ObjCatName: control-components
ObjName: UIAppGuard
ObjClass: com.twinsoft.convertigo.beans.ngx.components.res.UIAppGuard
ObjIcon: /images/beans/ngx/components/dynamic/images/uiappguard_32x32.png
topnav: topnavobj
---
Runs actions before entering or leaving a page. <br/>

 <p>Use it for example to keep a page for authenticated users. Add an <i>AppGuard</i> under the application. Use <code>onCanActivate</code> for entry or <code>onCanDeactivate</code> for leaving. To block navigation, call <code>resolve(false)</code> in a <i>CustomAction</i> or <code>return false</code> in a <i>CustomAsyncAction</i>. The guard allows navigation when its child actions complete without returning <code>false</code>. An action that ends in error also blocks it. To send the user to another page, chain a <i>RootPage</i> action before the refusal.</p><p>The event object contains <code>pageName</code>, <code>route</code> (including <code>params</code> and <code>queryParams</code>) and <code>state</code> (including <code>url</code>).</p><p>For more information: <a href='https://angular.dev/guide/routing/route-guards' target='_blank'>Route guards</a></p>

Name | Description 
--- | ---
Comment | Describes the object comment to include in the documentation report.  <p>This property generally contains an explanation about the object.</p>
Guard type | Defines the guard type.
Is active | Defines whether the component is active.

