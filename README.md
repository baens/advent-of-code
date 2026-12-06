# advent-of-code

## Setting up a day

```sh
mise run new      # scaffold <year>/<day>/<lang> from templates/, download data.txt, create an empty test.txt
```

It asks for the year and day (defaulting to today) unless you pass `-y` / `-d`.

Paste the puzzle's example into `test.txt`, then set `EXAMPLE_ANSWER` in
`src/part1.test.ts` / `src/part2.test.ts`. Once an answer is accepted, set `ANSWER`
too so the `data` test guards it while you refactor.

## AoC session cookie

Downloading `data.txt` requires you to be logged in, so the
task needs your adventofcode.com `session` cookie.

1. Log in at <https://adventofcode.com>.
2. Open your browser's dev tools and find the cookies for `adventofcode.com`
   (Chrome: **Application → Cookies**, Firefox: **Storage → Cookies**).
3. Copy the value of the `session` cookie (a long hex string).
4. Save it in one of these places:

   **File (recommended):** the tasks read `~/.config/aoc/session` by default.

   ```sh
   mkdir -p ~/.config/aoc
   printf '%s' 'PASTE_COOKIE_HERE' > ~/.config/aoc/session
   chmod 600 ~/.config/aoc/session
   ```

   Set `AOC_SESSION_FILE` to read it from a different path.

   **Environment variable:** `AOC_SESSION` takes precedence over the file.

   ```sh
   export AOC_SESSION='PASTE_COOKIE_HERE'
   ```

The cookie lasts about a month. If downloads start failing with a puzzle that's
already unlocked, log in again and replace it. Keep it out of git: it gives full
access to your AoC account.
