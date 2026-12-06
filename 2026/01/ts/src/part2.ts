import { lines } from "./input.ts";

export function solve(input: string): number {
	const rows = lines(input);

	const items:Record<string,number> = {};

	for(const row of rows) {
		const cleanedRow = row.trim();

		if(cleanedRow == "") continue;

		let count = items[cleanedRow] ?? 0;

		count += 1;

		items[cleanedRow] = count;
	}

	const bottom3 = Object.keys(items)
		.sort((a,b)=>items[a] - items[b])
		.slice(0,3)

	return bottom3.reduce((prev,current)=>prev*Number(current),1)
}
