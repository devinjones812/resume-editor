# resume-editor

Edit your resume with an AI agent, in LaTeX, with a live PDF preview.

Resumes in Word or Google Docs drift: spacing, fonts, and alignment change a little with each edit. LaTeX is code, so the formatting stays the same and only the content changes. AI agents write code well, so you can ask for changes, see the PDF update, and iterate fast. The agent also checks that the resume is one page and no line runs past the margin.

It uses [Jake's Resume](https://github.com/jakegut/resume), a common one-column template that applicant tracking systems read cleanly.

## Start

1. Clone this repo and open it in VS Code or Cursor.
2. Start Claude Code (or your editor's agent) and say: **"Set this up and make my resume."**
3. Give it your current resume: a PDF, a Word file, or text.

Needs macOS or Linux. Windows works under WSL.

Open the preview: open your `.tex` file and press Cmd+Option+V. Cmd+click a word in the PDF to jump to the source.

Your resumes go in `personal/`, which git ignores. To keep their history, run `git init` inside `personal/` and push to a **private** repo.

## License

MIT. The template is Jake Gutierrez's [Jake's Resume](https://github.com/jakegut/resume) (MIT), based on [sb2nov/resume](https://github.com/sb2nov/resume) (MIT).
