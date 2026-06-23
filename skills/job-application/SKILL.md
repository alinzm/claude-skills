---
name: job-application
description: Tailor a resume and cover letter to a specific job posting and give an honest fit analysis with positioning, gaps, salary guidance, and application-form answers. Use whenever someone shares a job description and wants to apply, asks to tailor or generate a resume/cover letter for a role, wants a match/fit assessment against a posting, or needs help answering an application form.
---

# Job Application Kit

Turn a person's background plus a job posting into: (1) an honest fit analysis, (2) a tailored resume PDF, (3) an optional cover letter, and (4) practical application suggestions (LinkedIn, form answers, salary). Built to be reused across many roles, with one self-contained resume "variant" per positioning angle and one dated folder per application.

## Golden rules

- **Never fabricate.** Only use facts present in the candidate's profile or supplied by them. If a job needs something they lack, surface it as a gap, do not invent it. This is non-negotiable: invented experience gets people rejected or fired.
- **Be honest about fit.** Give a real match percentage and name the real gaps. A candidate who knows their weak spots interviews better than one fed false confidence.
- **Tailor, don't template-spam.** Reframe real experience toward what the posting actually rewards. Front-load the posting's own keywords (for ATS) but only where they're true.
- **One page is ideal; two is fine** for senior people with 10+ years. Never pad.
- **Match the candidate's writing voice** if their profile states one (e.g. no em dashes, no buzzwords). Otherwise keep prose plain and concrete.

## Directory layout

The skill works inside a workspace folder (default: the current directory, or a `job-hunt/` folder if one exists). Structure:

```
<workspace>/
  profile.md                         # the candidate's master facts (filled once)
  resume/variants/<angle>.tex        # one self-contained resume per positioning angle
  applications/YYYY-MM-DD_Company_Role/
    notes.md                         # fit map, gaps, positioning, form answers, salary
    cover-letter.tex                 # optional
    *.pdf                            # compiled outputs
```

Reusable templates live next to this skill in `templates/`. Copy them into the workspace; never edit the originals.

## Workflow

### 1. Load or create the profile

Look for `profile.md` in the workspace. If it exists, read it — it holds the candidate's roles, achievements (with metrics), skills, education, links, and voice preferences.

If it does **not** exist, create one: copy `templates/profile.example.md` to `<workspace>/profile.md` and fill it from whatever the candidate gives you (an existing resume, LinkedIn export, or a short interview — ask 4-6 focused questions if needed). Confirm it with them before generating anything. The profile is the single source of truth; everything downstream draws only from it.

### 2. Read the job posting

Take the posting the candidate pastes (or fetch a URL with WebFetch if given one). Extract:
- Hard requirements (must-haves) vs. nice-to-haves / "strong signals"
- Seniority, location/remote rules, salary band if stated, deadline
- The keywords an ATS will scan for
- The company's framing/mission language (use it in the cover letter and motivation answers)

### 3. Produce the fit analysis (always do this first)

Write `applications/YYYY-MM-DD_Company_Role/notes.md` from `templates/notes.md`. It contains:
- **Match map table:** each requirement → the candidate's specific proof point → strength (✅ / ⚠️ / ❌)
- **Overall match %** and a one-line verdict (apply / stretch / skip)
- **Honest gaps** with how to address each in interview
- **Positioning strategy:** what to lead with, which angle to use
- Stated salary band and deadline if present

Use today's date (check the environment) for the folder name. Convert relative dates to absolute.

### 4. Generate the tailored resume

- Pick the positioning **angle** (e.g. `growth`, `technical`, `product-owner`, `ai-pm`). Reuse an existing `resume/variants/<angle>.tex` if one fits; otherwise create a new one by copying `templates/resume.tex`.
- Each variant is **self-contained** (does not `\input` a shared base) so angles can diverge freely. Name it by the angle, not the company, so it's reusable.
- Fill header/contact/education from `profile.md`. Reframe each role's bullets toward this posting.
- **Every bullet uses the XYZ pattern:** "Accomplished X, measured by Y, by doing Z." Lead with the metric where there is one.
- Front-load the posting's true keywords in the Profile line and the Skills table.
- Compile: `cd resume/variants && tectonic <angle>.tex` (see Build below). Read the resulting PDF to confirm it renders and fits.

### 5. Cover letter (only if asked)

Copy `templates/cover-letter.tex` into the application folder, fill the four header variables and the body. Open on the company's mission/framing language, connect the candidate's strongest 2-3 proof points, close on why this role specifically. Compile with `./build.sh applications/YYYY-MM-DD_Company_Role` or `cd <folder> && tectonic cover-letter.tex`.

### 6. Suggestions (offer these)

Depending on what the candidate needs:
- **LinkedIn tagline** in pipe format: `Role | Skill | Skill | Skill | Proof point | Flourish`. Front-load keywords (headline truncates ~120 chars in search).
- **Application-form answers:** map each multiple-choice question to the best honest option; draft free-text answers in the candidate's voice (motivation, "tell us about a project", etc.). Flag any required uploads (portfolio, screenshots).
- **Salary guidance:** benchmark the role+location+seniority against market, recommend an anchor number and a defensible range, and note when equity/level is negotiable. Use WebSearch for current local benchmarks when unsure. Fix obvious input errors (e.g. a salary field reading "12000" when "120000" was meant).

Log final answers into the application's `notes.md` so the candidate has a record.

## Build

Requires `tectonic` (`brew install tectonic` on macOS). It bundles fonts and packages, so no full TeX install is needed. The templates use system fonts (Palatino / Helvetica Neue) with safe fallbacks; if a font is missing, swap `\setmainfont`/`\setsansfont` for `Latin Modern Roman`/`Latin Modern Sans`.

After compiling, always Read the PDF to verify it renders, fits the page budget, and has no missing-glyph gaps (avoid raw Unicode arrows in Palatino — use `$\rightarrow$` in math mode or "to").

## Sharing this skill

The whole `job-application/` folder is self-contained and portable. To share: copy it into someone's `~/.claude/skills/` (personal) or a project's `.claude/skills/` (team). It carries no personal data — each user fills their own `profile.md`.
