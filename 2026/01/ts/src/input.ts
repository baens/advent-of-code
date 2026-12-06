import { readFile } from "node:fs/promises";
import { resolve } from "node:path";

/** Read a puzzle file (relative to the day's folder) with trailing newline trimmed. */
export async function readInput(file = "input.txt"): Promise<string> {
	const text = await readFile(resolve(import.meta.dirname, "..", file), "utf8");
	return text.trimEnd();
}

/** Split input into lines. */
export function lines(input: string): string[] {
	return input.split("\n");
}
