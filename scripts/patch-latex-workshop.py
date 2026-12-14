#!/usr/bin/env python3
"""Make Cmd+click in the PDF open the .tex source as a tab in the PDF's own group, not a new split.

LaTeX Workshop has no setting for this, so this edits one line of its installed code.
Safe to run more than once. Run it again after LaTeX Workshop updates, then reload the editor window.
"""

import glob
import os
import shutil

OLD_COLUMN = "const viewColumn = tab?.group.viewColumn ?? getViewColumnOfVisibleTextEditor() ?? vscode.ViewColumn.Beside;"
NEW_COLUMN = "const viewColumn = vscode.ViewColumn.Active;"
OLD_SHOW = "await vscode.window.showTextDocument(doc, viewColumn);"
NEW_SHOW = "await vscode.window.showTextDocument(doc, { viewColumn, preview: false });"

roots = ["~/.vscode/extensions", "~/.vscode-insiders/extensions", "~/.cursor/extensions", "~/.windsurf/extensions"]
found = False
for root in roots:
    versions = sorted(glob.glob(os.path.expanduser(f"{root}/james-yu.latex-workshop-*")))
    if not versions:
        continue
    found = True
    path = os.path.join(versions[-1], "out/src/locate/synctex.js")
    src = open(path).read()
    if NEW_COLUMN in src and NEW_SHOW in src:
        print(f"already patched: {path}")
        continue
    if OLD_COLUMN not in src or OLD_SHOW not in src:
        print(f"SKIPPED, code changed in this LaTeX Workshop version: {path}")
        continue
    if not os.path.exists(path + ".orig"):
        shutil.copy(path, path + ".orig")
    open(path, "w").write(src.replace(OLD_COLUMN, NEW_COLUMN).replace(OLD_SHOW, NEW_SHOW))
    print(f"patched: {path}")

if not found:
    print("LaTeX Workshop is not installed. Run scripts/setup.sh first.")
