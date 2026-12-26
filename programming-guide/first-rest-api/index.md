---
title: Build your first REST API
last_updated: 26/12/2026
summary: "Create a back-end project in Convertigo Studio, map a GET route to a Sequence, and check its JSON response with curl."
sidebar: c8o_sidebar
permalink: /programming-guide/first-rest-api/
---

Create a project called `HelloApi` with one Sequence and one REST route. The
route returns a fixed message, so it needs no database or application build.

## Start Studio

1. Follow [Installing Convertigo Studio](../../operating-guide/installing-convertigo-studio/) for your operating system.
2. Start Studio and choose an empty folder you can write to as your workspace.
   Complete the [first-start setup](../../operating-guide/installing-convertigo-studio/#configure-convertigo-studio-at-first-startup).
   Allow the Studio to download the project template when you create the project.
3. Keep Studio open. The examples use its built-in server at
   `http://localhost:18080/convertigo`. If Studio chose another port, use the
   address shown in Studio for the embedded server in every command below.

## Make a Sequence

1. Choose **File > New > Project** and select **Convertigo Low Code Back-End project**.
   Click **Next**, enter `HelloApi` as the project name and click **Finish**.
   The new project already contains a connector named `void` and a Sequence named
   `NewSequence`. This guide does not use them: leave them as they are.
2. Right-click `HelloApi` in the **Projects** view. Choose **New > Sequence**,
   select **Generic Sequence** and name it `Hello`. In **Properties**, set
   **Accessibility** to **Private**. The URL Mapper will make the Sequence
   available through the route you choose.
3. Right-click `Hello` and choose **New > Step**. In **JSON steps**, choose
   **Field**. In **Properties**, set **Key** to `message` and **Value** to
   `Hello from Convertigo`, both in **TX** (plain text) mode. Leave **Type** set to
   `string` and **Output** set to `true`.
4. Save the project. This saves the project in the embedded server's workspace.
   You can run `Hello` from the Studio to check the output before adding the route.

## Add a GET route

1. Right-click `HelloApi` and choose **New > URL mapper**. Set **Path prefix**
   to `/hello-api/v1`.
2. Right-click the URL Mapper and choose **New > Mapping**. Select **PathMapping**
   and set **Mapping path** to `/hello`.
3. Right-click the mapping and choose **New > Operation**. Select **GetOperation**.
   Set **Target requestable** to `HelloApi.Hello` and **Output content** to **Json**.
   Leave the Sequence's **Authenticated context required** off for this local exercise.
4. Save the project again.

## Check the response

Run this from a terminal on the same machine:

```sh
curl -i --fail-with-body http://localhost:18080/convertigo/api/hello-api/v1/hello
```

Expect HTTP `200`, a JSON content type and this body (formatting can vary):

```json
{"message":"Hello from Convertigo"}
```

If you get `404`, check the port, the `/convertigo/api` part of the URL and both
path properties. In Studio, check that the project is open and saved.

The server embedded in Studio needs no license for this exercise. On a standalone
server, the license must include the URL Mapper: without it, the call fails and
the engine log contains `No key for the URL Mapper`.

To call this route from JavaScript or the Sequence from an Angular application,
see [Client SDK and HTTP examples](../../reference-manual/convertigo-mbaas-server/convertigo-client-sdk/).
To add variables, status codes, authentication or an OpenAPI definition, see
[Expose a REST API](../backend-developers/#optionally-expose-services-as-restful-services).
