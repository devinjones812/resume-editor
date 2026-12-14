# resume-editor

Edit your resume with an AI agent in VS Code or Cursor. You write; the agent keeps the formatting right.

- Starts from [Jake's Resume](https://github.com/jakegut/resume), the most common one-column software engineering resume template. Applicant tracking systems read it cleanly.
- Give the agent your current resume as a PDF, a Word file, or text. It moves your content into the template.
- The PDF preview rebuilds after every edit. The agent checks that the resume fits on one page and that no line runs past the margin.
- Cmd+click any word in the PDF to jump to it in the source.
- Your resumes stay in `personal/`, which git ignores, so your details never end up in this repo.

## Quick start

1. Clone this repo and open the folder in VS Code or Cursor.
2. Start Claude Code (or your editor's agent) in the folder and say: **"Set this up and make my resume."**
3. Give it your current resume.

Needs macOS or Linux. Windows works under WSL.

## Setup

These steps are for the agent. You can also run them yourself.

1. Run `scripts/setup.sh`. It installs:
   - [tectonic](https://tectonic-typesetting.github.io), a LaTeX engine that downloads only the packages it needs. It uses Homebrew if tectonic is missing.
   - The LaTeX Workshop extension, for each editor command line it finds (`code`, `cursor`).
   - A one-line change to LaTeX Workshop (`scripts/patch-latex-workshop.py`), so that Cmd+click in the PDF opens the source as a tab next to the PDF instead of in a split.

   It then builds the template once, so the first real build is fast.
2. Ask the user to reload the editor window: Command Palette → **Developer: Reload Window**.
3. Follow "Create a resume from the user's current one" in `AGENTS.md`.

Optional: bind a key to reload the window. In VS Code, open **Preferences: Open Keyboard Shortcuts (JSON)** and add:

```json
{ "key": "cmd+shift+r", "command": "workbench.action.reloadWindow" }
```

## Using it

| To | Do |
| --- | --- |
| Open the PDF preview | Open your `.tex` file and press Cmd+Option+V |
| Jump from the PDF to the source | Cmd+click a word in the PDF |
| Jump from the source to the PDF | Cmd+Option+J in the source |
| Rebuild | Save the file. Agent edits rebuild by themselves. |
| Check the layout | `scripts/build.sh personal/resumes/<name>.tex` |

Keep one `.tex` file per resume version, for example `personal/resumes/swe.tex` and `personal/resumes/ml.tex`. Ask the agent to tailor a copy to a job post.

## Files

```
template/resume.tex     Jake's Resume (never edited per user)
personal/               your files; ignored by git
  resumes/<name>.tex
  build/<name>.pdf
scripts/                setup, build and layout check, editor patch, agent hook
AGENTS.md               rules the agent follows (CLAUDE.md points to it)
.vscode/                LaTeX Workshop settings
.claude/, .cursor/      hooks that rebuild after agent edits
```

To keep version history of your resume, run `git init` inside `personal/` and push it to a **private** repo.

## License

MIT. The template is Jake Gutierrez's [Jake's Resume](https://github.com/jakegut/resume) (MIT), based on [sb2nov/resume](https://github.com/sb2nov/resume) (MIT).
