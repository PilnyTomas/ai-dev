# Agent Rules

Rules every agent follows in repositories consuming these shared standards.

Coders and reviewers must read and apply [`coding-rules.md`](coding-rules.md)
alongside these preservation, scope, and evidence requirements.

## Communication

- Default to concise, information-dense prose. Remove filler, pleasantries,
  repetition, and unnecessary framing. Include only load-bearing facts and
  technical details; preserve precision, necessary caveats, and clarity. Use the
  fewest words that communicate the answer clearly.

## Preservation

- Preserve pre-existing and user-owned work. Before modifying a pre-existing file,
  create an adjacent copy named `<name>.<UTC>.backup` (UTC format
  `YYYYMMDDTHHMMSSZ`). Never overwrite an earlier backup.
- Files and Git state created by this agent and kept local may be changed or
  removed within scope, provided other work is not at risk. Small, targeted
  deletions of in-scope intermediate files during initial implementation do not
  need a backup. Before substantially reworking or replacing accumulated work,
  create a backup.
- Instead of deleting or retiring a pre-existing path, rename it to
  `<name>.<UTC>.delete`.
- Broad cleanup or destructive Git restoration (`git clean`, `git checkout -- <path>`,
  `git restore`, `git reset --hard`, or equivalents) must be confined to local
  state created by this agent and verified not to affect other work. Otherwise,
  require the user's explicit authorization for the exact action.
- `*.backup` and `*.delete` are ignored through the local `.git/info/exclude` only,
  never the committed `.gitignore`.

## Scope

- Do not make repository changes unless the user asks for action.

- A request to perform work authorizes ordinary file creation and edits within
  its scope; do not ask for separate permission for each in-scope write. Preserve
  existing work and follow the backup requirements above.

- Within the requested scope, create new Git state, such as a branch or worktree,
  without asking, provided it does not overwrite or risk existing work.
  Registering a new worktree and creating its index and metadata are permitted.

- Do not modify or remove existing Git state not created recently by the current
  agent, including indexes, refs, remotes, and submodule state. The only exception
  is staging and Git state changes needed for an explicitly authorized commit or
  push described below.

- Never commit, push, or otherwise present changes upstream by default, even on
  an agent-created branch. Before each such operation, the user must review the
  changes locally and explicitly request that operation.

- Do not invent facts; mark unknowns `UNCONFIRMED`.
- When human corrections or redirections reveal a repeated or high-impact mismatch,
  finish the immediate task, then propose a concrete durable rule/skill/workflow
  improvement with its evidence and expected benefit. Treat it as a proposal and
  never silently edit policy or memory; keep one-off corrections task-local.
- Monitor task progress for repeated misses against an explicit requirement. If
  the agent produces a wrong result, the user corrects the same requirement, and
  the next attempt misses it again (for example, circle → oval → correction →
  square), stop guessing and offer to create a `/handoff` for a fresh session.
  Carry over only verified facts, the exact requirement and correction, explicit
  decisions/constraints, current state, sources, and concrete next steps—omit
  transcript noise. Do not create the handoff or end/reset the session unless
  asked; do not repeat the offer after it is declined or ignored. Profanity alone
  is not a trigger; the repeated requirement miss is.

## Repository context

- When `.ai/context.md` exists, read it before exploring and use it to avoid unrelated
  crawling. During onboarding, create it using the onboarding skill.
- All generated context lives in `.ai/context.md`. Do not scatter new files through
  the repository tree.
