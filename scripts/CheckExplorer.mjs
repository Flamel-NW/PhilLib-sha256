// Run after lake env lean scripts/Index.lean. No downloaded dependencies.
import assert from "node:assert/strict";
import { readFileSync } from "node:fs";
import { runInNewContext } from "node:vm";

const read = file => readFileSync(new URL("../docs/" + file, import.meta.url), "utf8").replaceAll("\r\n", "\n");
const html = read("Explorer.html");
const data = html.match(/<script id="data" type="application\/json">([\s\S]*?)<\/script>/)[1];
const { rows, glossary } = JSON.parse(data);
const names = new Set(rows.map(row => row.name));
const kinds = new Map(glossary);
const entries = file => new Map([...read(file).matchAll(/^### \[\x60([^\x60]+)\x60\]\(([^)]+)\)/gm)]
  .map(match => [match[1], match[2]]));
const comparisons = entries("Comparisons.md");
const theorems = entries("Theorems.md");

assert.ok(rows.length > 0);
assert.equal(rows.length, names.size);
assert.equal(comparisons.size, names.size);
const sources = new Map();
for (const [name, url] of theorems) {
  const [path, position] = url.split("#L");
  assert.match(path, /^\.\.\/PhilLib\/[\w/]+\.lean$/);
  if (!sources.has(path)) sources.set(path, read(path).split("\n"));
  const line = sources.get(path)[Number(position) - 1];
  assert.match(line, /\b(theorem|lemma) /, name);
  assert.ok(line.includes(name.split(".").at(-1)), name);
}
for (const row of rows) {
  assert.equal(theorems.get(row.name), row.url);
  assert.equal(comparisons.get(row.name), row.url);
  assert.ok(kinds.has(row.kind) && row.doc && row.area && row.deps, row.name);
  assert.ok(row.sig.includes("PhilLib.Comparison." + row.kind), row.name);
  const [path, position] = row.url.split("#L");
  const first = Number(position) - 1;
  const lines = row.proof.split("\n");
  assert.ok(row.proof.includes(":="), row.name);
  assert.deepEqual(sources.get(path).slice(first, first + lines.length), lines, row.name);
}

// Exercise the same event handlers as the offline page, without a browser.
class Element {
  constructor(tag) {
    this.tag = tag;
    this.children = [];
    this.dataset = {};
    this.events = {};
    this.value = "";
  }
  add(entry) { this.children.push(entry); }
  appendChild(child) { this.children.push(child); }
  replaceChildren() { this.children = []; }
  addEventListener(type, fn) { this.events[type] = fn; }
  focus() { this.focused = true; }
}
const dom = Object.fromEntries([...html.matchAll(/\bid="(\w+)"/g)].map(([, id]) => [id, new Element(id)]));
dom.data.textContent = data;
class Option {
  constructor(label, value) { this.label = label; this.value = value; }
}
const document = { getElementById: id => dom[id], createElement: tag => new Element(tag) };
runInNewContext(html.match(/<script>([\s\S]*?)<\/script>/)[1], { document, Option }, { timeout: 5000 });
const count = () => dom.results.children.filter(node => node.tag === "details").length;
assert.equal(count(), rows.length);
for (const { value } of dom.kind.children) {
  dom.kind.value = value;
  dom.kind.events.change();
  assert.equal(count(), rows.filter(r => r.kind === value).length);
  assert.equal(dom.hint.textContent, kinds.get(value));
}
const chosen = rows.find(r => r.name.endsWith(".scope_independent"));
dom.kind.value = chosen.kind;
dom.area.value = chosen.area;
dom.area.events.change();
dom.search.value = "  independent  SCOPE  ";
dom.search.events.input();
assert.equal(count(), 1);
const section = dom.results.children[0].children[1];
assert.equal(section.children[1].textContent, chosen.sig);
assert.equal(section.children[2].children[1].href, chosen.url);
assert.equal(section.children[3].children[1].textContent, chosen.proof);
assert.equal(section.children[4].children[1].textContent, chosen.explicitSig);
assert.equal(section.children[2].children[2].href, 'Graph.html#'+chosen.name);
assert.ok(section.children[0].textContent.includes(chosen.carrier));
dom.search.value = "no_such_theorem";
dom.search.events.input();
assert.equal(count(), 0);
assert.match(dom.results.children[0].textContent, /No results/);
dom.reset.events.click();
assert.equal(count(), rows.length);
assert.ok(dom.search.focused);
console.log("Checked %d proof links, %d offline comparisons and explorer filters.", theorems.size, rows.length);
