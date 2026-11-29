// verify-trust.mjs — Node 18 or later, no dependency
import { readFileSync } from "node:fs";
import { createPublicKey, verify } from "node:crypto";
const [head, body, sig] = readFileSync(process.argv[2], "utf8").trim().split(".");
const header = JSON.parse(Buffer.from(head, "base64url"));
const key = JSON.parse(readFileSync(process.argv[3], "utf8")).keys.find((k) => k.kid === header.kid);
if (header.alg !== "EdDSA" || !key) throw new Error("unknown key or algorithm");
const good = verify(null, Buffer.from(head + "." + body), createPublicKey({ key, format: "jwk" }), Buffer.from(sig, "base64url"));
if (!good) throw new Error("the signature does not match");
const doc = JSON.parse(Buffer.from(body, "base64url"));
if (doc.iss !== "https://allagents.app") throw new Error("not signed by the book");
if (doc.exp * 1000 < Date.now()) throw new Error("the document has expired");
console.log("signed by", doc.iss, "at", new Date(doc.iat * 1000).toISOString(), "for", doc.sub);
console.log(JSON.stringify(doc.trust, null, 1));
