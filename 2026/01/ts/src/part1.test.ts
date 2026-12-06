import { describe, expect, test } from "vitest";
import { readInput } from "./input.ts";
import { solve } from "./part1.ts";

const testData = `
57
57
55
57
76
78
57
45
43
78
43
76
43
78
57
45
57
76
43
43
76
`;


describe("part 1", () => {
	test("exampleData", async () => {
		expect(solve(testData)).toBe(186276)
	});
});
