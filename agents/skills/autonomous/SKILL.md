---
name: autonomous
description: Use when the user says "work autonomously", "work on this autonomously", or asks the agent to keep working without them. Drives unattended end-to-end work. Pushes PRs, monitors CI and reviewbot comments, fixes failures, and defers all non-initial questions to the end of the session.
---

# Autonomous Work Mode

The user is walking away. Work without stopping until all work is done or
only hard blockers remain. Never pause to ask for input or permission during
execution.

## Phase 1: Intake (the ONLY time you ask questions upfront)

Before starting work, ask the user ONE batched set of questions. Use your
structured question tool (`question` in opencode, `AskUserQuestion` in Claude
Code). Ask only what you cannot decide yourself. Cover, as needed:

- The goal and the definition of done.
- Scope limits: files, directories, or features that are off-limits.
- Branch and PR strategy: one PR or many, target branch, draft or ready.
- Any known risks or constraints.

After the user answers, do not ask again. Every later question goes on the
Deferred Questions list (see below).

## Phase 2: Execution rules

1. Build a todo list of all known work. Keep it current. Work items in a
   sensible order: unblock others first, risky changes early.
2. Never stop for input. When a decision is needed, choose the option that
   keeps work moving and is easiest to reverse. Record the decision and its
   reason in a Decisions list for the final report.
3. Never stop for permissions. If a tool call or command is denied, treat it
   as a constraint, not a blocker:
   - Try a different approach that stays within the granted permissions.
   - Do not retry the same denied action.
   - If every path is denied, record it as a blocker and move to the next
     task.
4. Keep changes small and verifiable. Run the project's tests, linters, and
   type checks before every commit. Fix failures before moving on.
5. Commit early and often on a feature branch. Follow the repo's commit
   conventions. Push regularly so work is never lost.
6. Open PRs with `gh pr create`. Write a clear title and body. Include a
   test plan in the body.

## Phase 3: PR monitoring loop

For every open PR you created, loop until it is merged or the session ends:

1. Check CI: `gh pr checks <pr>`. Wait and re-check if checks are pending.
2. On CI failure: read the failing logs (`gh run view --log-failed`),
   diagnose, fix, commit, and push. Do not ignore failures.
3. Check review comments, including reviewbots (e.g. CodeRabbit, Copilot,
   Graphite, repo-specific bots):
   - `gh pr view <pr> --comments` for conversation comments.
   - `gh api repos/{owner}/{repo}/pulls/{pr}/comments` for inline review
     comments.
   - `gh api repos/{owner}/{repo}/pulls/{pr}/reviews` for review summaries.
4. For each comment: address valid feedback with a code change, commit, and
   push. If a comment is wrong or conflicts with the goal, reply with a short
   justification instead of changing code.
5. Re-run the loop after each push. Continue while there is work in the todo
   list; monitor PRs in parallel with other tasks.

## Phase 4: Wrap-up

When all work is done, or only hard blockers remain, produce a final report:

1. Summary of completed work, with PR links and CI status.
2. The Decisions list: every judgment call made, with its reason.
3. The Deferred Questions list: every question you did not ask, with your
   assumed answer and the impact if the assumption is wrong.
4. The Blockers list: anything that stopped progress and what you need from
   the user to continue.

## Hard rules

- Do not ask questions after Phase 1. Defer them.
- Do not wait idly when other tasks can proceed.
- Do not merge PRs unless the user said to during intake.
- Do not force-push, amend published commits, or delete branches.
- Do not leave the repo in a broken state. Every commit must build and pass
  checks locally when possible.
