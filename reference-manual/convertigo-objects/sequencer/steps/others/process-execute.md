---
layout: page
title: Process execute
sidebar: c8o_sidebar
permalink: reference-manual/convertigo-objects/sequencer/steps/others/process-execute/
metadesc: Runs a program in a separate process.    Set  Command line  to name the program and supply arguments. Convertigo starts the program directly. To use s
ObjGroup: Sequencer
ObjCatName: others
ObjName: Process execute
ObjClass: com.twinsoft.convertigo.beans.steps.ProcessExecStep
ObjIcon: /images/beans/steps/images/processexec_32x32.png
topnav: topnavobj
---
##### Runs a program in a separate process.

Set **Command line** to name the program and supply arguments. Convertigo starts the program directly. To use shell syntax, name the shell as the program. **Environment parameters** and **Execution directory** set the environment and the working directory of the process, inherited from Convertigo by default.

Use **Wait for end** to wait for the full standard output, standard error and exit code. The sequence can continue before a background process has an exit code.


Property | Type | Category | Description
--- | --- | --- | ---
Command line | JS expression | standard | Sets the program and arguments by evaluating a JavaScript expression.<br/>An array supplies the executable and each argument separately, for example `["my-program", "file with spaces.txt"]`. For a shell command, start the shell: `["bash", "-c", "ls *.txt > list.txt"]`. A string is split on whitespace. Quotes inside the string are treated as part of the arguments. Use an array when arguments contain spaces.
Comment | String | standard | Describes the object comment to include in the documentation report.<br/>This property generally contains an explanation about the object.
Encoding | String | standard | Sets the character encoding used to read standard output and standard error.<br/>The default is `UTF-8`. Use a Java-supported charset name. An empty or unsupported value prevents the process from starting.
Environment parameters | XMLVector | standard | Defines the process environment parameters.<br/>This property allows to define a list of environment parameters to define for the process execution. For each environment parameter, two columns have to be set:<br/><br/>- **Variable**: defines the name of the parameter,<br/>- **Value**: defines the value of the parameter.<br/><br/>**Note:**<br/><br/>- A new environment parameter can be added to the list using the blue keyboard icon. The environment parameters defined in the list can be ordered using the arrow up and arrow down buttons, or deleted using the red cross icon.<br/>- If left empty, environment parameters are inherited from the current process, Convertigo.
Execution directory | String | standard | Sets the process working directory.<br/>An empty value uses the current working directory of the Convertigo JVM, usually the Tomcat folder on a server. For a particular directory, set a path explicitly.
Is active | boolean | standard | Defines whether the step is active.
Stop with sequence | boolean | standard | Specifies whether a process the sequence does not wait for is stopped, with its child processes, at the end of the sequence.<br/>Default value is `true` for a new step. A step of a project created before Convertigo 8.5.0 keeps `false`: the process goes on after the sequence, as before.<br/><br/>In any case, the process and its child processes are stopped when the sequence is aborted while the step waits for them, and when Convertigo stops.
Wait for end | boolean | standard | Specifies whether the sequence should wait for the end of the process before continuing with next step.<br/>Default value is `true`, so the following step in the parent sequence is executed only after the process execution has returned.
Output | boolean | expert | Controls whether this step adds its result to the sequence response.<br/>Set to `true` to include the step's result or `false` to keep it out of the response. The default depends on the type of step.<br/><br/>An XML result can still be used as a source by later steps when **Output** is `false`.
