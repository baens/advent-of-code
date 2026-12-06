# Shared helpers for the mise tasks in .mise/tasks. Source this; don't run it.

# Sets default_year / default_day. Puzzles unlock at midnight US Eastern, so
# "today" is judged in that timezone.
aoc_default_date() {
  local now_year now_month now_day
  read -r now_year now_month now_day < <(TZ=America/New_York date '+%Y %-m %-d')
  if (( now_month == 12 )); then
    default_year=$now_year
    default_day=$(( now_day > 25 ? 25 : now_day ))
  else
    default_year=$((now_year - 1))
    default_day=1
  fi
}

# Prompts for (if unset) and validates $year / $day; sets day (unpadded) and day_padded.
aoc_resolve_date() {
  aoc_default_date
  if [[ -z "$year" ]]; then
    read -r -p "Year [$default_year]: " year
    year="${year:-$default_year}"
  fi
  if [[ -z "$day" ]]; then
    read -r -p "Day [$default_day]: " day
    day="${day:-$default_day}"
  fi
  [[ "$year" =~ ^[0-9]{4}$ ]] || { echo "Invalid year: $year" >&2; exit 1; }
  [[ "$day" =~ ^[0-9]{1,2}$ ]] && (( 10#$day >= 1 && 10#$day <= 25 )) || { echo "Invalid day: $day" >&2; exit 1; }
  day=$((10#$day))
  day_padded=$(printf '%02d' "$day")
}

# Sets $lang from the subdirectories of $1, prompting when there's more than one.
# $2 describes them for messages (e.g. "template").
aoc_pick_lang() {
  local dir="$1" what="$2" choice
  local -a langs
  mapfile -t langs < <(find "$dir" -mindepth 1 -maxdepth 1 -type d -printf '%f\n' 2>/dev/null | sort)
  (( ${#langs[@]} > 0 )) || { echo "No ${what}s found in $dir" >&2; exit 1; }
  if [[ -z "$lang" ]]; then
    if (( ${#langs[@]} == 1 )); then
      lang="${langs[0]}"
      echo "Using only available $what: $lang"
    else
      echo "Available ${what}s:"
      PS3="Language: "
      select choice in "${langs[@]}"; do
        [[ -n "$choice" ]] && { lang="$choice"; break; }
        echo "Pick a number from the list."
      done
    fi
  fi
  [[ -d "$dir/$lang" ]] || { echo "No $what named '$lang' (have: ${langs[*]})" >&2; exit 1; }
}

# Sets base_url / session / session_file for $year and $day and defines curl_aoc.
aoc_init_http() {
  base_url="https://adventofcode.com/$year/day/$day"
  user_agent="${AOC_USER_AGENT:-advent-of-code-day-setup (mise task; curl)}"
  session="${AOC_SESSION:-}"
  session_file="${AOC_SESSION_FILE:-$HOME/.config/aoc/session}"
  if [[ -z "$session" && -f "$session_file" ]]; then
    session="$(tr -d '[:space:]' < "$session_file")"
  fi
}

curl_aoc() {
  local args=(-fsSL -A "$user_agent")
  [[ -n "$session" ]] && args+=(-H "Cookie: session=$session")
  curl "${args[@]}" "$@"
}

# Prints the first <pre><code> block of part $1's description; reads the puzzle
# page on stdin. Exit 2 = that part isn't visible yet, 1 = no code block in it.
extract_example() {
  python3 -I -c '
import html, re, sys
part = int(sys.argv[1])
articles = re.findall(r"<article class=\"day-desc\">(.*?)</article>", sys.stdin.read(), re.S)
if len(articles) < part:
    sys.exit(2)
m = re.search(r"<pre><code>(.*?)</code></pre>", articles[part - 1], re.S)
if not m:
    sys.exit(1)
sys.stdout.write(html.unescape(re.sub(r"<[^>]+>", "", m.group(1))))
' "$1"
}
