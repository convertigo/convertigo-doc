---
layout: page
title: NgxApp
sidebar: c8o_sidebar
permalink: reference-manual/convertigo-objects/mobile-application/ngx-components/application-components/ngxapp/
metadesc: Defines the  NgxApp  for an Angular and Ionic application.    The application holds its pages, menus, shared components, shared actions, styles and th
ObjGroup: Mobile Application
ObjCatName: application-components
ObjName: NgxApp
ObjClass: com.twinsoft.convertigo.beans.ngx.components.ApplicationComponent
ObjIcon: /images/beans/ngx/components/images/applicationcomponent_color_32x32.png
topnav: topnavobj
---
##### Defines the *NgxApp* for an Angular and Ionic application.

The application holds its pages, menus, shared components, shared actions, styles and theme.

Right-click *NgxApp* to launch the app viewer:

- **Execute** runs the application in the current build mode (Fast, Debug, Debug plus or Production).
- **Update packages and Execute** updates the NPM dependencies first. Use it after a change of packages or template.
- **Re-install packages and Execute** removes the NPM dependencies and installs them again. Use it if the `node_modules` folder is damaged.

**Template project** selects the template: a standard Convertigo project whose `ionicTpl` folder gives the versions of Angular and Ionic and the files used to generate and build the app. Several templates can be installed in the workspace: select another one to move the app to newer versions. To write your own template, copy the one your app uses and edit the files of its `ionicTpl` folder, such as `package.json`.

Use **Edit application class** to add TypeScript. Keep your code between the generated `/*Begin_c8o_...*/` and `/*End_c8o_...*/` markers so it is preserved when the class is regenerated.


Property | Type | Category | Description
--- | --- | --- | ---
Comment | String | standard | Describes the object comment to include in the documentation report.<br/>This property generally contains an explanation about the object.
Progressive Web App | boolean | standard | Builds the application as a progressive web app (PWA).<br/>A PWA runs in a mobile or desktop browser, and most browsers can install it on the device. It must be served over `https://` to be installed. The option adds the service worker that keeps the application files available offline. Application data that must work offline needs its own offline data handling.<br/><br/>This option is off by default. After enabling it, rebuild in **production** mode.
Split pane layout | String | standard | Controls when the navigation menu and the page are shown side by side.<br/>The initial value `not set` omits the split pane. An empty value creates an Ionic split pane with Ionic's own breakpoint. Enter a quoted breakpoint such as `'md'` or an Angular expression as the `when` binding.<br/><br/>The breakpoints are `xs` (0px), `sm` (576px), `md` (768px), `lg` (992px) and `xl` (1200px). See [Split pane](https://ionicframework.com/docs/api/split-pane).
Template project | String | standard | Selects the Convertigo project that supplies the `ionicTpl` folder.<br/>A new *NgxApp* object defaults to `mobilebuilder_tpl_8_3_0_ngx`. A project created from an existing template can already select a different template project.<br/><br/>An empty value uses the current project's `ionicTpl` folder. The folder contains the Angular and Ionic app files, including `package.json`.
Throttled events | XMLVector | expert | Limits repeated events in templates with a throttle directive.<br/>Add an event binding such as `(click)` and a delay in milliseconds. Use `-1` on an *Event* to keep it locked until the action chain finishes. A positive delay also unlocks the event when that interval expires, even if the chain is still running.<br/><br/>The directive prevents the default event behavior and stops propagation to other listeners on the same element. Use it where the action chain handles the event.
Use click for tap | boolean | expert | Uses the browser `click` event for `onTap` handlers. The default is off.
