import { describe, expect, test } from "vitest";
import { readInput } from "./input.ts";
import { solve } from "./part1.ts";

describe("part 1", () => {
	test("example", async () => {
		expect(solve(await readInput("test1.txt"))).toBe(0);
	});

	test.skip("input", async () => {
		expect(solve(await readInput("input.txt"))).toBe(0);
	});
});
