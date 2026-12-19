#!/bin/bash
# Usage: Setup/SetupDay.sh <day_number>
#
# Creates Scratchpad_dayNN.fsx, Input/TestDayNN.txt and Input/DayNN.txt.
# If AOC_SESSION (your adventofcode.com "session" cookie value) is set, the
# puzzle input is downloaded into Input/DayNN.txt. Keep the cookie out of the repo,
# e.g. export it from your shell profile.
# Optional: AOC_YEAR (default 2026), AOC_USER_AGENT (default: generic client name).

set -u

# Always work from the project root (parent of this Setup directory)
setup_dir="$(cd "$(dirname "$0")" && pwd)"
cd "$setup_dir/.." || exit 1

if [[ $# -ne 1 || ! $1 =~ ^[0-9]+$ ]]; then
  echo "Usage: $0 <day_number>"
  exit 1
fi

# Force base 10 so 08 and 09 are not read as octal
day=$((10#$1))
if (( day < 1 || day > 25 )); then
  echo "Day must be between 1 and 25."
  exit 1
fi
x=$(printf "%02d" "$day")
year="${AOC_YEAR:-2026}"

input_dir="Input"
test_file="${input_dir}/TestDay${x}.txt"
day_file="${input_dir}/Day${x}.txt"
scratchpad_src="Setup/Scratchpad_day00.fsx"
scratchpad_dest="Scratchpad_day${x}.fsx"

if [ -e "$test_file" ] || [ -e "$day_file" ] || [ -e "$scratchpad_dest" ]; then
  echo "Warning: One or more files already exist. No action taken."
  exit 1
fi

mkdir -p "$input_dir"
touch "$test_file"
sed "s/__DAY__/$day/g" "$scratchpad_src" > "$scratchpad_dest"

if [ -n "${AOC_SESSION:-}" ]; then
  ua="${AOC_USER_AGENT:-aoc-setup-script (personal use)}"
  if curl -sf -b "session=${AOC_SESSION}" -A "$ua" \
      "https://adventofcode.com/${year}/day/${day}/input" -o "$day_file"; then
    echo "Downloaded input for ${year} day ${day} ($(wc -l < "$day_file" | tr -d ' ') lines)."
  else
    rm -f "$day_file"
    touch "$day_file"
    echo "Warning: download failed (puzzle not unlocked yet, or session cookie expired). Created empty $day_file."
  fi
else
  touch "$day_file"
  echo "AOC_SESSION not set - created empty $day_file. Paste your input there."
fi

echo "Created $scratchpad_dest and $test_file (paste the example input there)."
