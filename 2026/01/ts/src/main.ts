import { readInput } from "./input.ts";
import { solve as part1 } from "./part1.ts";
import { solve as part2 } from "./part2.ts";

// Usage: node src/main.ts [1|2] [file]   (defaults: both parts, input.txt)
const [which, file = "input.txt"] = process.argv.slice(2);
const input = await readInput(file);

for (const [n, solve] of [
	[1, part1],
	[2, part2],
] as const) {
	if (which && which !== String(n)) continue;
	const start = performance.now();
	const answer = solve(input);
	const ms = (performance.now() - start).toFixed(1);
	console.log(`part ${n}: ${answer}  (${ms}ms)`);
}
