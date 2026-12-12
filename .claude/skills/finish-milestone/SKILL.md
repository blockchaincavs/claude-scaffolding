---
name: finish-milestone
description: Run the Definition of Done checklist from AGENTS.md for the active sub-milestone and close it out. Use when the work in plans/active/ is complete, or the user asks to finish or wrap up a milestone.
---

# Finish the active sub-milestone

Go through each step; stop and fix anything that fails. Do not lower coverage thresholds.

1. Every edge case listed in the plan has a test (name the test for each one). Time code also
   passes with `TZ=Asia/Tokyo`.
2. `npm run -s tests`, `npm run -s typecheck`, `npm run -s lint` pass, and prettier has run on the
   changed files. Read only the excerpt the Stop hook prints, never dump full logs.
3. The manual check named in the plan runs and prints a short, sensible summary (or the page
   renders in the running app).
4. The Definition of Done items in `AGENTS.md` hold: page metadata, SEO and accessibility for each
   new page; backend usage measured; `ARCHITECTURE.md` and the diagram current; any dev setup
   step applied and the prod step written down.
5. Any lesson learned (a wrong assumption, a surprising API value, a tooling trap) is added to the
   area's file in `doc/lessons/` as one line.
6. Run `/code-review` on the branch and fix what it finds (it has caught real races before).
7. Tick the sub-milestone in `plans/ROADMAP.md`. If every sub-milestone is now ticked, move the
   plan from `plans/active/` to `plans/archive/` and tick the milestone.
8. Commit on `dev` with a message starting `M<n>.<k>:` and push.
9. Only when the whole milestone is finished: run a cleanup pass (dead code, duplicates, stale
   docs), then open or update the one `dev` → `main` pull request, say which work it carries,
   whether any of it is unfinished and which prod step must run before the merge. Check its checks
   once. Give the user a short summary and the manual-check command, then stop. The user merges.
