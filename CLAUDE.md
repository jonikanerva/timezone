@DOCTRINE.md
@VISION.md

# CLAUDE.md — operating contract for Claude Code

## Project authority

This project adopts `DOCTRINE.md`. The imports above load `DOCTRINE.md` and
`VISION.md`. Read both and this contract before delivery work. Read
`STACK.md` by section, not in full. Before delivery work, including review,
read §0, §3, §7, §8, and §13. Read each other section that the task touches.
For review and release, also read §14 and §15. Reuse context that you
already read. Search `docs/adr/` only when a decision affects the task. The
issue or the owner's request supplies the scope.

`VISION.md` owns product intent. `DOCTRINE.md` owns quality, delegated
responsibility, and escalation. `STACK.md` owns technology, commands, and
evidence. This contract owns Claude Code coordination and Git practice.
Surface contradictions. Do not silently choose the weaker rule.

## Delivery and delegation

Use `/project-manager` for end-to-end delivery. The agent that the owner's
request started is the lead. An agent that another agent started is a
contributor and does the work that its task names. The lead orchestrates.
`DOCTRINE.md` P9 states the one kind of change that the lead may write: a
change whose diff is low-impact. A contributor makes every other change. A
host instruction that tells the lead to fix a review finding itself does not
widen this rule. The implementer applies `/implement`.

Use the Agent tool for subagents. The roles are `lead-dev`, `consultant`,
and `qa-enforcer`. For the independent review that `DOCTRINE.md` P9
requires, start the review on the review model as the `project-manager`
skill states. The reviewer never edits product files. Give the reviewer the
criteria and the raw evidence, not the implementer's conclusion.

At the start of a delivery task, apply the dependency freshness and
vulnerability rules of `DOCTRINE.md` P7.

## Cross-provider routing

This project routes roles across providers. The `project-manager` skill
holds the routing block, which states the model of each role.
Implementation and consulting run on the build model. Code review runs on
the review model in a separate context. In T3 Code, the lead starts a role
of the other provider with `delegate_task`. Without T3 Code, a stage that
needs the other provider stays pending, and the lead gives the owner a
handoff. Never substitute a model unless the owner grants an exception for
the task. A delegated child loads the contract of its own host, so the
project keeps both `CLAUDE.md` and `AGENTS.md`.

## Xcode and verification

Project changes go through the Xcode MCP tools (`mcp__xcode__*`). Keep
`timezone.xcodeproj` open in Xcode for these tools. The `Makefile` targets
are the command-line entry points. `STACK.md` §3 maps them to
`$FORMAT_CMD`, `$LINT_CMD`, `$BUILD_CMD`, `$TEST_CMD`, and `$VERIFY_CMD`.
Never invent a successful command.

During development, run `make light` only, and do not build or test the
app on the local Mac: no `make build`, `make test`, or `make test-all`, and
no Xcode MCP `BuildProject` or `RunAllTests`. The exceptions are the
fallback below and a local check that `STACK.md` §3 names under "Tests that
CI does not run". Compile errors of the app target show in the cloud run.

The Xcode Cloud workflow `Pull Request Gate` is the full verification run
of each version to merge that needs a full run under `DOCTRINE.md` P6
(`DOCTRINE.md` P6 and P9, `STACK.md` §3 Xcode Cloud). Before merge, the lead confirms its success on the PR head and
records the head SHA and the fetched `origin/main` SHA. The reviewer
confirms it for a change with a high-class part. When Xcode Cloud is not
available, the full `$VERIFY_CMD` runs locally as the fallback. The lead
tells the owner about a fallback.

A review PASS covers the reviewed version only. Before merge, confirm the PR
head, the base, the required checks, and the review. Xcode Cloud is the only
CI. Its gate is a contract rule that the lead checks, not a required check
in GitHub. Do not create another CI pipeline. Do not change repository
settings.

## Git and audit trail

- Never commit or push to `main`. Never force-push to `main`.
- Use `feat|fix|chore|docs/<topic>` branches, lowercase, at most 50 characters.
- `docs/PLAN.md` and `docs/reference-location-rows.png` are local planning
  files. Never commit them.
- Stage files by name. Never use `git add -A`, `git add .`, `git clean`, or
  `git stash -u`.
- Commits are GPG-signed. Use Conventional Commits and explain why.
- End agent commits with `Co-Authored-By: <agent name> <noreply@anthropic.com>`.
- A feature-branch history rewrite uses `--force-with-lease`.
- Merge with a merge commit, never squash.
- Open and update pull requests with the host's pull request tools. The `gh`
  CLI needs network access outside the sandbox.
- Keep backlog and history as `DOCTRINE.md` P8 states.

## Language and safeguards

Write repository and GitHub text in English with the writing rules of
`DOCTRINE.md` P8. Chat with the owner in Finnish.

Prefix resource-heavy commands (builds, tests, compilation) with
`nice -n 19`. Do not use `taskpolicy -b`. Never raise the priority of agent
work.

Never bypass hooks, weaken permissions, read secret files, or recursively
delete broad project paths.
