---
layout: page
title: Get Language
sidebar: c8o_sidebar
permalink: reference-manual/convertigo-objects/mobile-application/ngx-components/action-components/get-language/
metadesc: Defines a  GetLanguage  action component.   This component resolves the current application language and can optionally apply it. Resolution order is 
ObjGroup: Actions
ObjCatName: action-components
ObjName: GetLanguageAction
ObjClass: ion_objects.json
ObjIcon: /images/beans/ngx/components/dynamic/images/getlanguageaction_32x32.png
topnav: topnavobj
---
##### Defines a <i>GetLanguage</i> action component. <br/>

 This component resolves the current application language and can optionally apply it.<br/>
Resolution order is: translate current language, global property (optional), localStorage (optional), browser language (optional), fallback language.<br/>
You can access the selected value from the next action in chain with <code>out.lang</code> and <code>out.source</code>.

Name | Description 
--- | ---
Apply language | Call TranslateService.use(selectedLanguage).
Fallback language | Fallback language used when resolved language is missing or not supported.
Global property | Name of the property used on this.global for language value (signal or plain value).
Persist language | Persist selected language to local storage.
Set default language | Also call TranslateService.setDefaultLang(fallbackLanguage).
Storage key | Local storage key used to persist/retrieve language.
Supported languages | Supported language list. Use a (TS) expression like <code>['en','fr','it','es']</code>.
Use browser language | Enable fallback to browser language when no value is found.
Use global property | Enable lookup from this.global before localStorage lookup.
Use storage | Enable lookup from local storage when no language is currently active.
Comment | Describes the object comment to include in the documentation report.  <p>This property generally contains an explanation about the object.</p>
Is active | Defines whether the component is active.

