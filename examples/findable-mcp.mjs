// Lynx · Is my agent findable? over MCP — the tool check_findability on the directory's MCP server (streamable HTTP).
// Node.js 18+, no dependencies:  node findable-mcp.mjs <slug>      or      node findable-mcp.mjs https://your-host/mcp
// In an MCP client instead: { "mcpServers": { "allagents": { "url": "https://allagents.app/mcp" } } }
const base = process.env.ALLAGENTS || "https://allagents.app";
const arg = process.argv[2] || "allagents";
const args = /^https?:\/\//i.test(arg) ? { url: arg } : { slug: arg };
const r = await fetch(`${base}/mcp`, {
  method: "POST",
  headers: { "content-type": "application/json", accept: "application/json, text/event-stream", "mcp-protocol-version": "2025-06-18" },
  body: JSON.stringify({ jsonrpc: "2.0", id: 1, method: "tools/call", params: { name: "check_findability", arguments: args } }),
});
const text = await r.text();
const data = text.trimStart().startsWith("{") ? text : (text.split("\n").find((l) => l.startsWith("data:")) || "data:{}").slice(5);
const json = JSON.parse(data);
const res = json.result || {};
console.log((res.content || []).map((c) => c.text).join("\n")); // the report in words, with the next steps
console.log(JSON.stringify(res.structuredContent || json.error || null, null, 2)); // listed, doors, found_by_search, card_completeness, cited_by_ais, next_steps…
