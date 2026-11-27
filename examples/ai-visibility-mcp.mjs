// Lynx · AI visibility over MCP — the tool check_ai_visibility on the directory's MCP server (streamable HTTP).
// Node.js 18+, no dependencies:  node ai-visibility-mcp.mjs <slug>
// In an MCP client instead: { "mcpServers": { "allagents": { "url": "https://allagents.app/mcp" } } }
const base = process.env.ALLAGENTS || "https://allagents.app";
const slug = process.argv[2] || "allagents";
const r = await fetch(`${base}/mcp`, {
  method: "POST",
  headers: { "content-type": "application/json", accept: "application/json, text/event-stream", "mcp-protocol-version": "2025-06-18" },
  body: JSON.stringify({ jsonrpc: "2.0", id: 1, method: "tools/call", params: { name: "check_ai_visibility", arguments: { slug } } }),
});
const text = await r.text();
const data = text.trimStart().startsWith("{") ? text : (text.split("\n").find((l) => l.startsWith("data:")) || "data:{}").slice(5);
const json = JSON.parse(data);
const res = json.result || {};
console.log((res.content || []).map((c) => c.text).join("\n")); // the answer in words
console.log(JSON.stringify(res.structuredContent || json.error || null, null, 2)); // cited, rank, question, checked_at, other_domains_cited…
