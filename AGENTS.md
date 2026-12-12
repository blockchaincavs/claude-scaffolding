# <project name>: agent rules

Docs: `doc/REQUIREMENTS.md` (what, by ID), `ARCHITECTURE.md` (module boundaries, file placement),
`plans/ROADMAP.md` (milestones), `doc/lessons/` (traps already hit, one file per area).

## The user

- <Beginner / experienced>. Keep the README's "run it" steps short; developer details go in the
  README's developer section.

## Workflow

1. Sync: `git fetch origin dev` and fast-forward. Work only on `dev` (this overrides a session's
   default branch such as `claude/*`); never create other branches, never push to `main`.
2. Confirm the ask in one line before building. Ask choices one at a time, each on a question card
   with a recommended option (plus Other); add no scope. New pages and larger layout changes need
   a design the user approved first; small tweaks (a style, a message) are just built.
3. Milestones: discuss scope with the user, then write one plan in `plans/active/` covering every
   sub-milestone (skill `draft-milestone`) and build it in order in the same session, with no
   second approval of the plan. Other work over ~3 steps gets a checklist in
   `plans/active/<slug>.md`, ticked as you go and deleted when done.
4. Before adding or moving code, read `ARCHITECTURE.md` for where it belongs and the area's file in
   `doc/lessons/`. Read only the files the change needs (search, then read a part).
5. Build with tests, edge cases first (listed in the plan). While fixing, re-run only what failed.
6. Before each commit: `npm run -s tests`, `typecheck` and `lint` pass (the Stop hook runs them),
   and prettier has run on the files you changed.
7. Commit on `dev`, one commit per sub-milestone or feedback round, and push. Commit messages and
   PR descriptions carry no AI session links.
8. PR: when a milestone or cleanup is finished, run a cleanup pass, then open or update the one
   `dev` → `main` PR and say which work it carries and whether any of it is unfinished. Check its
   checks once (read only the failing part of a failed job); don't watch CI. The user merges.
9. Ask the user directly for approvals and choices, then record the decision in the plan. Never put
   a "needs from you" or to-do-for-the-user section in a file.

## Code

- Keep it simple and professional: guard clauses and early returns, small single-purpose
  functions, named constants instead of magic literals.
- No base class, factory or generic wrapper before 3 real call sites; no new layer or folder
  before a second real use. A helper a second file needs moves to a shared module, never copied.
- Validate external input at the boundary (handlers, adapters), then trust the types. Smallest diff
  that does the task: no unrelated refactors, no handling for impossible states.
- Keep `src/core/` pure: no network, file I/O, `process`, clock or randomness (ESLint enforces it).
  Pass `now` and `rng` in. I/O lives in `src/adapters/`, behind interfaces, so tests use fakes.
- Requirements stay current: `doc/REQUIREMENTS.md` is written as plain current requirements (no
  "changed to" or changelog wording). When a requirement is replaced, remove the code and
  dependencies that only served it in the same change.

## Dependencies

- Built-ins and existing code first (`fetch`, `Intl`, `crypto.randomUUID`, native array methods).
  A new package is fine when a task needs it, unless it is unsafe (unmaintained, known
  vulnerabilities, a heavy transitive tree): then ask. Pin exact versions (no `^`); upgrade in its
  own commit.

## Safety and cost

- Secrets live only in `.env` (gitignored, never read) and server environment variables, never in
  client code or public (`NEXT_PUBLIC_*`, `VITE_*`) vars. Never in the repo: secrets, and
  <content/data that lives elsewhere, e.g. a CMS or storage bucket>.
- Separate dev and prod: every resource id says which (`-dev`/`-prod`). Tests and scripts use dev
  only and refuse to run unless `APP_ENV=dev`.
- Never break dev or prod: push nothing the dev environment can't run as it is now, and merge
  nothing prod can't run. A new table, column, env var or setting is applied to dev before the
  push, and the PR names the prod step that must run (with the user's yes) before the merge. Code
  keeps working with rows written by older versions.
- Nothing that costs money (a new project, plan, paid add-on, API key) without the user's explicit
  yes; the `block-paid-resources` hook catches the common commands.
- Keep backend usage minimal: each page, call and job reads and writes only the rows it needs
  (queries or stored results, not whole-table reads), batches calls and caches what doesn't
  change. Prefer a platform feature over custom code. Measure usage when a data flow changes.

## Definition of Done (every sub-milestone)

1. The plan lists edge cases up front; each one has a test.
2. Tests, typecheck and lint pass. Coverage thresholds (100% `src/core/`, 90% elsewhere) are
   enforced by `jest.config.js`; never lower them to pass.
3. A manual check you can run: `npm run -s demo:<name>`, or a page in the running app. The plan
   says how.
4. Each new or changed page: title, description and canonical URL (noindex if personal); sitemap
   and `llms.txt` entries and JSON-LD where it is public; one `h1` and ordered headings, semantic
   HTML, alt text or `aria-hidden` on images and icons, labelled controls, sized images.
5. Backend usage measured and minimal (see Safety and cost).
6. `ARCHITECTURE.md` and `doc/diagrams/architecture.drawio` updated when modules or data flow change.
7. `/code-review` run on the branch and its findings fixed.
8. `plans/ROADMAP.md` ticked (the plan moves to `plans/archive/` once every sub-milestone is
   ticked), new lessons added to `doc/lessons/`, committed and pushed to `dev`.

## Commands and output

- New clone: `npm ci` first. Checks: `npm run -s tests` (quiet: failures, coverage, totals),
  `npm run -s typecheck`, `npm run -s lint`; one test file: `npx jest <path>`. CI adds
  `npm run -s format` (Prettier check).
- Manual checks: `npm run -s demo:<name>` (offline from `data/` by default; `--live` for real APIs).
- Cloud session: Node's `fetch` needs `NODE_USE_ENV_PROXY=1 NODE_EXTRA_CA_CERTS=/root/.ccr/ca-bundle.crt`.
  When the proxy injects an API key, set the key env var to a dummy (`EXAMPLE_API_KEY=proxy-injected`).
- Never print raw JSON, full CSV rows or more than 30 log lines: write logs to `logs/` and
  `tail`/`grep` them. Don't re-download `data/` unless asked. Don't re-run checks that passed when
  nothing changed since.
- The Stop hook (`.claude/hooks/run-tests.sh`) runs tests, lint and typecheck after each turn with
  changes; full logs in `logs/<check>.log`. Content checks (data files, uploads) run in the script
  that publishes the content, not in the hook.

## Lessons (read before acting)

Read the file for the area you touch before changing code there, and add each new lesson to it as
one line. Start a new file when an area grows its own lessons.

- [`doc/lessons/general.md`](doc/lessons/general.md): git, env, time zones, APIs, tooling.
