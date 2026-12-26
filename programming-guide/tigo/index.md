---
title: Tigo and the Convertigo Assistant
last_updated: 26/12/2026
summary: "Open the Tigo perspective in Convertigo Studio 8.5, install the local Assistant, configure an agent and work on a project."
sidebar: c8o_sidebar
permalink: /programming-guide/tigo/
---

Tigo is an optional AI assistant in Convertigo Studio. It can inspect a project,
edit its objects and run requests to check a change. The **Tigo** perspective in
Studio 8.5 puts **Convertigo Assistant** on the left, **Projects** below it,
and your editors alongside them.

## Open and activate Tigo

1. In Studio, open **Window > Perspective > Open Perspective > Other…** and choose
   **Tigo**. In the **Convertigo** perspective, **Convertigo > Open the Convertigo
   Assistant** opens the same view.
2. Wait for the embedded engine to finish starting. When the Assistant offers to
   install the local Agent stack, select the install action. Allow access to the
   Assistant site and GitHub release downloads through your configured proxy if
   your network uses one.
3. Wait for the Assistant to reload. Installation imports three Convertigo
   projects from the stable bundle’s CAR archives into the current Studio workspace:
   `lib_ConvertigoAssistant`, `lib_ConvertigoMCP` and `lib_ConvertigoAgentBridge`.
   These provide the interface, the project tools and the local agent runtime
   bridge. Studio saves the local address in **Assistant View URL**.
4. Open **AI Agent settings** in the Assistant. In **Agent and model**, choose
   a provider, then choose from the model and reasoning options it offers. In
   **Runtime and stack**, select
   **Install runtime** if needed, and follow the sign-in prompt for that provider.
   Select **Use these settings and continue** to return to the conversation.

The settings offer OpenAI Codex, Claude Code and Mistral Vibe. Follow the
provider's sign-in in your browser when prompted. If the **Convertigo** provider
is available in your setup, it uses your Convertigo account. The selected
provider processes prompts and the context the agent sends for the task.

## What the runtime installer downloads

The project bundle and the provider runtime are installed separately. For a
managed runtime, the Bridge installs Codex (`@openai/codex`) or Claude Code
(`@anthropic-ai/claude-code`) with npm. For Vibe it prepares a Python environment
and installs `mistral-vibe`. It can obtain Node.js or Python when the runtime
needs it. Allow network access to the corresponding package sources and provider.

The **Prompts**, **Skills** and **MCP connections** settings manage resources
available to the agent. [Tigo library](https://github.com/convertigo/c8oprj-lib-convertigo-assistant/blob/v1.5.9/docs/tigo-library.md)

Managed runtimes, conversation data and local agent settings are stored under
`<engine workspace>/agents` by default. In Eclipse Studio, the engine workspace
is part of the Eclipse workspace's plug-in state. The global symbol
`assistant.agents.directory` lets you choose another absolute, writable,
dedicated directory in **Administration > Symbols**. Stop active agents before
changing it. The setting selects where future agent data is written. Keep the
previous folder if you need that data. [Agent storage details](https://github.com/convertigo/c8oprj-lib-convertigo-assistant/blob/v1.5.9/docs/agents-directory.md)

## Work on a project

1. Open a test project and select it in **Projects**. Start a new conversation and
   check the project shown in the Assistant's context. For example, use the
   [`HelloApi` project](../first-rest-api/).
2. Start with a read-only request such as: *Explain what `Hello` does. Run it once
   and report the returned message. Leave the project files unchanged.*
3. Review the answer alongside the project and run the request yourself if you
   need to check the result. For a change, state its scope, such as: *Change only
   the greeting in `Hello`, run the Sequence, and show what changed.*
4. Review the edits in **Projects** or in your Git diff before keeping them.
   Run your usual checks on the changed project.

## Update, stop or remove Tigo

- **Update**. In **AI Agent settings > Runtime and stack**, check the installed
  project versions under **Local Agent stack**. Use **Update stack** when an update is offered. Wait for active
  work to end first. **Reinstall stack** is available for the bundle installed
  from release archives. Manage a Git checkout from its own repository.
- **Stop work**. Use **Stop** in the conversation to interrupt the current turn.
  Review the project before continuing, since changes already made stay in it.
  To leave Tigo, close the Assistant view or switch to the **Convertigo**
  perspective.
- **Remove the local installation**. Stop active turns and close the view.
  Clear **Assistant View URL** in **Preferences > Convertigo > Studio** to
  restore the default Assistant page. In **Projects**, use **ToggleLibs** if the library projects are hidden.
  Use **Delete** to remove the local Assistant project and any companion project
  that other projects do not use. To remove the managed runtimes and conversation data, close Studio,
  then move the dedicated agent data folder to the Trash. Keep any data you
  want to retain first.

## Common problems

| What you see | What to check |
| --- | --- |
| The Assistant is waiting for Studio | Wait for the embedded engine. Use **Home** in the Assistant view to reopen its start page. |
| The local stack is missing or the published versions cannot be checked | Check access to GitHub through the Studio's proxy and reopen **AI Agent settings**. For a partial installation, retry the install or use **Reinstall stack** when it is offered. |
| Runtime not installed, sign-in required, or no model listed | Select the provider again in **AI Agent settings**. Install its runtime if needed, finish sign-in, and reopen settings to refresh the models. |
| Installation fails with a long path or an unwritable directory on Windows | Check the Windows diagnostic in the settings. Set `assistant.agents.directory` to a short, writable, dedicated directory, reopen the Assistant, and retry the runtime installation. |
| The Assistant is working on the wrong project | Select the intended project in **Projects** and start a new conversation with that context. |

See the [Tigo project](https://github.com/convertigo/c8oprj-lib-convertigo-assistant)
and the [stable bundle manifest](https://github.com/convertigo/c8oprj-lib-convertigo-assistant/blob/master/stack-release-stable.json).
