---
name: draft-milestone
description: Draft the next milestone plan in plans/active/ from plans/ROADMAP.md, doc/REQUIREMENTS.md and ARCHITECTURE.md, then build it in the same session. Use when the user asks to plan, draft or start the next milestone.
---

# Draft the next milestone

1. `git fetch origin dev` and fast-forward, so the plans you read are current.
2. Read `plans/ROADMAP.md` and pick the first unticked milestone. Read the parts of
   `doc/REQUIREMENTS.md` and `ARCHITECTURE.md` it touches, and the last archived plan for style.
3. Discuss the scope with the user first (what the front end and backend will do). Ask each open
   choice (a library, a data shape, a price, a scope cut) on its own question card with a
   recommendation, one at a time. Don't guess and don't leave "TODO for the user" sections.
   Anything that costs money needs the user's explicit yes. New pages need an approved design.
4. Write one `plans/active/M<n>-<slug>.md` for the whole milestone from
   `plans/TEMPLATE-milestone.md`: a section per sub-milestone (what it builds, the files it owns,
   what it depends on), the requirement IDs it closes, rules, **edge cases up front** (each will
   need a test), the manual check, any dev/prod setup step it needs, and out-of-scope items.
5. Keep it short and concrete. Record the user's decisions in the file.
6. Commit on `dev` and push. Don't open a pull request yet (that happens when the milestone is
   finished).
7. Build and test the sub-milestones in order in this session; no separate plan approval is
   needed. Close each one with `finish-milestone`.
