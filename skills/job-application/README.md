# Job Application Kit (Claude Code skill)

Tailor a resume and cover letter to any job posting, with an honest fit analysis,
positioning advice, salary guidance, and help answering application forms.

## Install

Copy the whole `job-application/` folder into either:
- `~/.claude/skills/` — personal, available in every project
- `<repo>/.claude/skills/` — shared with a team via the repo

Requires **tectonic** for PDF compilation:
```bash
brew install tectonic        # macOS
# or see https://tectonic-typesetting.github.io
```

## First-time setup

1. Make a workspace folder (anywhere), e.g. `~/job-hunt`.
2. Copy `templates/profile.example.md` to `~/job-hunt/profile.md` and fill it in.
   This is your single source of truth — the skill only uses facts written there.

## Use

From your workspace, ask Claude things like:
- "Here's a job posting: <paste>. How well do I match, and tailor my resume."
- "Generate a cover letter for that role."
- "What should I ask for salary?"
- "Help me answer this application form."
- "Give me a LinkedIn tagline for this role."

The skill will:
1. Read your `profile.md` (or help you create it).
2. Analyze fit → write `applications/<date>_Company_Role/notes.md` (match map, gaps, positioning).
3. Build a tailored resume → `resume/variants/<angle>.pdf` (one reusable variant per angle).
4. Optionally write a cover letter and suggest LinkedIn / form / salary answers.

## What's in here

| File | Purpose |
|------|---------|
| `SKILL.md` | The instructions Claude follows |
| `templates/profile.example.md` | Master profile to copy + fill once |
| `templates/resume.tex` | Self-contained resume variant template |
| `templates/cover-letter.tex` | Cover letter template |
| `templates/notes.md` | Fit-analysis / application-tracking template |
| `templates/linkedin.md` | LinkedIn tagline + update template |
| `build.sh` | Compiles a cover letter to PDF |

Carries no personal data — every user fills their own `profile.md`.
