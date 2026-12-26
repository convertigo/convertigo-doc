---
title: Convertigo Client SDK and HTTP examples
last_updated: 26/12/2026
summary: "Call a Convertigo REST route with JavaScript fetch, call a Sequence with the Angular Client SDK, and find the FullSync API."
sidebar: c8o_sidebar
permalink: /reference-manual/convertigo-mbaas-server/convertigo-client-sdk/
---

Use a mapped REST route from any JavaScript application. If you use Angular and
need direct calls to Convertigo Sequences, Transactions or local FullSync data,
use the Client SDK.

## JavaScript: call a REST route

First complete [Build your first REST API](../../../programming-guide/first-rest-api/).
Keep Studio running and leave the `Hello` Sequence private. The URL Mapper
exposes the GET route at `/convertigo/api/hello-api/v1/hello`.

Save this as `hello.mjs` and run `node hello.mjs` with Node.js 22 or later.
The script uses the built-in `fetch`. If your Studio uses another URL, pass the
server base URL as the first argument, including `/convertigo`.

```javascript
const base = (process.argv[2] ?? "http://localhost:18080/convertigo").replace(/\/+$/, "");
const url = `${base}/api/hello-api/v1/hello`;

try {
  const response = await fetch(url, { headers: { Accept: "application/json" } });
  if (!response.ok) {
    throw new Error(`HTTP ${response.status} from ${url}`);
  }
  const result = await response.json();
  if (typeof result.message !== "string") {
    throw new Error("Expected a JSON message from the Hello API");
  }
  console.log(result.message);
} catch (error) {
  console.error(error.message);
  process.exitCode = 1;
}
```

Expected output:

```text
Hello from Convertigo
```

