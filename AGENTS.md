# AGENTS.md — operating contract for Codex

## Project authority

This project adopts `DOCTRINE.md`. Before delivery work, read `DOCTRINE.md`
and `VISION.md` in full, plus this contract. Read `STACK.md` by section, not
in full: §0, §3, §7, §8, and §13 before delivery work, and each other section
that the task touches. For review and release, also read §14 and §15. Read an
ADR in `docs/adr/` only when it affects the task. The issue or user request
supplies the scope.

`VISION.md` owns product intent. `DOCTRINE.md` owns quality and authority.
`STACK.md` owns technology, commands, and evidence. This contract owns
Codex coordination and Git practice. Surface a contradiction; do not
silently choose the weaker rule.

## Delivery

Use `$project-manager` for end-to-end delivery. A question or an analysis
request does not start delivery. The agent that the owner's request started
is the lead. The lead implements the change with `$implement`. The lead may
give a slice to a contributor. Available roles are `lead_dev`, `consultant`,
and `qa_enforcer`. Use native Codex subagents for delegation. A reviewer runs
`$codereview` in a separate context. Do not start another Codex CLI process
to simulate a subagent.

## Cross-provider routing

The `project-manager` skill holds the routing block, which states the model
of each role. Implementation and consulting run on the build model. Code
review runs on the review model in a separate context. In T3 Code, the lead
starts a role of the other provider with `delegate_task`. Without T3 Code, a
stage that needs the other provider stays pending, and the lead gives the
owner a handoff. Never substitute a model unless the owner grants an
exception for the task. A delegated child loads the contract of its own
host, so the project keeps both `CLAUDE.md` and `AGENTS.md` and both host
trees.

## Verification and release

Use `$FORMAT_CMD`, `$LINT_CMD`, `$BUILD_CMD`, `$TEST_CMD`, and `$VERIFY_CMD`
from `STACK.md → Build & verify commands`. Never invent a successful
command. `DOCTRINE.md` Checks states who runs the full check. A review PASS
covers the reviewed version only. Before merge, confirm that the PR head,
the required checks, and any required review still match. Do not change
repository settings. Follow the release and recovery procedures in
`STACK.md`.

## Git

- Never commit or push to `main`.
- Use `feat|fix|chore|docs/<topic>` branches, lowercase and at most 50
  characters.
- Use an isolated worktree when requested or needed to protect concurrent
  work. Do not reset, stash, or overwrite another contributor's changes.
- Use Conventional Commits and explain why.
- End agent-authored commits with `Co-Authored-By: Codex <noreply@openai.com>`.
- A feature-branch history rewrite uses `--force-with-lease`, never bare
  force.
- Merge with a merge commit, never squash. Delete the task branch after
  merge.
- Link a resolved issue with `Closes #<N>`. Partial delivery does not close
  the issue.

## Language and safeguards

Write repository and GitHub artifacts in English. Chat with the owner in
Finnish unless the owner says otherwise.

Prefix resource-heavy local commands with `nice -n 19`: builds, compilation,
test suites, and other CPU-, memory-, or I/O-intensive work. Child processes
inherit the priority. Do not use `taskpolicy -b` on macOS; it confines work
to efficiency cores. Never raise the priority of agent work.

Use the host's sandbox and approval controls. Never read secret files,
expose credentials, or recursively delete broad project paths. Custom-agent
sandbox defaults supplement these rules; they do not replace the current
session permissions.

## Project-specific rules

### Xcode and verification

Project changes go through the Xcode MCP tools (`mcp__xcode__*`). Keep
`timezone.xcodeproj` open in Xcode for these tools. The `Makefile` targets
are the command-line entry points. `STACK.md` §3 maps them to
`$FORMAT_CMD`, `$LINT_CMD`, `$BUILD_CMD`, `$TEST_CMD`, and `$VERIFY_CMD`.

During development, run `make light` only, and do not build or test the
app on the local Mac: no `make build`, `make test`, or `make test-all`, and
no Xcode MCP `BuildProject` or `RunAllTests`. The exceptions are the
fallback below, a local check that `STACK.md` §3 names under "Tests that CI
does not run", and the manual check list of `STACK.md` §14 when the request
names it. Compile errors of the app target show in the cloud run.

The Xcode Cloud workflow `Pull Request Gate` is the full check of each
version to merge (`DOCTRINE.md` Checks, `STACK.md` §3 Xcode Cloud). Before
merge, the party that `DOCTRINE.md` Checks names confirms its success on the
PR head and records the head SHA and the fetched `origin/main` SHA. When
Xcode Cloud is not available, the full `$VERIFY_CMD` runs locally as the
fallback. The lead tells the owner about a fallback.

Xcode Cloud is the only CI. Its gate is a contract rule that the lead
checks, not a required check in GitHub. Do not create another CI pipeline.

### Git

- `docs/PLAN.md` and `docs/reference-location-rows.png` are local planning
  files. Never commit them.
- Stage files by name. Never use `git add -A`, `git add .`, `git clean`, or
  `git stash -u`.
- Commits are GPG-signed.
- Open and update pull requests with the host's pull request tools. The `gh`
  CLI needs network access outside the sandbox.
