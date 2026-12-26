---
layout: page
title: Variable
sidebar: c8o_sidebar
permalink: reference-manual/convertigo-objects/mobile-application/ngx-components/action-components/variable/
metadesc: Defines a  Variable  component.     Variable s allow you to pass additional parameters to the executing function of an action.  They can be added to a
ObjGroup: Actions
ObjCatName: action-components
ObjName: UIControlVariable
ObjClass: com.twinsoft.convertigo.beans.ngx.components.res.UIControlVariable
ObjIcon: /images/beans/ngx/components/dynamic/images/uicontrolvariable_32x32.png
topnav: topnavobj
---
##### Defines a <i>Variable</i> component. <br/>

 <p><i>Variable</i>s allow you to pass additional parameters to the executing function of an action.</p><p>They can be added to any action. However, they are mostly used by the <i>CallSequence</i>, <i>CallFullSync</i>, <i>CustomAction</i> and <i>Invoke SharedAction</i> components. <br><br><b>The <i>Var value</i> property can be set to</b> <br><u>a literal string in text mode (TX)</u>: <br> • enter <code>monday</code> without quotes. Text such as <code>2019</code> or <code>true</code> is still passed as a string. Use script mode for a number or a boolean. <br><u>any typescript expression in script mode (TS)</u>: <br> • string (with quotes): <code>'monday'</code> <br> • number: <code>2019</code> <br> • boolean: <code>true</code> <br> • array: <code>['monday','friday']</code> <br> • json: <code>{name: 'wood', age: 35}</code> <br> • object: <code>this.myObject.data</code> <br><u>any available source shown in mobile picker, in source mode (SC)</u>: <br> • sequence source <br> • fullsync source <br> • iterator directive source <br> • form source <br> • global source <br><br><b>To access an action <i>Variable</i></b> <br><u>from any child <i>Action</i> property or variable, use in script mode (TS)</u>: <br> • <code>stack['&lt;action-name&gt;'].in.vars.&lt;variable-name&gt;</code> <br><u>for a <i>CustomAction</i> and to access <b>its</b> variables, use inside action code</u>: <br> • <code>vars.&lt;variable-name&gt;</code></p>

Name | Description 
--- | ---
Comment | Describes the object comment to include in the documentation report.  <p>This property generally contains an explanation about the object.</p>
Is active | Defines whether the component is active.
Var value | Defines the variable value.

