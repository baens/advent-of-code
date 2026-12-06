import { describe, expect, test } from "vitest";
import { readInput } from "./input.ts";
import { solve } from "./part2.ts";

// Expected answer for the example pasted into test.txt.
const EXAMPLE_ANSWER = 0;
// Your accepted answer for data.txt; fill it in to keep it from regressing.
const ANSWER: number | undefined = undefined;

describe("part 2", () => {
	test("example", async () => {
		expect(solve(await readInput("test.txt"))).toBe(EXAMPLE_ANSWER);
	});

	test.skipIf(ANSWER === undefined)("data", async () => {
		expect(solve(await readInput("data.txt"))).toBe(ANSWER);
	});
});
