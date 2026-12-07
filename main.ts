// Writes the competition entry to the output directory, byte for byte.
// The entry lives in line.txt beside this script; this program copies it
// to <output>/entry.txt unchanged, adding no newline and trimming nothing.
// The output is fully deterministic: same input bytes, same output bytes.
import { mkdirSync, readFileSync, writeFileSync } from "node:fs";
import { join } from "node:path";
import { fileURLToPath as toPath } from "node:url";

const scriptDir = toPath(new URL(".", import.meta.url));
const entryText = readFileSync(join(scriptDir, "line.txt"), "utf8");

const destination = process.env.MAKEFUN_OUTPUT_DIR ?? "/output";
mkdirSync(destination, { recursive: true });
const target = join(destination, "entry.txt");
writeFileSync(target, entryText, "utf8");
console.log(`entry.txt written: ${Buffer.byteLength(entryText)} bytes -> ${target}`);
