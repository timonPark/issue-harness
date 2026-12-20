# #76 work_history.sh rejects Hangul in records

| Item | Value |
|---|---|
| Issue | https://github.com/timonPark/issue-harness/issues/76 |
| Branch | issue/76-hangul-guard |
| Category | FEAT |
| Started | 2026-12-20 17:56 |
| Finished | 2026-12-20 18:04 |
| PR | https://github.com/timonPark/issue-harness/pull/84 |

## Pauses

| Paused at | Reason | Resumed at |
|---|---|---|
| 2026-12-20 17:57 | FEAT 1. Asked the user how to run the Linux check (Docker was not running) | 2026-12-20 17:57 |
| 2026-12-20 18:01 | after 3. Waiting for PR review | 2026-12-20 18:03 |

## History

### 2026-12-20 17:56 before 1. Receive the issue identifier

#76. Given by the user in this session (sub-issue of epic #75, run in parallel with #77 and #79).

### 2026-12-20 17:56 before 2. Read the issue

Title as above, label FEAT, no milestone, no blockers, parent epic #75.

### 2026-12-20 17:56 before 3. Create the branch

Original folder /Users/.../issue-workflow on main (only an untracked .claude/issue-briefs/, left untouched). Created issue/76-hangul-guard from origin/main in ../issue-workflow-76-hangul-guard.

### 2026-12-20 17:56 before 4. Go into the worktree

In the worktree, on issue/76-hangul-guard.

### 2026-12-20 17:56 before 5. Create the record · mark in progress

Created this record. The "GitHub project" setting is none, so project-status.sh is skipped.

### 2026-12-20 17:56 before 6. Brainstorming