`fetch` works in the browser too. In browser code, provide the base URL in your
application configuration and show errors in the page. For an application on a
different origin, configure [the Convertigo server's allowed origins](../../../operating-guide/production-deployment-recommendations/#declare-the-public-origins).

Do not use the older `c8osdkjs` npm package in a new project. Use the REST example for
plain JavaScript, or the Angular SDK below for an Angular application.

<a id="installation-guide"></a>
<a id="angular"></a>
<a id="programming-guide"></a>
<a id="initializing-and-creating-a-c8o-instance-for-an-endpoint"></a>
<a id="calling-a-convertigo-requestable"></a>

## Angular: call a Sequence with the Client SDK

The following example uses Angular 21 and `c8osdkangular` 4.0.29. In Studio,
set the `Hello` Sequence's **Accessibility** to **Public** for this local SDK
exercise and save the project. This makes the Sequence callable by name. Keep
it private in an application that uses only the mapped REST route.

From an existing standalone Angular 21 project, install the package:

```sh
npm install c8osdkangular@4.0.29
```

For this exercise, replace `src/main.ts` with the following code, keeping the
`<app-root>` element in `src/index.html`:

```typescript
import { Component, inject, signal } from "@angular/core";
import { provideHttpClient } from "@angular/common/http";
import { bootstrapApplication } from "@angular/platform-browser";
import { C8o, C8oSettings } from "c8osdkangular";

@Component({
  selector: "app-root",
  standalone: true,
  template: `<button type="button" (click)="run()" [disabled]="busy()">Call Hello</button>
             <pre [textContent]="output()"></pre>`,
})
class App {
  private readonly sdk = inject(C8o);
  private ready?: Promise<void>;
  readonly busy = signal(false);
  readonly output = signal("");

  private async initialize() {
    const settings = new C8oSettings()
      .setEndPoint("http://localhost:18080/convertigo/projects/HelloApi")
      .setLogRemote(false);
    await this.sdk.init(settings);
    await this.sdk.finalizeInit();
  }

  async run() {
    this.busy.set(true);
    try {
      await (this.ready ??= this.initialize());
      const result = await this.sdk.callJson(".Hello").async();
      const message = (result as unknown as { message?: unknown }).message;
      if (typeof message !== "string") {
        throw new Error("Expected a JSON message from the Hello Sequence");
      }
      this.output.set(message);
    } catch (error) {
      this.output.set(error instanceof Error ? error.message : String(error));
    } finally {
      this.busy.set(false);
    }
  }
}

bootstrapApplication(App, { providers: [provideHttpClient(), C8o] })
  .catch(console.error);
```

Start the Angular project with `npm start`, open the address it prints and click
**Call Hello**. The page displays `Hello from Convertigo`. If your server uses an
explicit list of allowed origins, add the Angular dev server's origin to it.

<a id="calls-parameters"></a>

### Calls with parameters

Use `.MySequence` to call a Sequence in the SDK endpoint's project.
Use `MyProject.MySequence` to name another project explicitly. For a Transaction,
use `MyProject.MyConnector.MyTransaction` or `.MyConnector.MyTransaction`.
Pass inputs as an object when the Sequence has variables:

```typescript
const result = await sdk.callJsonObject(".GetOrder", { id: "1001" }).async();
```

The [orders example](../../../programming-guide/backend-developers/#example-an-orders-api)
shows how to build `GetOrder`. Direct SDK calls require the Sequence to allow
execution by name with the caller's access rights.

### Using the local cache

The SDK can store a Sequence response on the device. This example asks for a
cached response first and sets its time to live to five minutes:

```typescript
import { C8oLocalCache, Priority } from "c8osdkangular";

const cache = new C8oLocalCache(Priority.LOCAL, 5 * 60 * 1000);
const order = await sdk.callJsonObject(".GetOrder", {
  id: "1001",
  [C8oLocalCache.PARAM]: cache,
}).async();
```

When the device can reach the server, `Priority.SERVER` requests a new response
first. The variable values are part of the cache key.

<a id="advanced-instance-settings"></a>
<a id="handling-failures"></a>
<a id="writing-the-device-logs-to-the-convertigo-server"></a>

### Settings, errors and logs

- **One instance.** Use a single `C8o` instance in the application: each instance has
  its own session on the server, and the license can count the sessions.
- **Settings.** `C8oSettings` also has `setTimeout` (milliseconds, no limit by default),
  `setDefaultDatabaseName` (to write `fs://.all`) and `setFullSyncLocalSuffix` (several
  local copies of the same database).
- **Errors.** With `.async()`, use `try` and `catch`. With `.then()`, end the chain with
  `.fail()`.
- **Logs.** `sdk.log.info("message")` writes to the browser console and to the
  Convertigo server log. `setLogRemote(false)`, used above, keeps the logs on the device.
  On the server, **Devices output logger** in **Config > Logs** sets the level.

<a id="using-the-full-sync"></a>

## Using FullSync

The Angular SDK uses `fs://` requestables for local database operations. Start
with [the FullSync front-end guide](../../../programming-guide/frontend-developers/#using-fullsync-in-convertigo-front-end)
to set up the server database and its permissions. A locally stored document can
be read offline after it has been replicated to the device.

<a id="replicating-full-sync-databases"></a>

### Pull data and read it locally

For a project with an `orders` FullSync connector, use the same initialized
`C8o` instance, after signing in if the connector requires authentication:

```typescript
await sdk.callJson("fs://orders.replicate_pull").async();
const orders = await sdk.callJson("fs://orders.all").async();
console.log(orders);
```

Use `fs://orders.get` to read one document, `fs://orders.post` to write locally,
`fs://orders.delete` to delete one, `fs://orders.view` to query a named view, and
`fs://orders.replicate_push` to send local changes back. `fs://orders.sync` replicates
in both directions, and `fs://orders.reset` empties the local database. Add
`.progress()` to a replication to follow it.

<a id="full-sync-fs_live-request"></a>
<a id="full-sync-change-listener"></a>

### Keep a list up to date

With `C8o.FS_LIVE` and an identifier, the `then()` callback runs again after each change of
the local database, local or replicated:

```typescript
sdk.callJson("fs://orders.all", C8o.FS_LIVE, "orders-list")
  .then((orders) => { console.log(orders); return null!; })
  .fail((error: Error) => { console.error(error); return null!; });

// When the view closes:
sdk.cancelLive("orders-list");
```

To receive the changes themselves, use `addFullSyncChangeListener`.

## API reference

See [FullSync architecture](../convertigo-full-sync-architecture/) and the
[Angular SDK API and examples](https://github.com/convertigo/c8osdk-angular) for
additional settings, replication progress and FullSync change listeners.
