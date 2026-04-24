---
name: engineering-retrospective
description: 'Generate an engineering retrospective after completing implementation, debugging, troubleshooting, or operational work. Use when you need 技术复盘, 过程记录, 排障记录, 操作回溯, failed attempts, validation summary, or a team handoff document.'
argument-hint: 'Describe the task, target audience, and optional output path'
user-invocable: true
---

# Engineering Retrospective

## What This Skill Produces

This skill turns completed engineering work into an evidence-based technical retrospective.

Use it after implementing a requirement, fixing a bug, completing troubleshooting, or finishing an operational change when the full path matters, not just the final result.

## When to Use

- A feature or fix is complete and the process should be recorded.
- A debugging or operations task involved multiple attempts and decision points.
- You need a handoff document for teammates or future maintenance.
- You want to preserve both the final solution and the dead ends that explained it.

## Non-Negotiable Rules

- Do not invent commands, errors, timestamps, or reasoning.
- Separate confirmed facts from reconstruction.
- Prefer actual files, diffs, terminal output, and validation results over memory.
- If a step cannot be verified, mark it as unverified.
- Include failed attempts only when they are technically relevant.

## Procedure

1. Determine the document target.
   - Use the user-provided path if one is given.
   - Otherwise, default to `docs/<task-slug>-retrospective.md`.
   - Default to Chinese unless the user asked for another language.

2. Collect the factual trail before writing.
   - Read the final changed files that define the solution.
   - Inspect focused validation evidence such as tests, checks, or service restart results.
   - Review relevant terminal history or command output when the task involved operations.
   - Review nearby conversation context only to fill sequencing gaps.

3. Reconstruct the work timeline.
   - What was the initial goal or problem.
   - Which concrete actions were taken first.
   - Which attempts failed or were incomplete.
   - What changed after each finding.
   - What final state was reached and how it was verified.

4. Classify each notable step.
   - `Implemented`: a change that remained in the final solution.
   - `Investigated`: evidence-gathering that influenced the next step.
   - `Failed attempt`: an approach that did not work or was discarded.
   - `Operational step`: a command or deployment action.
   - `Validation`: a test, check, or runtime confirmation.

5. Explain the reasoning at decision points.
   - Why the original hypothesis looked plausible.
   - What evidence disproved or supported it.
   - Why the final fix was chosen.
   - What tradeoffs or remaining risks still exist.

6. Draft the document using the template in [./assets/engineering-retrospective-template.md](./assets/engineering-retrospective-template.md).
   - Remove sections that are not relevant.
   - Keep snippets short and evidence-based.
   - Link concrete file paths when they exist.

7. Run a final quality pass.
   - Confirm the document explains both outcome and process.
   - Confirm the document includes at least one verification section.
   - Confirm any failed attempts include the reason they failed.
   - Confirm the chronology is understandable to someone who did not watch the session.