- Read: scripts/work_history.sh, scripts/tests/work_history.test.sh, work_history/README.md ("Commands that create and edit"), mistake book entries 2, 5, 8, categories.md FEAT.
- Now: only `new`'s English name is checked for characters; title, step name, body, reason and value accept anything.
- How to detect, portably: `LC_ALL=C awk` matching UTF-8 byte ranges, so it depends neither on the locale nor on bash 3.2 regex (entry 8's `grep -P` with byte ranges matched nothing on macOS). Prototype checked on macOS awk 20200816: Hangul syllable, compatibility jamo and jamo matched; `→ · — ≤` and CJK/kana did not.
- Ranges: syllables (U+AC00–D7A3), jamo (U+1100–11FF), compatibility jamo (U+3130–318F), and also jamo extended A/B (U+A960–A97F, U+D7B0–D7FF). Asked the user about extended A/B, recommending to include them; the user agreed.
- Behaviour: every text argument is checked before anything is written; the error says the record must be in English and shows the field and the offending line.
- Not to make: other scripts (CJK, kana), files written without the script, the ko branch.
- Means of verification: new test cases with real Hangul seen failing before the check; the test script on macOS awk and in a Linux container with gawk, mawk and busybox awk; the issue's manual append run.
- Done criteria: the seven in the issue.

### 2026-12-20 17:56 before 7. Confirm the category

FEAT, same as the label.

### 2026-12-20 17:56 before 8. Check past records

Overlap: 0028-history-new.md (added `new` and its argument checks; the refusals and their tests follow its pattern), 0072-claude-rules-count.md (after 2 correction and after 5: `LC_ALL=C grep -P` with byte ranges matched nothing on macOS; a Hangul check in "Run and check" was withdrawn because records are written after after 1; this issue checks at write time instead). 0058-readme-no-hangul.md is about README text, not records.

### 2026-12-20 17:56 before 9. Write the plan

FEAT:
1. TDD: add tests with real Hangul for append (body, step name), new (title), pause (reason), set (value): each fails, prints the offending line, leaves the file as it was or creates none; and a test that `→ · — ≤` text is accepted. Run and see the Hangul tests fail. Check: test output.
2. Implement `reject_hangul <field> <text>` in scripts/work_history.sh with `LC_ALL=C awk` byte ranges; call it before any write in every command. Check: tests pass.
3. Document the refusal in work_history/README.md next to the other refusals; update the script header comment.
4. Run the tests in a Linux container with gawk, mawk and busybox awk. Check: same pass count.
5. Real check: no external dependency; run the issue's manual append command once.
6. Code review with a Claude Code subagent, verify, apply.

### 2026-12-20 17:58 FEAT 1. TDD

- Tests first (scripts/tests/work_history.test.sh): seven new checks with real Hangul text: append body (offending line shown), append step name, compatibility jamo and conjoining jamo, pause reason, set value, new title (no file created), and one that `→ · — ≤` text is accepted by append and pause.
- Run before the check existed: 22 passed, 6 failed (the six Hangul checks; the acceptance check passed as expected).
- Implementation (scripts/work_history.sh): `reject_hangul <what> <text>` pipes the text to `LC_ALL=C awk` with a byte-range regex (syllables and jamo extended B U+AC00–D7FF, jamo U+1100–11FF, compatibility jamo U+3130–318F, jamo extended A U+A960–A97F) and fails with "The record must be in English. Hangul in the <what>: <line>". Called before any write in new (title), append (step name, body), pause (reason) and set (value). Header comment updated.
- Run after: 28 passed, 0 failed on macOS (awk 20200816, bash 3.2).
- Linux: Docker was not running; asked the user, who chose to start Docker (pause row). Ran the test script read-only in debian:stable-slim with gawk 5.2.1 and mawk 1.3.4 (each as `awk` first in PATH, LANG=C.UTF-8) and in alpine:3.20 with busybox awk: 28 passed, 0 failed in each.
- work_history/README.md: the refusal described under "Commands that create and edit", next to the other refusals.

### 2026-12-20 17:58 FEAT 3. Real check

No external dependency. Ran the issue's "How to verify" by hand below in after 1.

### 2026-12-20 17:58 FEAT 2. Tests and checks pass

Written after FEAT 3 by mistake (order slip; FEAT 3's entry was written ahead of this one). Run now: `scripts/tests/work_history.test.sh` → 28 passed, 0 failed, none skipped; `bash -n scripts/work_history.sh scripts/project-status.sh` → no output (pass).

### 2026-12-20 17:58 FEAT 3. Real check

Correction to the FEAT 3 entry above: the manual run was done now, not in after 1. The issue's "How to verify": in a temporary WORK_HISTORY_DIR, `new 5 demo` then `append 5 "x" -` with a plain line and a line of Korean on standard input → exit 1, "The record must be in English. Hangul in the body: <the Korean line>", and `cmp` with a copy taken before → unchanged.

### 2026-12-20 18:01 FEAT 4. Code review

| Tool | Model | Time |
|---|---|---|
| Claude Code subagent | claude-opus-5-5 | about 68 s |

### 2026-12-20 18:01 FEAT 5. Verify the review

| Tool | File:line | Finding | Verdict | Checked / reason not valid |
|---|---|---|---|---|
| Claude Code | scripts/work_history.sh:30 | awk `exit` after the first match can SIGPIPE `printf` under pipefail for a long text: exit 141, no message | valid | Reproduced: Hangul first line + 20000 plain lines → exit 141, no message |
| Claude Code | scripts/work_history.sh:22-25 | Halfwidth Hangul jamo (U+FFA0–FFDC) not matched | not valid | Out of scope: the issue names syllables, jamo and compatibility jamo; README lists exactly those |
| Claude Code | scripts/work_history.sh:56 | `new`'s url not checked | not valid | The issue lists the title only, and the README sentence names the checked texts explicitly |
| Claude Code | scripts/tests/work_history.test.sh:159-175 | No tests at range edges: CJK, kana, bopomofo accepted; jamo extended A/B rejected | valid | Checked: neither was in the suite |
| Claude Code | scripts/tests/work_history.test.sh:164 | Conjoining jamo case expects "ok", which proves nothing about the shown line | valid | Checked: "ok" is in almost any output |
| Claude Code | work_history/0076-hangul-guard.md | Stopping to ask about Docker is not one of the four stops | not valid | This session's instructions say to ask the user at decision points; starting Docker changes the user's machine |
| Claude Code | work_history/0076-hangul-guard.md | FEAT 3 entry before FEAT 2 | not valid (nothing to change) | Already corrected by a later entry; history is not rewritten |

### 2026-12-20 18:01 FEAT 6. Apply

- scripts/work_history.sh: `reject_hangul` reads the text with a here-string and keeps reading after the first match (a flag instead of `exit`), so no SIGPIPE.
- Tests: new "long body with Hangul on its first line still shows the message"; the jamo check now expects the shown line itself and also covers jamo extended A (U+A960) and B (U+D7B0); new "CJK, kana and bopomofo next to the Hangul ranges are accepted" (U+65E5, U+3042, U+3105, U+3190, U+FF71). `hangul_fails` resets the record first so a wrongly accepted text does not fail later checks.
- My own slip while adding the neighbour test: first used U+318F, which is inside the compatibility jamo block; the test failed and was replaced with U+3190.
- Seen failing (implementation copied to the scratchpad, mutated, restored, `cmp` identical each time): back to `printf | awk ... exit` → "long body ... still shows the message" failed; extended A range removed → "append rejects compatibility jamo, conjoining jamo and jamo extended A and B" failed (alone, after the reset fix); compatibility jamo ranges widened to all of E3 84 / E3 86 → "CJK, kana and bopomofo ... are accepted" failed.
- Run now: macOS 30 passed, 0 failed; Linux gawk, mawk, busybox awk 30 passed, 0 failed each.

### 2026-12-20 18:01 after 1. Tests and checks pass

Run now: `scripts/tests/work_history.test.sh` → 30 passed, 0 failed, none skipped; `bash -n scripts/work_history.sh scripts/project-status.sh` → no output (pass). Linux (FEAT 6, same code): gawk, mawk, busybox awk 30/0 each.
- No files or functions deleted or renamed. Outputs: none in the issue.
- No workflow document or rule changed (work_history/README.md gains a description of script behaviour, not a workflow rule), so no grading. Diagrams, README summaries and the snippet are unaffected: no step changed.
- Hangul check of this record with the script's own byte regex: no match.

### 2026-12-20 18:01 after 2. Commit · push · PR

PR: https://github.com/timonPark/issue-harness/pull/84 (body starts with "Refs #76").

### 2026-12-20 18:03 after 3. PR review

PR https://github.com/timonPark/issue-harness/pull/84. Said "no screen change". The user asked why there is no ko PR; answered from epic #75 and the issue (main only) and checked origin/ko: its snippet has no "Language" rule (records are Korean there) and its work_history.sh already differs (Korean messages). The user approved the merge.

### 2026-12-20 18:03 after 4. More work or merge

No more feedback. Merging after mergeable is MERGEABLE (checked separately, not chained; mistake book 12), with an explicit -R (mistake book 7).

### 2026-12-20 18:04 after 5. Retrospective

Proposals: none.

Not raised:
- FEAT 3 entry written before FEAT 2, saying the manual check would run "in after 1" (corrected by later entries): my mistake; the FEAT step order in categories.md and the "Record" rule would have avoided it. Added to the mistake book as entry 14.
- Stopped to ask the user how to run the Linux check when Docker was not running: the Linux run was my own extra check (not in "Run and check"), and this session's instructions say to ask at decision points; happened once, no grounds to recur.
- A test mutation cascaded into unrelated failures because the Hangul checks shared one record: found and fixed in FEAT 6 (each check resets the record); a test design slip inside this issue, nothing in the environment to change.
- Mistake book entries 2, 5, 8 and 13 (Hangul in records): text written through scripts/work_history.sh is now refused at write time on main. Not graded: this issue changed a script and its description, not a workflow document or rule, so no "blocked" line is added.

### 2026-12-20 18:04 after 6. Final record

PR #84 merged (squash, bb9c939). scripts/work_history.sh on main now refuses Hangul in every text it writes; tests 30/0 on macOS and on Linux gawk, mawk and busybox awk. Mistake book entry 14 added.
