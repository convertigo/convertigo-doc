---
layout: page
title: SwitchCase Handler
sidebar: c8o_sidebar
permalink: reference-manual/convertigo-objects/mobile-application/ngx-components/control-components/switchcase-handler/
metadesc: Defines a  SwitchCase Handler .    A  SwitchCase Handler  must be added inside a  SwitchAction .  It helps defining actions to be executed for a given
ObjGroup: Controls
ObjCatName: control-components
ObjName: UIActionCaseEvent
ObjClass: com.twinsoft.convertigo.beans.ngx.components.res.UIActionCaseEvent
ObjIcon: /images/beans/ngx/components/dynamic/images/uiactioncaseevent_32x32.png
topnav: topnavobj
---
##### Defines a <i>SwitchCase Handler</i>. <br/>

 <p>A <i>SwitchCase Handler</i> must be added inside a <i>SwitchAction</i>.</p><p>It helps defining actions to be executed for a given case constant value.</p>

Name | Description 
--- | ---
Case value | Defines the case's value.
Comment | Describes the object comment to include in the documentation report.  <p>This property generally contains an explanation about the object.</p>
Is active | Defines whether the component is active.
Passthrough | Runs the next enabled case in order after this case matches, even if the next case's value differs.  <p>The chain continues until a case has this setting off. If the last case still passes through, it also runs the default handler when one is present.</p>

