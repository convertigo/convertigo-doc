---
layout: page
title: Page
sidebar: c8o_sidebar
permalink: reference-manual/convertigo-objects/mobile-application/ngx-components/page-components/page/
metadesc: Defines a routable page in an NGX application.    A page usually contains    a  Header  at the top, with a  Toolbar ,  a  Content , which holds the ot
ObjGroup: Page Components
ObjCatName: page-components
ObjName: PageComponent
ObjClass: com.twinsoft.convertigo.beans.ngx.components.res.PageComponent
ObjIcon: /images/beans/ngx/components/dynamic/images/pagecomponent_color_32x32.png
topnav: topnavobj
---
##### Defines a routable page in an NGX application. <br/>

 <p>A page usually contains:</p><ul><li>a <i>Header</i> at the top, with a <i>Toolbar</i>,</li><li>a <i>Content</i>, which holds the other components,</li><li>optionally a <i>Footer</i> at the bottom, with a <i>Toolbar</i>.</li></ul><p>Use <b>Edit page class</b> to add TypeScript. Keep your code between the generated <code>/*Begin_c8o_...*/</code> and <code>/*End_c8o_...*/</code> markers.</p><p>Actions can use what the page class declares:</p><ul><li>in the code of a <i>CustomAction</i>, <code>page["myObject"]</code> reads a field of the page,</li><li>in a property or a variable of an action (TS mode), use <code>this.myObject</code> for a field and <code>this.myFunction()</code> for a function,</li><li>for an event inside a <i>ForEach</i>, the item and index names configured in the directive are in <code>scope</code>: <code>scope.myItem</code> in a property or a variable (TS mode), <code>props.stack["root"].scope.myItem</code> in the code of a <i>CustomAction</i>.</li></ul>

Name | Description 
--- | ---
Comment | Describes the object comment to include in the documentation report.  <p>This property generally contains an explanation about the object.</p>
Include in auto menu | Defines whether the page should be included in any automatic menu.
Is active | Controls whether the page content is generated. The default is on. A disabled page has an empty template and is omitted from automatic menus. In current NGX routing, its route remains in the generated app.
Menu icon | Defines the page icon to be displayed in menu.
Menu icon position | Defines the menu icon position beside title text.
Menu title | Defines the page title to be displayed in menu.
Page end menu | Defines the specific end menu to use for this page instead of default first one.
Page start menu | Defines the specific start menu to use for this page instead of default first one.
Changes detection strategy | Defines the page's changes detection strategy.  <p>For more information: <a href='https://angular.io/api/core/ChangeDetectionStrategy' target='_blank'>ChangeDetectionStrategy</a>.</p>
Preloading | Sets a page priority for templates that use it.  <p>The stored values are <code>high</code>, <code>low</code> (the default) and <code>off</code>. The standard NGX template uses Angular's <code>PreloadAllModules</code>, so this setting does not control preloading order in that template.</p>
Segment | Defines the page segment for direct route. Syntax: some-part or some-part/another-part or some-part/:param-name

