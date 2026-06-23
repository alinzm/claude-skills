# Claude Skills

A collection of shareable [Claude Code](https://claude.com/claude-code) skills. Each skill lives in
`skills/<name>/` and is self-contained — copy or symlink the ones you want into your
`~/.claude/skills/` (personal) or a repo's `.claude/skills/` (team).

## Skills

| Skill | What it does |
|-------|--------------|
| [`job-application`](skills/job-application) | Tailor a resume + cover letter to a job posting, with honest fit analysis, positioning, salary guidance, and help answering application forms. |

## Install a skill

**Option A — symlink (recommended, stays in sync with this repo):**
```bash
git clone https://github.com/<you>/claude-skills.git ~/Projects/claude-skills
ln -s ~/Projects/claude-skills/skills/job-application ~/.claude/skills/job-application
```

**Option B — copy (standalone):**
```bash
cp -R ~/Projects/claude-skills/skills/job-application ~/.claude/skills/
```

Restart Claude Code (or start a new session) and the skill is available — invoke it with
`/job-application` or just describe the task.

## Adding a new skill

1. Create `skills/<name>/SKILL.md` with frontmatter:
   ```markdown
   ---
   name: <name>
   description: <what it does + when to use it — this is how Claude decides to trigger it>
   ---
   ```
2. Put any templates/scripts the skill needs alongside it.
3. Keep it **generic and free of personal data** so it's shareable. User-specific input
   (like a resume profile) should be a file the user fills in, not baked into the skill.
4. Add a row to the table above.

## License

MIT — see [LICENSE](LICENSE).
