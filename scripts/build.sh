#!/usr/bin/env bash
# Build one or more resumes and report layout problems.
# Usage: scripts/build.sh personal/resumes/<name>.tex [...]
# Output goes to <resume dir>/../build, the same folder LaTeX Workshop uses.
# Exit 1 if a build fails, a resume is longer than one page, or a line runs past the margin.
set -uo pipefail
export PATH="/opt/homebrew/bin:/usr/local/bin:$PATH"

status=0
for tex in "$@"; do
  dir=$(cd "$(dirname "$tex")" && pwd)
  name=$(basename "$tex" .tex)
  out="$dir/../build"
  mkdir -p "$out"
  if ! log=$(tectonic --synctex --keep-logs --chatter minimal --outdir "$out" "$dir/$name.tex" 2>&1); then
    echo "$name: BUILD FAILED"
    echo "$log" | grep -E "error" | head -5
    status=1
    continue
  fi
  pages=$(grep -oE "\([0-9]+ pages?" "$out/$name.log" | grep -oE "[0-9]+" | head -1)
  overfull=$(grep -c "Overfull \\\\hbox" "$out/$name.log" || true)
  echo "$name: ${pages:-?} page(s), $overfull line(s) past the margin -> $(cd "$out" && pwd)/$name.pdf"
  if [[ "${pages:-0}" != "1" || "$overfull" != "0" ]]; then
    grep -A1 "Overfull \\\\hbox" "$out/$name.log" | grep -v "^--" | head -10
    status=1
  fi
done
exit $status
