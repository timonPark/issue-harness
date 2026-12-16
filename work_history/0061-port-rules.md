# #61 Test-reproduced FIX, REFACTOR criteria, recommendation first (main and ko)

| Item | Value |
|---|---|
| Issue | https://github.com/timonPark/issue-harness/issues/61 |
| Branch | issue/61-port-rules |
| Category | DOCS |
| Started | 2026-12-16 10:01 |
| Finished | 2026-12-16 10:08 |
| PR | https://github.com/timonPark/issue-harness/pull/62 (main), https://github.com/timonPark/issue-harness/pull/63 (ko) |

## Pauses

| Paused at | Reason | Resumed at |
|---|---|---|
| 2026-12-16 10:03 | after 3. Waiting for PR review | 2026-12-16 10:07 |
| 2026-12-16 10:07 | after 3. Waiting for review of the ko PR #63 | 2026-12-16 10:08 |

## History

### 2026-12-16 10:01 before 1~9. Read the issue · branch · record · brainstorming · category · past records · plan

- The user asked to bring only the fitting workflow rules from dojo-breaker into the template, on `main` first and then the Korean version on `ko`. Epic #60, sub-issue #61 (DOCS).
- Chosen: dojo-breaker #91 (test-reproduced FIX), #96 (REFACTOR criteria), #102 (recommendation first). Not chosen: #120 (one project's check scope; the "Run and check" setting already covers it).
- Past records: 0048·0049 (translation; README copies change together), 0043 (diagram sync).
- Plan: edit snippet, workflow README, categories, registration, structure-review, diagrams, structure skill, CLAUDE.md, five READMEs on `main`; PR; then the same in Korean on `ko`; PR to `ko`.

### 2026-12-16 10:02 DOCS 1 · after 1. Write the documents · checks

- main: test-reproduced FIX does not stop (snippet, workflow README, categories, processing diagram, five README summaries); REFACTOR "same behavior" criterion (registration); recommendation first (snippet rule, structure-review steps 4·5 and report "Recommendation" section, structure diagram, structure skill, five README diagrams and decision-point line); `CLAUDE.md` and five READMEs: `ko` receives the Korean version of `main`'s changes ("before translation" dropped).
- The README processing diagram keeps "wait for reproduction → fix" as a compact summary; the exception is in the text and in docs/diagrams.
- Run and check: work_history.test.sh 21 passed, 0 failed; bash -n passed.

### 2026-12-16 10:03 after 2. Commit · push · PR

- main: PR #62. ko: the Korean version of the same change on a branch from `ko`, PR #63 (base `ko`); its `CLAUDE.md` gets the line that `ko` receives the Korean version of `main`'s changes. ko checks: work_history.test.sh 20 passed, 0 failed; bash -n passed; no old wording left.
- This record stays on `main` only.

### 2026-12-16 10:07 after 3~4. PR review · merge (main)

- The user asked to merge the `main` PR. #62 squash-merged. The `ko` PR #63 still waits for review.

### 2026-12-16 10:08 after 3~6. PR review (ko) · merge · retrospective · final record

- The user asked to merge the `ko` PR. #63 squash-merged into `ko`.
- Retrospective: none (the `ko` rule, the cause of the extra branch work, is now written in CLAUDE.md on both branches).
- Result: the three rules are on `main` (PR #62) and their Korean version on `ko` (PR #63). Epic #60's only sub-issue is closed, so the epic closes too.
