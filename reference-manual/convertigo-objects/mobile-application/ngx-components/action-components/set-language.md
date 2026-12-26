---
layout: page
title: Set Language
sidebar: c8o_sidebar
permalink: reference-manual/convertigo-objects/mobile-application/ngx-components/action-components/set-language/
metadesc: Defines a  SetLanguage  action component.   This component centralizes i18n language selection and persistence. The action resolves language from the 
ObjGroup: Actions
ObjCatName: action-components
ObjName: SetLanguageAction
ObjClass: ion_objects.json
ObjIcon: /images/beans/ngx/components/dynamic/images/setlanguageaction_32x32.png
topnav: topnavobj
---
##### Defines a <i>SetLanguage</i> action component. <br/>

 This component centralizes i18n language selection and persistence.<br/>
The action resolves language from the <b>Language</b> property, then localStorage (optional), then browser language, then fallback language.<br/>
You can access the selected value from the next action in chain with <code>out.lang</code>.<br/>
By default the selected language is also copied to <code>this.global?.language</code>.

Name | Description 
--- | ---
Fallback language | Fallback language used when resolved language is missing or not supported.
Global property | Name of the property set on this.global as an Angular signal with selected language.
Language | Language to apply (for example 'en', 'fr', 'it', 'es'). Leave empty to auto resolve.
Persist language | Persist selected language to local storage.
Set default language | Also call TranslateService.setDefaultLang(fallbackLanguage).
Storage key | Local storage key used to persist/retrieve language.
Supported languages | Supported language list. Use a (TS) expression like <code>['en','fr','it','es']</code>.
Use storage | Enable lookup from local storage before browser language detection.
Comment | Describes the object comment to include in the documentation report.  <p>This property generally contains an explanation about the object.</p>
Is active | Defines whether the component is active.

