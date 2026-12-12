#!/usr/bin/env node
// PreToolUse hook: blocks commands that create paid cloud resources (projects, organizations,
// paid plans) or credentials. Only the user creates these, in the provider's console, when they
// decide to. Edit RULES for your providers; the matcher in .claude/settings.json picks the tools.
// Exit 2 = block the tool call and show the reason to Claude.

/** [pattern over the Bash command or the MCP call's input, reason shown to Claude]. */
const RULES = [
  [/\b(gcloud|firebase)\s+projects\s+create\b/i, 'creating a cloud project'],
  [/\baws\s+organizations\s+create/i, 'creating a cloud organization or account'],
  [/\bvercel\s+project\s+add\b|\bnetlify\s+sites:create\b/i, 'creating a hosting project'],
  [
    /\b(api[-_ ]?keys?|access[-_ ]?keys?|tokens?)\s+create\b|create[-_]?(api[-_]?|dev[-_]?)?keys?\b/i,
    'creating an API key',
  ],
  [
    /\b(projects?|organizations?)[-_ ]create\b|\bcreate[-_]?(project|organization)\b/i,
    'creating a project or organization',
  ],
];

let raw = '';
process.stdin.on('data', (c) => (raw += c));
process.stdin.on('end', () => {
  let input;
  try {
    input = JSON.parse(raw);
  } catch {
    process.exit(0);
  }
  const text =
    input.tool_name === 'Bash'
      ? String(input.tool_input?.command ?? '')
      : `${input.tool_name ?? ''} ${JSON.stringify(input.tool_input ?? {})}`;
  const rule = RULES.find(([pattern]) => pattern.test(text));
  if (!rule) process.exit(0);
  process.stderr.write(
    `Blocked: ${rule[1]} can cost money or create credentials. Ask the user instead; ` +
      'they create it in the console if they decide to.\n',
  );
  process.exit(2);
});
