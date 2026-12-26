---
layout: page
title: Authorize Pages
sidebar: c8o_sidebar
permalink: reference-manual/convertigo-objects/mobile-application/ngx-components/action-components/authorize-pages/
metadesc: Defines an  Authorize Page  action component.   This component evaluates authentication state, permission-based page rules, and page access rules (pro
ObjGroup: Actions
ObjCatName: action-components
ObjName: AuthorizePagesAction
ObjClass: ion_objects.json
ObjIcon: /images/beans/ngx/components/dynamic/images/authorizepages_32x32.png
topnav: topnavobj
---
##### Defines an <i>Authorize Page</i> action component. <br/>

 This component evaluates authentication state, permission-based page rules, and page access rules (protected pages and guest-only pages).<br/>
When denied, it can automatically redirect to another page.<br/>
You can access results with <code>out.authenticated</code>, <code>out.userPermissions</code>, <code>out.allowed</code>, <code>out.reason</code> and <code>out.redirected</code>.

Name | Description 
--- | ---
Allow by default | When no rules match, allow access by default.
Current page | Page/route to evaluate. Leave empty to auto-detect from current route.
Global auth property | Global property updated with authentication state.
Global result property | Global property used to store detailed authorization result.
Global user profile property | (TS/source mode) User profile to evaluate directly, for example this.global.userProfile or a sequence output. The profile must expose a permissions array, for example {name: 'Alice', permissions: ['admin.read']}.
Global user property | Global property updated with authenticated user name.
Guest-only pages | (TS mode) Array or list of pages denied to authenticated users (example: ['Login','Signup'] or 'Login,Signup').
Local user property | Local page property updated with authenticated user name.
Page permission rules | (TS mode) Permission rules by page. Use an array such as [{page: 'Admin', permissions: ['admin.read']}, {pages: ['Audit','Reports'], permissions: ['audit.read','reports.read'], match: 'any'}], or a map such as {Admin: ['admin.read'], Audit: {permissions: ['audit.read','reports.read'], match: 'all'}}. A permission rule also requires authentication.
Permission denied message | Toast message displayed when an authenticated user is denied because required permissions are missing. Leave empty to disable the message.
Protected pages | (TS mode) Array or list of pages requiring authentication (example: ['Page','B2CPortal','account/*'] or 'Page,B2CPortal').
Redirect authenticated to | Target page when an authenticated user tries to open a guest-only page. Accepts page name (Page), qname (Project.Page) or route segment (kpi-dashboard).
Redirect on denied | Automatically redirect when the page is denied by access rules.
Redirect permission denied to | Target page when an authenticated user does not have the required permission. Leave empty to deny navigation without redirecting.
Redirect unauthenticated to | Target page when an unauthenticated user tries to open a protected page. Accepts page name (Page), qname (Project.Page) or route segment (kpi-dashboard).
Required permissions match | Default evaluation for a page permission rule: any requires one permission, all requires every permission. A rule-level match property overrides this value.
Return details | When true, returns a detailed object instead of a boolean. Keep false for AppGuard canActivate.
Set user properties | Set global/local user properties when authentication state is resolved.
Comment | Describes the object comment to include in the documentation report.  <p>This property generally contains an explanation about the object.</p>
Is active | Defines whether the component is active.

