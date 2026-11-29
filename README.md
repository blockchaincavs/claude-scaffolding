# claude-scaffolding

A starter repo for building an app with **Claude Code**, with the practices that worked on a real
project built up front: one milestone per session, tests run after every turn by a hook, a lint-enforced
pure core, coverage thresholds, quiet output to save tokens, and a growing "Mistakes to Avoid" list.

The default stack is TypeScript + Node + Jest + ESLint + Prettier. Swap it out freely; the workflow
files (`AGENTS.md`, `.claude/`, `plans/`) are stack-agnostic.

## Start a new project from this

1. On GitHub, click **Use this template** (or clone and re-init git). Create a `dev` branch.
2. `npm install && npm run tests` (an example module and test ship so everything is green).
3. Fill in `doc/REQUIREMENTS.md` in your own words. Rough is fine.
4. Replace `<project name>` in `AGENTS.md`, `name` in `package.json`, and fill in "The user" and
   "Never in the repo" there.
5. Lock `main` on GitHub so only pull requests can change it: repo **Settings → Rules → Rulesets →
   New branch ruleset**. Target `main` (Add target → Include default branch), tick **Restrict
   deletions**, **Require a pull request before merging** and **Block force pushes**, set Enforcement
   to **Active**, and save. (`.claude/settings.json` also denies common pushes to `main`, but it only
   matches exact command text, so the ruleset is the real lock.)
6. Open Claude Code and say: _"Read doc/REQUIREMENTS.md and draft ARCHITECTURE.md, plans/ROADMAP.md
   and the first milestone (M0) in plans/active/. Ask me about anything unclear."_
7. Approve the plan, **start a new session**, and say _"execute the active milestone"_.
8. Repeat: draft → approve → new session → execute → done. Delete `src/core/example.ts`,
   its test and `scripts/demo-example.ts` once you have real code.
9. Claude pushes to `dev` and keeps one pull request open from `dev` into `main`. Review it (the
   **checks** tick shows tests, lint and typecheck passed) and merge it yourself.

For setting up the Claude project around the repo (memory, instructions, questions), see
[`doc/PROJECT-SETUP.md`](doc/PROJECT-SETUP.md).

## What's here and why

See [`doc/CLAUDE-CODE-PRACTICES.md`](doc/CLAUDE-CODE-PRACTICES.md) for the reasoning behind each piece.

| File                                  | Role                                                                     |
| ------------------------------------- | ------------------------------------------------------------------------ |
| `CLAUDE.md` → `AGENTS.md`             | Standing rules loaded every session (one source, works for other agents) |
| `.claude/settings.json`               | Allowed commands (fewer prompts), denied `.env` reads and main pushes    |
| `.claude/hooks/run-tests.sh`          | Tests, lint, typecheck after each turn; on failure blocks "done"         |
| `.github/workflows/checks.yml`        | Same checks on every pull request (the green tick before you merge)      |
| `.claude/skills/draft-milestone/`     | How to write the next plan                                               |
| `.claude/skills/finish-milestone/`    | The Definition of Done checklist                                         |
| `plans/`                              | Roadmap, milestone template, `active/` and `archive/`                    |
| `eslint.config.mjs`, `jest.config.js` | Purity rules for `src/core/`; 100%/90% coverage thresholds               |

## Commands

```bash
npm run tests          # quiet, coverage summary only
npm run typecheck
npm run lint
npm run -s demo:example
```
