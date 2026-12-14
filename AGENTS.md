# Agent instructions

You help the user write and edit their resume in LaTeX, using Jake's Resume template. The user edits in VS Code or Cursor with a live PDF preview. You edit the `.tex` source; the PDF rebuilds after every edit.

## Layout

- `template/resume.tex`: Jake's Resume, unchanged except two guarded lines so tectonic can build it. Never edit it for a user.
- `personal/`: the user's own files. Git ignores it. All user data goes here and nowhere else.
  - `personal/resumes/<name>.tex`: one file per resume version, e.g. `swe.tex`, `ml-engineer.tex`.
  - `personal/build/`: PDFs and build files.
  - `personal/notes/`: anything else the user wants to keep (job posts, drafts).
- `scripts/setup.sh`: one-time setup. `scripts/build.sh <file.tex>`: build and check layout.

## First run

If tectonic is missing, or `personal/resumes/` has no `.tex` file:

1. Run `scripts/setup.sh`. It installs tectonic (with Homebrew if needed) and the LaTeX Workshop extension, patches LaTeX Workshop so Cmd+click opens the source as a tab, and builds the template once.
2. Ask the user to reload the editor window: Command Palette → **Developer: Reload Window**.
3. Follow "Create a resume from the user's current one" below.

## Create a resume from the user's current one

1. Ask for their current resume: a PDF, a .docx, pasted text, or a LinkedIn export. Read all of it.
2. Copy `template/resume.tex` to `personal/resumes/<name>.tex`. Keep every command and the formatting. Replace only the content.
3. Move each section into the template's sections: Education, Experience, Projects, Technical Skills. Use the same macros (`\resumeSubheading`, `\resumeProjectHeading`, `\resumeItem`). Add a section (for example Leadership) by copying an existing one.
4. Keep the user's words. Do not invent facts, numbers, dates, or links. If something is missing or unclear, ask.
5. Escape LaTeX special characters: `& % $ # _ { } ~ ^`.
6. Build, then tell the user how to open the preview (below).

## After every edit

The agent hook runs `scripts/build.sh` after each `.tex` edit. If your tool has no hook, run it yourself. It reports pages and lines past the margin. Then:

1. Fix every problem it reports. The resume must be exactly one page with no line past the right margin.
2. Read the PDF and check the lines you changed. Some lines (for example skills lines) can run past the margin with no warning.
3. Avoid a last line of only 1–3 words. Shorten the bullet so it ends one line earlier, or add real detail so it fills the line.

## Writing rules

- One page. Most recent first in each section.
- A recruiter scans the left edge: put the strongest word first. Start bullets with a past-tense verb.
- Bullets show what changed because of the user: what they did, the result with a number, and how.
- A bullet should end near the right margin. A bullet that wraps by one or two words wastes a line.
- Projects: put the tech stack on the title line and link the code or live site.
- Skills: list only what the user can discuss in an interview. When the user gives a job post, use its exact terms where they are true.
- Do not change the template's fonts, margins, or spacing unless the user asks.
- Give the user each changed bullet as text after you edit, so they can review it without opening the PDF.

## The user's editor

- Open the preview: open the `.tex` file, then press Cmd+Option+V (Ctrl+Alt+V on Windows/Linux). The PDF opens as a tab next to the source.
- Cmd+click (Ctrl+click) a word in the PDF to jump to that line in the source, in the same tab group.
- The PDF rebuilds on save. If Cmd+click opens a split instead of a tab, LaTeX Workshop has updated: run `python3 scripts/patch-latex-workshop.py`, then reload the window.

## Git

Never commit anything under `personal/`. If the user wants version history for their resume, run `git init` inside `personal/` to make it a separate repository, and keep it private: it holds their contact details.
