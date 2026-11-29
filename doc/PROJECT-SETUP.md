# Setting up the Claude project around the repo

The repo files guide Claude Code. If you also use a Claude project (project chat, threads, memory),
these habits kept a real project tidy over many sessions.

## Project instructions: one or two lines

Only rules that apply to every piece of work, like "Fact-check everything." Everything else goes in
docs the instructions or memory point to.

## Memory: rules, decisions and pointers only

- Keep one short memory file. It holds rules ("ask before changing earlier content"), decisions with
  their date, and pointers ("deploy steps: doc/deploy.md").
- Details and how-tos live in docs. Memory points to them and never copies them, so there is only
  one place to update.
- Record anything you'd otherwise be asked again in a new thread.

## Questions: one at a time, with a recommendation

Ask Claude to put each open question on its own decision card with a recommended option, not in a
list at the end of a reply. You answer with one tap, and work continues on the recommended option
meanwhile.

## A "decided and cut" list

Keep a short table of ideas, claims or designs that were rejected, with the reason. A new thread
reads it and doesn't propose them again. (On a history channel this was a "claims already cut"
table in the fact-check rules.)

## Ask before changing finished work

Claude asks before editing something already delivered, unless you say otherwise.
