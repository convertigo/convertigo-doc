---
title: Convertigo Client SDK and HTTP examples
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

The published `c8osdkjs` 2.2.3 archive is a legacy package. Its declared
CommonJS entry point is missing from the archive. Use the REST example for
plain JavaScript, or the Angular SDK below for an Angular application.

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

## Using FullSync

The Angular SDK uses `fs://` requestables for local database operations. Start
with [the FullSync front-end guide](../../../programming-guide/frontend-developers/#using-fullsync-in-convertigo-front-end)
to set up the server database and its permissions. A locally stored document can
be read offline after it has been replicated to the device.

For a project with an `orders` FullSync connector, use the same initialized
`C8o` instance, after signing in if the connector requires authentication:

```typescript
await sdk.callJson("fs://orders.replicate_pull").async();
const orders = await sdk.callJson("fs://orders.all").async();
console.log(orders);
```

Use `fs://orders.get` to read one document, `fs://orders.post` to write locally,
`fs://orders.view` to query a named view, and `fs://orders.replicate_push` to send
local changes back. See [FullSync architecture](../convertigo-full-sync-architecture/)
and the [Angular SDK API and examples](https://github.com/convertigo/c8osdk-angular)
for local caching, replication progress, live queries and change listeners.
