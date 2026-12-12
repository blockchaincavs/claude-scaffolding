# Claude Code practices (and why)

Lessons from building a real app milestone by milestone with Claude Code.

## 1. One source of standing rules: `CLAUDE.md` → `@AGENTS.md`

`CLAUDE.md` contains only `@AGENTS.md`, which imports it. Other coding agents read `AGENTS.md`
directly, so there's one file to maintain. Keep it short: it is in context on every turn. Put
details in `ARCHITECTURE.md` and milestone files, and point to them.

## 2. One plan and one session per milestone

Discuss the scope first, then write one plan covering every sub-milestone and build it in order in
the same session, with no second "is the plan good?" approval (that round trip cost a day and
added nothing). Small asks and feedback rounds each get a fresh, small session instead, so context
stays short. The plan file still stands on its own (goal, files, rules, edge cases, manual check),
so a later session can pick it up.

## 3. Edge cases first, then tests for each

Listing edge cases in the plan before writing code makes the definition of done checkable, and
gives the reviewer (you) one place to spot what's missing.

## 4. Tests run automatically after every turn (Stop hook)

`.claude/hooks/run-tests.sh` runs tests, lint and typecheck when Claude says it's done. Passing is
silent; each failing check prints only the failing tests or the first errors (full log in
`logs/<check>.log`) and the hook exits 2, so Claude keeps working. Running all three catches a type
or lint error in the turn that caused it, not at the end of the milestone. It records a hash of the
working tree after a pass and skips when nothing changed, so a question-only turn costs nothing. The
`stop_hook_active` check prevents loops. A fresh clone with no changes isn't blocked; once files
change without `node_modules`, it asks for `npm ci`.

## 5. Let tools enforce the architecture

Rules in prose get forgotten; lint errors don't. ESLint bans I/O, `process`, `Date.now()` and
`Math.random()` in `src/core/`, and coverage thresholds in `jest.config.js` (100% core, 90% elsewhere)
fail the run. The instruction "never lower thresholds to pass" closes the obvious escape hatch.

## 6. Deterministic core: pass `now` and `rng` in

Anything time- or chance-based becomes trivially testable (lock times, DST boundaries, tiebreaks).
Run calendar tests under a different `TZ` to catch host-timezone leaks.

## 7. Save tokens on output

Quiet scripts (`-s`, `--silent`, Jest's `summary` reporter, `text-summary` coverage), logs written to `logs/` and read with
`tail`/`grep`, never dumping JSON. Recorded fixtures in `data/` let demos and tests run offline and
stop repeat API calls. Read only the files a change needs (search, then read a part), and re-run only
the tests that failed while fixing.

## 8. Permissions: allow the routine, deny the secrets

`.claude/settings.json` pre-allows test/lint/typecheck/git-read commands (fewer prompts) and denies
reading `.env` (also through shell commands) and common pushes to `main`. A `PreToolUse` hook
(`block-paid-resources.mjs`) blocks commands that create paid resources or API keys. Deny rules match command text, so `git push` written
another way gets past them: the GitHub ruleset on `main` (see README) is the real lock. Personal additions go in `.claude/settings.local.json` (gitignored).

## 9. Confirm, then ask one choice at a time

Claude restates each ask in one line before building, then asks each open choice on its own
question card with a recommended option (and Other), and records the answer in the plan. Plans
never carry a "needs from you" section, which goes stale. New pages get a design the user approves
before any code; small tweaks are just built.

## 10. Living lessons, one file per area

Every surprise (stale branch, wrong enum, `.env` committed, wrong environment hit) becomes one line in
`doc/lessons/<area>.md`, read before touching that area. Keeping them out of `AGENTS.md` keeps the
always-loaded file short as the list grows past a few dozen lines.

## 11. A manual check for every milestone

Each milestone ships a `npm run -s demo:<name>` (or a page in the app) so you can see it work yourself
in under a minute, not just trust green tests.

## 12. Dev vs Prod, and never break either

Separate databases and functions (ids end in `-dev`/`-prod`); scripts refuse to run unless
`APP_ENV=dev`. Dev often deploys on push, so a new table, column or setting goes to dev before the
code push, and the PR names the prod step that runs (with the user's yes) before the merge. Code
keeps reading rows written by older versions. Cloud sessions use proxy-injected keys (set the env
var to a dummy like `proxy-injected`).

## 13. Diagrams stay current

`doc/diagrams/architecture.drawio` is updated whenever a module or data flow is added, as part of
the Definition of Done.

## 14. One pull request from `dev`, the user merges

Cloud sessions start a new `claude/*` branch each time, which leaves a trail of stray branches and
PRs. `AGENTS.md` overrides that: Claude works only on `dev` and keeps one PR open into `main`. The
user reviews and merges, so nothing reaches `main` without a person looking at it. The PR opens only
when a milestone is finished, after a cleanup pass, and says which work it carries and whether any of
it is unfinished. Commit messages and PR descriptions carry no AI session links.

## 15. The same checks on GitHub, run once

`.github/workflows/checks.yml` runs tests, lint, typecheck and the Prettier check on each push to
`dev`. It covers changes the hook never saw and gives the PR's head commit a green tick. It doesn't
also run on `pull_request` (that ran everything twice), skips docs-only pushes (`paths-ignore`) and
cancels a run when a newer push lands. Slow suites (browser smoke tests) run once, when the PR
opens. Claude checks the PR's checks once at the end and reads only the failing part of a failed
job; it never watches or polls CI.

## 16. Code checks in the hook, content checks at publish time

The hook stays fast and only checks code. Data or content files are checked by the script that
publishes them, which refuses bad content. Then the check runs exactly when it matters, and a
half-written draft doesn't block every turn.

## 17. Review before merge

`finish-milestone` runs `/code-review` on the branch. On a real project it caught two uploads at once
silently dropping an item from a shared index, which every test had missed.

## 18. Pin exact versions

`package.json` lists exact versions (`9.39.5`, not `^9.39.5`), so every install and every CI run use
the same code. Upgrade on purpose, in its own commit.

## 19. Tell Claude who it is working with

The "The user" section in `AGENTS.md` (skill level, one question at a time with a recommendation, no
added scope) changes how every session talks to you, for three lines of context.

## 20. Count what the backend costs

Hosted backends bill per row read, write and execution. Each page and job reads only the rows it
shows (queries or stored results, not whole-table reads), batches calls and caches what doesn't
change, and a milestone measures its usage. Platform features beat custom code. Nothing that costs
money is created without the user's yes. On a real project a game-night estimate found live
connections and per-image server executions, not page loads, were most of the bill.

## 21. Requirements stay current

`doc/REQUIREMENTS.md` reads as plain current requirements with IDs (no "changed to" wording), and
plans cite the IDs they close. When a requirement is replaced, the code and dependencies that only
served it go in the same change, so nothing dead lingers.

## 22. SEO, accessibility and agent-readiness as you go

Every page gets its metadata, headings, labels and alt text when it's built, and public pages get
sitemap, `llms.txt` and JSON-LD entries. It's in the Definition of Done because retrofitting a
finished site is slower and gets skipped.

## 23. Simple code rules that stop sprawl

No abstraction before three real uses, no new folder before a second use, built-ins before
packages, a shared helper moved once instead of copied, validation only at the boundary. The rules
in `AGENTS.md` "Code" keep each change the smallest diff that does the task.
