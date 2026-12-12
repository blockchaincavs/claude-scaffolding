# Lessons: general (git, env, time, APIs, tooling)

One line per trap hit. Read before working in this area; add new lessons here.

- Git: after changing ignore rules, `git rm --cached <file>` for files already tracked (a misspelled
  `.gitignore` once let `.env` get committed). A fresh session's `dev` can be stale: fetch and
  fast-forward before reading `plans/active/`. Cloud sessions default to a new `claude/*` branch;
  without the `dev` rule you get one stray branch and PR per session.
- Environments: never point tests or scripts at prod; scripts refuse to run unless `APP_ENV=dev`.
  A schema or setting the new code needs must exist in dev before the push (dev deploys on push)
  and in prod before the merge, and the code must still read older rows.
- Time: time-zone code must not depend on the host TZ: run calendar tests with `TZ=Asia/Tokyo`
  too. Use IANA zones (DST-aware), never fixed UTC offsets. A `setTimeout` past 2^31 - 1 ms (about
  24.8 days) fires at once: wait the limit and look again.
- APIs: check real API data, not just the docs, before trusting a value list (enums have extra
  values). When reading right after a write, ask for strong consistency if the service offers it.
  An answer to a read sent before a write can arrive after it: read again when a write landed
  during the read.
- Concurrency: if two sessions or scripts can write the same shared file or row at once, guard it
  with a lock, and make the test fake check-and-write in one step like the real service, or the
  race hides.
- Credentials: MCP/console plugins sign in as the user; code can't use them. Scripts and tests need
  their own API key (in `.env`, or injected by the cloud proxy).
- Node: with `"type": "module"` in `package.json`, CommonJS config files need `.cjs`.
  `process.loadEnvFile` writes the real env, which Jest's sandboxed `process.env` never sees: parse
  `.env` with `util.parseEnv` in config code that tests load.
- Formatting: run prettier on the files you changed, never a whole folder (recorded fixtures in
  `data/` must stay byte-for-byte). `npm run -s format` only checks.
- Jest: `jest.mock` factories can't use imports (`jest.requireActual` the helper). Fake timers run
  a 0 ms timeout only after at least 1 ms.
- Web: settings read at build time (env vars baked into the build) need a redeploy after a change.
  With a content security policy, never use inline `onclick=` handlers or `javascript:` links. An
  `<img>` with `width`/`height` needs `height: auto` in CSS, or `aspect-ratio` is ignored. Public
  pages render their main content without waiting for the signed-in user (it is unknown in the
  server HTML, and waiting causes layout shift).
- Performance: group rows with `push` into a Map, not `[...(map.get(k) ?? []), row]` (quadratic);
  measure before optimizing.
