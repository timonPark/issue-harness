# #35 For an issue with a numeric goal, build the way to measure first and record before and after values

| Item | Value |
|---|---|
| Issue | https://github.com/timonPark/issue-harness/issues/35 |
| Branch | issue/35-measure-first |
| Category | DOCS |
| Started | 2026-12-14 08:26 |
| Finished | 2026-12-14 08:40 |
| PR | https://github.com/timonPark/issue-harness/pull/39 |

## Pauses

| Paused at | Reason | Resumed at |
|---|---|---|
| 2026-12-14 08:30 | after 3. Waiting for PR review | 2026-12-14 08:39 |

## History

### 2026-12-14 08:27 before 1. Receive the issue identifier

#35. Received from the user with "Start with the recommended issue". A sub-issue of epic #34.

### 2026-12-14 08:27 before 2. Read the issue

Title "For an issue with a numeric goal, build the way to measure first and record before and after values", label DOCS, no milestone, no blocker, no comments, epic #34.

### 2026-12-14 08:27 before 3. Create the branch

Working tree clean. Original branch main. Created issue/35-measure-first from latest main.

### 2026-12-14 08:27 before 4. Check out

git branch --show-current → issue/35-measure-first

### 2026-12-14 08:27 before 5. Create the record · mark in progress

Created with scripts/work_history.sh new. The "GitHub project" setting is none, so project-status.sh is skipped.

### 2026-12-14 08:27 before 6. Brainstorming

Read: brainstorming.md, categories.md, docs/issue-workflow/README.md (the after table, the commit and PR body rules), epic #34.

Play-back: for an issue with a numeric goal like "faster/smaller", so that the wrong thing is not measured, decide first what is measured in which situation, and record the values before and after the change with the same method. Where it touches: brainstorming step 6 done criteria, the common paragraph of categories.md, the README's after step 3 and the PR body rules.

Mismatches:
- README "the evidence contains only results actually obtained in after 1" → the after value is either measured again in the branch or measured by the user at PR review. Write an exception to this sentence.
- The after value the user measures is received at after step 3, so the after 3 row gets the request, and after 4 gets adding it to the PR body. The number of stopping places does not grow.

Questions to ask: none (at registration the user decided to receive the after value at PR review).

Implementation: the rule body lives in one place, the common paragraph of categories.md; brainstorming and the README point to it. Rejected alternative: adding a step to each of the three category sections (the same content three times).

To make:
- brainstorming.md step 6 done criteria: a numeric goal item; step 2 play-back: a situation comparison
- categories.md common paragraph "If there is a numeric goal, measure before changing"
- README after 3·4 and the PR body "Evidence" sentence
Not to make: a measurement script, changes to the diagram or README summary (the step boxes do not change)
Done criteria: the 6 done criteria of issue #35
Category: DOCS. Only documents change.

### 2026-12-14 08:27 before 7. Confirm the category

DOCS (same as the issue).

### 2026-12-14 08:27 before 8. Check past records

A Korean grep for "measure\|measurement\|before value" (originally Korean) in work_history → none. 0008-real-check.md, which added the real check rule, is the model for the same approach (the rule in categories.md, one line in the README PR body).

### 2026-12-14 08:27 before 9. Write the plan

1. categories.md common paragraph → check: the numeric goal paragraph reads as applying to FEAT·FIX·REFACTOR
2. brainstorming.md steps 2 and 6 → check: target value, what, in which situation, with which data
3. README after 3·4 rows, the evidence sentence, the PR body Evidence → check: grep "after value" (originally Korean)
4. Check there are no specific tool names, run and check

### 2026-12-14 08:27 DOCS 1. Write the documents

- categories.md: common paragraph "If there is a numeric goal, measure before changing" (FEAT·FIX·REFACTOR, make it measurable → before value → after value with the same method, when only the user can measure: brainstorming step 4 / after step 3)
- brainstorming.md: step 2 play-back gets finding the situation in which the user experiences the number; step 6 done criteria get target value, what, in which situation, with which data
- README.md (docs/issue-workflow): after 3 gets the request to measure, after 4 gets adding the received value to the PR body, the evidence exception sentence, and the PR "Evidence" gets the before and after values and how they were measured

### 2026-12-14 08:28 after 1. Tests and checks pass

scripts/tests/work_history.test.sh → 20 passed, 0 failed. bash -n on both scripts → no errors.
Files and functions deleted or renamed: none. Outputs: the "way to measure" item in brainstorming's done criteria → it is in brainstorming.md step 6.
Specific tool names: none in the added sentences. The step boxes did not change, so the diagram, README and snippet summaries stay as they are.

### 2026-12-14 08:30 after 2. Commit · push · PR

Committed and pushed. PR https://github.com/timonPark/issue-harness/pull/39

### 2026-12-14 08:39 after 3. PR review

The user approved with "Merge it".

### 2026-12-14 08:40 after 4. Merge

pr view 39 → MERGEABLE. After gh pr merge 39 --squash, state → MERGED.

### 2026-12-14 08:40 after 5. Retrospective

None.

Not raised:
- When writing the PR body I included an unneeded `cat > /tmp/pr35.md`, and the command stopped waiting for input: my mistake. It is a command mistake unrelated to the documents, and nothing remains affected except an empty file that was deleted.

### 2026-12-14 08:40 after 6. Final record

PR #39 merged. The rule for the way to measure and before and after values in issues with a numeric goal is in main.

### 2026-12-14 11:55 Translation

Translated from Korean (#51). Original: ko branch.
