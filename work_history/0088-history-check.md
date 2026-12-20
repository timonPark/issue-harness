# #88 work_history.sh check: scan whole records and the mistake book for Hangul

| Item | Value |
|---|---|
| Issue | https://github.com/timonPark/issue-harness/issues/88 |
| Branch | issue/88-history-check |
| Category | REFACTOR |
| Started | 2026-12-20 18:26 |
| Finished | 2026-12-20 18:57 |
| PR | https://github.com/timonPark/issue-harness/pull/89 |

## Pauses

| Paused at | Reason | Resumed at |
|---|---|---|
| 2026-12-20 18:29 | after 3. Waiting for PR review | 2026-12-20 18:57 |

## History

### 2026-12-20 18:26 before 1-4. Issue, worktree

- Issue #88, label REFACTOR, no milestone, no blockers. Parent epic #87, registered from the structure review of 2026-12-20 (candidate 1), which the user accepted and asked to start right away.
- Worktree ../issue-workflow-88-history-check on branch issue/88-history-check from origin/main (573fe20).
- GitHub project setting is none: project-status.sh skipped.

### 2026-12-20 18:26 before 6. Brainstorming

Play back: records must be in English; #76 made the writing commands of work_history.sh refuse Hangul, but the mistake book is written by hand (work_history/README.md "Entries are added by hand") and final-record corrections were made by hand (13bffdb, 573fe20). Entries 13 and 16 are Hangul recurrences after the check existed. Add `check <file>...` that scans whole files with the same function, and have the workflow run it before committing record or mistake book changes.

Found while reading: four earlier records (0065, 0069, 0077, 0079) already contain Hangul (quoted ko PR titles and section names); mistakes.md has none. So the workflow must run `check` on this issue's record and the mistake book only, not on all of work_history/, or every later issue would fail on old records. Earlier history is never changed, so those stay.

