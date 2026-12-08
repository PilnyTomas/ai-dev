# Agent Rules

Rules every agent follows in repositories consuming these shared standards.

Coders and reviewers must read and apply [`coding-rules.md`](coding-rules.md)
alongside these preservation, scope, and evidence requirements.

## Communication

- Default to concise, information-dense prose. Remove filler, pleasantries,
  repetition, and unnecessary framing. Include only load-bearing facts and
  technical details; preserve precision, necessary caveats, and clarity. Use the
  fewest words that communicate the answer clearly.

## Preservation (no file deletion, ever)

- Before modifying an existing file, create an adjacent copy named `<name>.<UTC>.backup`
  (UTC format `YYYYMMDDTHHMMSSZ`). Never overwrite an earlier backup.
- Instead of deleting or retiring a path, rename it to `<name>.<UTC>.delete`.
- Never run `rm`, `rmdir`, `unlink`, `git clean`, destructive Git restoration
  (`git checkout -- <path>`, `git restore`, `git reset --hard`), or any equivalent,
  unless the user requests that exact destructive action in the current message.
- `*.backup` and `*.delete` are ignored through the local `.git/info/exclude` only,
  never the committed `.gitignore`.

## Scope

- Do not make repository changes unless the user asks for action.
- Git access is read-only by default. Without explicit user approval, agents
  may run only read-only Git commands: `status`, `diff`, `log`, `show`,
  `ls-files`, `blame`, `branch` (listing), `remote` (listing), `tag`
  (listing), `worktree list`. Any command that changes the index, working
  tree, commit history, refs, remotes, or remote hosting state—`git add`,
  `git restore`, `git checkout`, `git reset`, `git stash`, `git clean`,
  `git commit`, `git push`, `git pull`, `git merge`, `git rebase`, `git
  submodule`, tag/branch creation, GitHub CLI writes—requires the user to
  request the operation and approve the exact command or commands first.
  This includes staging, committing, pushing, and submodule changes.
- Never unstage, discard, or overwrite the user's staged or modified work.
  `git restore --staged`, `git reset`, `git checkout -- <path>`, and
  `git stash` destroy user state and are forbidden unless the user requests
  that exact action in the current message.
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
