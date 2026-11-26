import { bindings, defineConfig } from "cf/config";

import * as entrypoint from "./src/index.ts" with { type: "cf-worker" };

export default defineConfig({
  worker: {
    compatibilityDate: "2026-11-26",
    entrypoint,
    env: {
      DB: bindings.d1({ id: "00000000-0000-4000-8000-000000000001", name: "swift-d1-lite-local" }),
    },
    name: "swift-d1-lite-worker",
  },
});
