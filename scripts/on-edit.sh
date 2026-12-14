#!/usr/bin/env bash
# Agent hook (Claude Code PostToolUse, Cursor afterFileEdit): rebuild after an agent edits a .tex file.
# Reads the hook's JSON on stdin. If the edited file is a shared file with no \documentclass
# (e.g. a preamble), it rebuilds every resume in the same folder.
# Exit 2 sends the build report back to Claude Code when there is a layout problem.
cd "$(dirname "$0")/.." || exit 0
file=$(python3 -c 'import json,sys; d=json.load(sys.stdin); print((d.get("tool_input") or {}).get("file_path") or d.get("file_path") or "")')
[[ "$file" == *.tex ]] || exit 0

if grep -q '\\documentclass' "$file"; then
  targets=("$file")
else
  targets=()
  for t in "$(dirname "$file")"/*.tex; do
    grep -q '\\documentclass' "$t" && targets+=("$t")
  done
fi
[[ ${#targets[@]} -gt 0 ]] || exit 0

if ! report=$(scripts/build.sh "${targets[@]}"); then
  echo "$report" >&2
  exit 2
fi
echo "$report"
