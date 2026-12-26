---
layout: page
title: PageEvent
sidebar: c8o_sidebar
permalink: reference-manual/convertigo-objects/mobile-application/ngx-components/control-components/pageevent/
metadesc: Defines a  PageEvent  component.    Page events run actions when the page loads, enters, leaves or is destroyed. Use an  AppGuard  to decide whether n
ObjGroup: Controls
ObjCatName: control-components
ObjName: UIPageEvent
ObjClass: com.twinsoft.convertigo.beans.ngx.components.res.UIPageEvent
ObjIcon: /images/beans/ngx/components/dynamic/images/uipageevent_32x32.png
topnav: topnavobj
---
##### Defines a <i>PageEvent</i> component. <br/>

 <p>Page events run actions when the page loads, enters, leaves or is destroyed. Use an <i>AppGuard</i> to decide whether navigation can proceed.</p><ul><li><b>pageWillLoad</b><br>Runs once when Angular initializes each page instance.</li><li><b>pageDidLoad</b><br>Runs once after the page view is initialized. Use <code>pageDidEnter</code> for actions that should also run when returning to an instance kept in the navigation stack.</li><li><b>pageWillEnter</b><br>Runs when the page is about to enter and become the active page</li><li><b>pageDidEnter</b><br>Runs when the page has fully entered and is now the active page. This event will fire, whether it was the first load or a cached page</li><li><b>pageWillLeave</b><br>Runs when the page is about to leave and no longer be the active page</li><li><b>pageDidLeave</b><br>Runs when the page has finished leaving and is no longer the active page</li><li><b>pageWillUnload</b><br>Runs when the page is about to be destroyed and have its elements removed</li></ul><p>You can add a <i>PageEvent</i> component under a <b><i>Page</i></b> or a <b><i>SharedComponent</i></b> component. <br> Within a <i>PageEvent</i> component, you can add and chain any type of <b>action</b> such as <i>CallSequence<i>, <i>CallFulSync<i> or <i>CustomAction<i> component.</p><p>For more information: <a href='https://ionicframework.com/docs/angular/lifecycle#ionic-page-events' target='_blank'>Ionic Page Events</a></p>

Name | Description 
--- | ---
Comment | Describes the object comment to include in the documentation report.  <p>This property generally contains an explanation about the object.</p>
Event type | Defines the event type.
Is active | Defines whether the component is active.

