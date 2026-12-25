---
title: Using Convertigo Dashboard
keywords: pages, authoring, exclusion, frontmatter
last_updated: 19/02/2026
summary: "This chapter introduces the Convertigo Dashboard and shows how to use Dashboard, Backend, Frontend and Packages for a project."
sidebar: c8o_sidebar
permalink: /operating-guide/using-convertigo-dashboard/
---
This chapter introduces and describes how to use the Convertigo Dashboard (formerly named Test Platform).

The examples in this chapter use the `sampleMobileRetailStore` project.

You can access the Dashboard directly at:

`http://<server>:<port>/convertigo/dashboard/`

### Addresses of the former pages (8.5+)

Convertigo 8.5 removes the former Test Platform and the former administration console. Their
addresses lead to the current pages, so your bookmarks still work:

| Former address, after `/convertigo/` | Page opened |
| --- | --- |
| `testplatform.html` | The Dashboard |
| `project.html` | The Dashboard |
| `project.html#MyProject` | The Backend view of the project |
| `project.html#MyProject?launch=webapp` | The Frontend view of the project |
| `admin_/` and its pages | The [Administration Console](../using-convertigo-administration-console/) |

No setting brings the former pages back. If a page of your project loads a script or a style from
`admin_/`, copy this file from a Convertigo 8.4 server
into your project, and change its address in the page.

## Dashboard

The Dashboard home page lists deployed projects and provides quick access to project tools.

Main features:

- Search/filter projects from the top search box.
- Filter by project type (Backend, Frontend, Library, Project).
- Open project actions directly: Backend, Frontend, References, Packages (currently labeled `Platforms` in this build), Swagger.

{% include image.html file="guide_img/dashboard-01-dashboard-page-filtered-on-samplemobileretailstore.png" caption="Figure: Dashboard page filtered on sampleMobileRetailStore" %}

## Backend

The Backend view lets you browse and execute requestables (Sequences and Transactions).

With `sampleMobileRetailStore`:

- Open the project backend from the Dashboard list.
- Expand a requestable (for example `fill_server_database`).
- Choose a response format (`JSON`, `XML`, `BIN`, `CXML`) and run it with **Execute**.
- Use the visibility filters to show or hide private/hidden/public requestables.
- Copy a request as a URL, a cURL command, a JavaScript `fetch` call or a POST body to reuse it outside the Dashboard.
- Expand the result panel to the full available height to read large responses.

{% include image.html file="guide_img/dashboard-02-backend-view-for-samplemobileretailstore.png" caption="Figure: Backend view for sampleMobileRetailStore" %}

### Comments of the sequences, transactions and variables

The Backend view shows the comments written in the Studio. Since 8.4.7, they can use
Markdown or HTML: titles, lists, links and code are formatted.

Since 8.4.2, a comment can also hold several languages. Write a JSON object, with one text
per language:

```json
{"en": "Name of the customer", "fr": "Nom du client"}
```

The view shows the language of the browser, or English when this language is missing. The
key is a language code, such as `fr` or `fr-CA`.

### Context of the requests

Since 8.4.9, each sequence started from this view runs in a new context, removed at the end:
several sequences started together do not wait for each other. A transaction runs in a
context kept for its connector: the next transactions of this connector find its cookies and
its session, as in the Studio.

A request copied from the view does not have this context: your application runs it in the
default context of its session, unless you add the `__context`
[parameter](../../reference-manual/convertigo-mbaas-server/interfaces-to-convertigo/#generic-engine-reserved-parameters).

## Frontend

The Frontend view is a responsive preview workspace for the mobile/web app.

With `sampleMobileRetailStore`, you can:

- Select a device profile from the left panel (for example iPhone models).
- Preview the app in the embedded frame.
- Use navigation, reload, zoom, rotate, and open-in-new-tab controls.

{% include image.html file="guide_img/dashboard-03-frontend-preview-for-samplemobileretailstore.png" caption="Figure: Frontend preview for sampleMobileRetailStore" %}

## Packages

The Packages view (currently labeled `Platforms` in this build) is the build/package area for mobile platforms.

With `sampleMobileRetailStore`, this page provides:

- Project mobile metadata (endpoint, application id, version).
- Package/build information per platform (Android/iOS), including revisions and Cordova version.
- Download links (for example source package) and QR code access for generated packages.
- **Build Platform** action to trigger a new build.

{% include image.html file="guide_img/dashboard-04-packages-platforms-view-for-samplemobileretailstore.png" caption="Figure: Packages (Platforms) view for sampleMobileRetailStore" %}
