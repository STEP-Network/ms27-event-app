#!/usr/bin/env node
/**
 * Extract the prototype's data constants into JSON fixtures.
 *
 * Reads prototype/ms27-app-prototype.html (never writes to it), evaluates its
 * <script> in an isolated `node:vm` context with inert DOM stubs (no network,
 * no filesystem, timers are no-ops), then serialises the data constants to
 * app/assets/mock/<name>.json plus one combined app/assets/mock/prototype.json.
 *
 * Run from the repo root: node tools/import_prototype_data.mjs
 */
import { readFileSync, writeFileSync, mkdirSync } from "node:fs"
import { dirname, join, resolve } from "node:path"
import { fileURLToPath } from "node:url"
import vm from "node:vm"

const ROOT = resolve(dirname(fileURLToPath(import.meta.url)), "..")
const PROTOTYPE = join(ROOT, "prototype", "ms27-app-prototype.html")
const OUT = join(ROOT, "app", "assets", "mock")

const NAMES = [
  "CLOCKS", "TRACKS", "INTERESTS", "S", "P", "GROUPS", "SLOTS", "LOCS", "PROMO", "WORK", "RTAGS",
  "KIT", "GRADS", "ACC",
]

const html = readFileSync(PROTOTYPE, "utf8")
const scripts = [...html.matchAll(/<script(?![^>]*\bsrc=)[^>]*>([\s\S]*?)<\/script>/g)].map((m) => m[1])
if (scripts.length === 0) throw new Error("no inline <script> found in prototype")
const source = scripts.join("\n;\n")

// Inert "anything" object: every property is itself, every call returns itself.
// Lets the prototype's boot code (DOM lookups, listeners, render) run without effect.
const inert = new Proxy(function () {}, {
  get: (_t, key) => {
    if (key === Symbol.toPrimitive) return () => ""
    if (key === "toString" || key === "valueOf") return () => ""
    if (key === "length") return 0
    if (key === "matches") return false
    return inert
  },
  set: () => true,
  apply: () => inert,
  construct: () => inert,
  has: () => true,
})

const storage = new Map()
const sandbox = {
  console: { log() {}, warn() {}, error() {} },
  document: inert,
  window: undefined,
  navigator: { vibrate() {}, clipboard: inert },
  history: { pushState() {}, back() {}, go() {}, replaceState() {}, state: null },
  localStorage: {
    getItem: (k) => (storage.has(k) ? storage.get(k) : null),
    setItem: (k, v) => storage.set(k, String(v)),
    removeItem: (k) => storage.delete(k),
  },
  matchMedia: () => ({ matches: false, addEventListener() {}, addListener() {} }),
  setTimeout: () => 0,
  clearTimeout() {},
  setInterval: () => 0,
  clearInterval() {},
  requestAnimationFrame: () => 0,
  addEventListener() {},
  removeEventListener() {},
  Image: function () { return inert },
  FileReader: function () { return inert },
  Blob: function () { return inert },
  URL: { createObjectURL: () => "", revokeObjectURL() {} },
  confirm: () => false,
  alert() {},
  fetch: () => Promise.reject(new Error("network disabled")),
  __out: {},
}
sandbox.window = sandbox
sandbox.globalThis = sandbox
sandbox.self = sandbox

const exporter = `\n;__out = { ${NAMES.map((n) => `${n}: typeof ${n} === "undefined" ? undefined : ${n}`).join(", ")} };`
const context = vm.createContext(sandbox)
try {
  vm.runInContext(source + exporter, context, { filename: "ms27-prototype.js", timeout: 5000 })
} catch (err) {
  // Boot code may throw after the data constants are declared; try the export alone.
  console.warn(`prototype script threw (${err.message}); retrying export only`)
  vm.runInContext(exporter, context, { timeout: 1000 })
}

const out = sandbox.__out
const missing = NAMES.filter((n) => out[n] === undefined)
if (missing.length) throw new Error(`could not extract: ${missing.join(", ")}`)

mkdirSync(OUT, { recursive: true })
const combined = {}
for (const name of NAMES) {
  const value = JSON.parse(JSON.stringify(out[name]))
  combined[name] = value
  const file = join(OUT, `${name.toLowerCase()}.json`)
  writeFileSync(file, JSON.stringify(value, null, 2) + "\n")
  const size = Array.isArray(value) ? `${value.length} items` : typeof value === "object" ? `${Object.keys(value).length} keys` : typeof value
  console.log(`  ${file.replace(ROOT + "/", "")}  ${size}`)
}
writeFileSync(join(OUT, "prototype.json"), JSON.stringify(combined, null, 2) + "\n")
console.log(`done: ${NAMES.length} constants -> ${OUT.replace(ROOT + "/", "")}`)
