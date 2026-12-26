---
layout: page
title: Read CSV
sidebar: c8o_sidebar
permalink: reference-manual/convertigo-objects/sequencer/steps/file-management-steps/read-csv/
metadesc: Reads a CSV file content and loads it into the step's XML.    The  Read CSV  step reads any CSV file and loads its content as an XML. As a consequence
ObjGroup: Sequencer
ObjCatName: file-management-steps
ObjName: Read CSV
ObjClass: com.twinsoft.convertigo.beans.steps.ReadCSVStep
ObjIcon: /images/beans/steps/images/csvR_32x32.png
topnav: topnavobj
---
##### Reads a CSV file content and loads it into the step's XML.

The *Read CSV* step reads any CSV file and loads its content as an XML. As a consequence, the content of the CSV file is available as a source for other following steps.


Property | Type | Category | Description
--- | --- | --- | ---
Column tag | String | standard | Defines the column tag name.<br/>Any tag name to use for columns in XML can be configured using this property. Default value is `col`.
Comment | String | standard | Describes the object comment to include in the documentation report.<br/>This property generally contains an explanation about the object.
Encoding | String | standard | Sets the CSV input charset (default: `UTF-8`).<br/>Leave it empty to try UTF-8 first. If either of the first two lines contains a replacement character, the step switches to `ISO-8859-1`. Set the charset explicitly when it is known.
Is active | boolean | standard | Defines whether the step is active.
Line tag | String | standard | Defines the lines tag name.<br/>Any tag name to use for lines in XML can be configured using this property. Default value is `line`.
Source | JS expression | standard | Defines the path of the file to read.<br/>This property is a JavaScript expression that is evaluated during the sequence execution and gives the path of the file to read.<br/><br/>This path is either absolute or relative to Convertigo environment. Relative paths starting with:<br/><br/>- `./` are relative to Convertigo workspace,<br/>- `.//` are relative to current project folder.
Output | boolean | expert | Controls whether this step adds its result to the sequence response.<br/>Set to `true` to include the step's result or `false` to keep it out of the response. The default depends on the type of step.<br/><br/>An XML result can still be used as a source by later steps when **Output** is `false`.
Replace 'step' element | boolean | expert | Defines if the root 'step' element should be replaced by its content.<br/>If 'true', the current Step will append the content of the file to the current Sequence, if 'false' the content is added to a 'step' element appended to the current Sequence.
Separator | String | expert | Sets one character as the CSV separator (default: comma).<br/>Leave it empty to compare the first two lines for a comma, semicolon, tab, space or pipe. The step uses the first character of an explicit value.
Title line | boolean | expert | Uses the first CSV row or column as XML field names.<br/>With **Vertical direction** off, the first row supplies field names and is skipped in the output data. With **Vertical direction** on, the first column supplies names instead.<br/><br/>The step normalizes XML element names and stores the original names in `originalKeyName`. This setting is off by default.
Vertical direction | boolean | expert | Defines the array reading direction.<br/>If set to `true`, the reading direction is vertical. Otherwise, it is horizontal.
