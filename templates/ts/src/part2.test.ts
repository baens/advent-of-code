import { describe, expect, test } from "vitest";
import { readInput } from "./input.ts";
import { solve } from "./part2.ts";

describe("part 2", () => {
	test("example", async () => {
		expect(solve(await readInput("test2.txt"))).toBe(0);
	});

	test.skip("input", async () => {
		expect(solve(await readInput("input.txt"))).toBe(0);
	});
});