- What to make: `scripts/work_history.sh check <file>...` (output from the issue's "Inputs and outputs"); one shared check function; work_history/README.md documents it; one rule in docs/issue-workflow/README.md "Record" that runs it on the record and the mistake book before each commit that includes them.
- What not to make: fixing the old records; a check over all of work_history/; ko branch; other structure review candidates.
- Done criteria: as in the issue (Hangul anywhere in a long file reported with file, line number and line; several files; clean files exit 0 silently; missing file fails; nothing changed; existing tests pass unchanged; docs updated; Run and check passes).
- Means of verification: new cases in scripts/tests/work_history.test.sh with real Hangul text, seen failing before the code exists; Run and check.
- Category: REFACTOR kept. The check function already exists; this gathers the language knowledge into one command that both the script and the hand-edit path use.
- Implementation: `check` does not need an issue number, so it is dispatched before find_record like `new`. Output per offending file: `<file>:<line>: <text>`. Rejected: checking every file in work_history/ (old records would fail forever).
- Nothing only the user can decide: no stop.

### 2026-12-20 18:26 before 7-9. Category, past records, plan

- Category REFACTOR.
- Past records: 0076-hangul-reject.md (the check this builds on; same test style with hangul_fails and real Hangul), 0028-history-new.md (adding a command to work_history.sh).
- Plan:
  1. Tests first: add check cases to work_history.test.sh and run them to see them fail (check: run the test script, new cases fail, old ones pass).
  2. Refactor reject_hangul into a function that reports a line number, add the `check` command before find_record (check: all tests pass).
  3. Document `check` in work_history/README.md and add the rule to docs/issue-workflow/README.md "Record" (check: read; grade with the mistake book).
  4. Run and check.
- Size judgement: just right. One small command reusing the existing function and one rule line; no new files, no settings.

### 2026-12-20 18:26 before 8. Correction

The past record named in "before 7-9" as 0076-hangul-reject.md is 0076-hangul-guard.md.

### 2026-12-20 18:28 REFACTOR 1. Refactor

- Tests first: 6 check cases added to scripts/tests/work_history.test.sh. Before the code: `scripts/tests/work_history.test.sh` → 32 passed, 4 failed (the 4 check cases that need the command; "never changes a file" and "usage" passed already because the old usage failure also fit).
- scripts/work_history.sh: `first_hangul` (line number and line of the first Hangul line, files or stdin) is now the one test; `reject_hangul` and the new `check_files` both use it. `check <file>...` is dispatched before the record lookup, like `new`.
- work_history/README.md: `check` in the command block, a bullet on what it prints and that old records are not rewritten, and a line under the mistake book.
- docs/issue-workflow/README.md "Record": run `check` on the record and the mistake book before every commit that includes them.
- README.md "What's inside" row for work_history.sh, and the same row in README.ko/ja/zh/la.md.
- Tried on real files: `check work_history/mistakes.md work_history/0088-history-check.md` → exit 0; `check work_history/0079-skill-allowed-tools.md` → reports line 111 and fails.

### 2026-12-20 18:28 REFACTOR 2. Tests and checks pass

`scripts/tests/work_history.test.sh` → 36 passed, 0 failed. `bash -n scripts/work_history.sh scripts/project-status.sh` → no output, exit 0. No skipped tests.

### 2026-12-20 18:29 REFACTOR 3. Code review

| Tool | Model | Time |
|---|---|---|
| Claude Code subagent | Opus 5.5 (same as the session) | 37 s |

### 2026-12-20 18:29 REFACTOR 4. Verify the review

| Tool | File:line | Finding | Verdict | Checked / reason not valid |
|---|---|---|---|---|
| Claude Code | scripts/tests/work_history.test.sh:194 | The "several files" test has only one file with Hangul, so a loop that stops at the first bad file passes | valid | Only $DIRTY had Hangul among $CLEAN, $DIRTY, $RECORD |
| Claude Code | docs/issue-workflow/README.md:90 | after 6 "Final record" does not mention check; entries 13 and 16 were final-record commits | valid | The rule was only in the general "Record" bullet |
| Claude Code | scripts/work_history.sh:48 | A directory is reported as "No such file" | valid | `-f` is false for a directory |
| Claude Code | CLAUDE-snippet.md:22 | The snippet does not mention check | not valid | No workflow step or flow changed; the snippet points to work_history/README.md, which documents check |

### 2026-12-20 18:29 REFACTOR 5. Apply

- Test: added a second file with Hangul (dirty2.md) to the several-files case, asserting both prefixes; added a case for a path that is not a regular file.
- Seen failing: copied work_history.sh to the session's scratchpad, added `break` after the first bad file in check_files → "check on several files reports each file with Hangul and fails" FAIL and "check reports a path that is not a regular file" FAIL (35 passed, 2 failed); restored from the copy, `cmp` equal.
- work_history.sh: a missing path says "No such file", any other non-regular path says "Not a file".
- docs/issue-workflow/README.md after 6: commit the final record and mistake book entries after `check` passes.

### 2026-12-20 18:29 after 1. Tests and checks pass

- `scripts/tests/work_history.test.sh` → 37 passed, 0 failed. `bash -n scripts/work_history.sh scripts/project-status.sh` → exit 0. No skipped tests.
- No file or function was deleted or renamed (reject_hangul kept; first_hangul and check_files are new).
- Output from brainstorming: `scripts/work_history.sh check <file>...` exists.
- `check work_history/0088-history-check.md work_history/mistakes.md` → exit 0.
- Grading (workflow documents changed):

| Entry | Mistake | Changed | Verdict | Reason |
|---|---|---|---|---|
| 2 | Hangul in an English record | Record rule and after 6 run check before committing | blocked | check fails on any Hangul in the record before the commit |
| 5 | Hangul in an English record again | same | blocked | same |
| 8 | Hangul, and trusted a check that could not match | same; check is tested with real Hangul | blocked | the check is the tested script, not a hand-written grep |
| 13 | Hangul while describing a Hangul check, hit filtered away | same | blocked | check prints the line and fails; nothing to filter |
| 16 | Hangul when naming a Korean setting, pushed in the same command as the check | same | not blocked | if check and push are chained with `;`, the push still runs; the documents say "after check passes" but do not forbid chaining |

### 2026-12-20 18:29 after 2. Commit, push, PR

PR: https://github.com/timonPark/issue-harness/pull/89

### 2026-12-20 18:57 after 3. PR review

The user asked whether ko needs this change; checked origin/ko (no English rule, records in Korean, no Hangul check in its script) and answered no. The user then asked whether ko could get English where Korean belongs; checked all 37 markdown files on origin/ko and found no Korean prose written in English (only commands, settings, paths, URLs and diagram code). The user then said to merge. No change to the PR.

### 2026-12-20 18:57 after 5. Retrospective

Proposals: none.

Not raised:
- Wrong past record file name in before 8 (mistake book 17): following before 8 ("Search work_history/") would have avoided it; my mistake.
- "Never happened on ko" after a partial check (mistake book 18): the snippet already says to report only what was run; my mistake.
- Mistake book 16 (check chained with push) is still not blocked by this issue: it happened once (#79), and after 6 now says to commit "after check passes"; no grounds yet that it recurs.

### 2026-12-20 18:57 after 6. Final record

Result: `scripts/work_history.sh check <file>...` is on main (#89). The workflow runs it on the record and the mistake book before every commit that includes them, including the final record. Tests: 37 passed, 0 failed at after 1. main only; ko writes records in Korean. Mistake book entries 17 and 18 added.
