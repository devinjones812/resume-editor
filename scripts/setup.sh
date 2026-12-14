#!/usr/bin/env bash
# One-time setup: tectonic (LaTeX engine), LaTeX Workshop (editor extension), the Cmd+click patch,
# and a first build to download LaTeX packages. Safe to run again.
set -euo pipefail
cd "$(dirname "$0")/.."
export PATH="/opt/homebrew/bin:/usr/local/bin:$PATH"

if ! command -v tectonic >/dev/null; then
  if command -v brew >/dev/null; then
    brew install tectonic
  else
    echo "Install tectonic first: https://tectonic-typesetting.github.io/en-US/install.html" >&2
    exit 1
  fi
fi
echo "tectonic: $(command -v tectonic)"

editors=0
for cli in code cursor windsurf; do
  if command -v "$cli" >/dev/null; then
    "$cli" --install-extension james-yu.latex-workshop >/dev/null && echo "LaTeX Workshop installed for: $cli"
    editors=$((editors + 1))
  fi
done
[[ $editors -gt 0 ]] || echo "No editor CLI found. In VS Code or Cursor, install the 'LaTeX Workshop' extension by hand, then run this again."

python3 scripts/patch-latex-workshop.py

mkdir -p personal/resumes
echo "First build (downloads LaTeX packages, can take a minute)..."
scripts/build.sh template/resume.tex
echo "Setup done. Reload the editor window (Developer: Reload Window)."
