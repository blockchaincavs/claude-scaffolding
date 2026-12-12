# Setting up the Claude project around the repo

The repo files guide Claude Code. If you also use a Claude project (project chat, threads, memory),
these habits kept a real project tidy over many sessions.

## Project instructions: short, every-task rules only

Only rules that apply to every piece of work, like "Fact-check everything" (an example set is below). Everything else goes in
docs the instructions or memory point to.

## Memory: rules, decisions and pointers only

- Keep a short index plus one file per subject (working rules, a system, a milestone's decisions),
  each under a few KB. They hold rules ("ask before changing earlier content"), decisions with
  their date, and pointers ("deploy steps: doc/deploy.md").
- Details and how-tos live in docs. Memory points to them and never copies them, so there is only
  one place to update.
- Record anything you'd otherwise be asked again in a new thread.

## Questions: one at a time, with a recommendation

Ask Claude to put each open question on its own decision card with a recommended option (and Other), not in a
list at the end of a reply. You answer with one tap, and work continues on the recommended option
meanwhile.

## A "decided and cut" list

Keep a short table of ideas, claims or designs that were rejected, with the reason. A new thread
reads it and doesn't propose them again. (On a history channel this was a "claims already cut"
table in the fact-check rules.)

## Ask before changing finished work

Claude asks before editing something already delivered, unless you say otherwise.

## Example project instructions

These held up over a multi-month build; adapt the wording:

1. Confirm before building: restate each ask in one line, and ask when it's ambiguous. New pages
   or larger layout changes get a design the user approves before any code; small tweaks are just
   built.
2. Keep threads short: each feedback round or small ask goes to a fresh, small thread. Milestones
   keep one thread each.
3. Commit straight to `dev`. Before opening or updating the `dev` → `main` PR, say which work it
   carries and whether any of it is unfinished.
4. Lean test and CI output: quiet reporters (summary plus failures). Don't watch CI: check a PR's
   checks once at the end and read only the failing part of a failed job.
5. Stay token-efficient: read only the files you need; no extra reruns or verification beyond
   the test suite.

## Standing rules worth saving in memory

- Limit backend reads, writes, executions and external API calls in all work; consider platform
  features before custom code. Tell every thread that touches the backend.
- Never break dev or prod; setup steps go to dev before the push and to prod before the merge.
- No paid resources without the owner's yes.
- No AI session links in commit messages or PR descriptions.
