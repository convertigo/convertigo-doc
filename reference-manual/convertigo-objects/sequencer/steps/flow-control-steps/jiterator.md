---
layout: page
title: jIterator
sidebar: c8o_sidebar
permalink: reference-manual/convertigo-objects/sequencer/steps/flow-control-steps/jiterator/
metadesc: Defines a loop step iterating on list items result from a JavaScript expression.    Also called  For Each  step, the  jIterator  step    defines a Jav
ObjGroup: Sequencer
ObjCatName: flow-control-steps
ObjName: jIterator
ObjClass: com.twinsoft.convertigo.beans.steps.SimpleIteratorStep
ObjIcon: /images/beans/steps/images/jiterator_32x32.png
topnav: topnavobj
---
##### Defines a loop step iterating on list items result from a JavaScript expression.

Also called *For Each* step, the *jIterator* step:

- defines a JavaScript expression as input list to work on, i.e. the name of a multi-valued variable, the name of a defined JavaScript Array, or the name of a NodeList variable created by a previous *jSource* step, etc.,
- iterates on each item of the specified input list,
- contains child steps that are executed on each iteration, as other loop steps (for example see "*Iterator*", "*jWhile*" and "*jDoWhile*" steps documentation and examples).

In the iteration, child steps can access and use:

- the current iterated item through a JavaScript variable named `item`, which type depends on the iterated Array or NodeList,
- the current iteration index through a JavaScript variable named `index`, which is an integer.


Property | Type | Category | Description
--- | --- | --- | ---
Comment | String | standard | Describes the object comment to include in the documentation report.<br/>This property generally contains an explanation about the object.
Expression | JS expression | standard | Sets the value to iterate over by evaluating a JavaScript expression.<br/>An array, Java collection or XML node list supplies multiple items. A single defined value is converted to text and treated as one item. If the expression gives `null` or no value, the child steps do not run and the sequence goes on. The child steps can read the current value in `item` and the zero-based `index`.
Is active | boolean | standard | Defines whether the step is active.
Starting index | JS expression | standard | Defines the index from which the *jIterator* should start to iterate.<br/>In the case you do not want to start an iteration at the first item (index `0`), you can specify a starting index in this property.<br/><br/>This property is a JavaScript expression that is evaluated during the sequence execution. By default, it is set to `0` for starting at the first item of the input list.<br/><br/>If the defined starting index does not exist in the input list, the loop does not execute its child steps and the parent sequence execution continues.
Stopping index | JS expression | standard | Defines the exclusive index to which the *Iterator* should stop to iterate.<br/>Intended mostly for testing purposes, this (optional) parameter limits the number of times the iterator loops if this last index is reached.<br/><br/>By default, it is not filled, so the *jIterator* loops on each item from the list.
Output | boolean | expert | Controls whether this step adds its result to the sequence response.<br/>Set to `true` to include the step's result or `false` to keep it out of the response. The default depends on the type of step.<br/><br/>An XML result can still be used as a source by later steps when **Output** is `false`.
