# #48 Translate workflow docs, diagrams, snippet, skills and CLAUDE.md to English; add the always-English rule

| Item | Value |
|---|---|
| Issue | https://github.com/timonPark/issue-harness/issues/48 |
| Branch | issue/48-docs-english |
| Category | DOCS |
| Started | 2026-12-14 10:51 |
| Finished | 2026-12-14 11:32 |
| PR | https://github.com/timonPark/issue-harness/pull/54 |

## Pauses

| Paused at | Reason | Resumed at |
|---|---|---|
| 2026-12-14 10:57 | after 3. Waiting for PR review | 2026-12-14 11:32 |

## History

### 2026-12-14 10:51 before 1. Receive the issue identifier

#48. The user said "Yes, proceed with #48". Sub-issue 3 of #45.

### 2026-12-14 10:51 before 2. Read the issue

Title "Translate workflow docs, diagrams, snippet, skills and CLAUDE.md to English; add the always-English rule", label DOCS, no milestone, blocked by #46 and #47 (both CLOSED), two comments (stage names from #46; field names from #47), epic #45.

### 2026-12-14 10:51 before 3. Create the branch

Working tree clean. Original branch main. Created issue/48-docs-english from latest main.

### 2026-12-14 10:51 before 4. Check out

git branch --show-current → issue/48-docs-english

### 2026-12-14 10:51 before 5. Create the record · mark in progress

Created with scripts/work_history.sh new. No GitHub project, so project-status.sh skipped.

### 2026-12-14 10:57 before 6. Brainstorming

Written after the documents step (late; the brainstorming itself was done before writing, this entry was not added at the time).
Read: all files in scope, the two comments on #48, epic #45 glossary.
Play-back: translate docs/issue-workflow (6), docs/diagrams (3), CLAUDE-snippet.md, the three skills and CLAUDE.md to English without changing any rule, step number or stop; add the always-English rule; use #46's record names and stage names and #47's field names.
Decisions (implementation side):
- Settings item names: Default branch, Read first, Glossary, Unconfirmed facts, Run and check, Review server, Code rules, User-only decisions, Riskiest failure, Irreversible actions, Structure review scope, GitHub project, Milestones, Gates, Code review tools. Value "none".
- Template section names: Problem, Solution, User stories, Implementation decisions, Testing decisions, Constraints for all, Easily missed cases, Out of scope, It fails if, Notes; Epic, Now, What to make, Done criteria, Inputs and outputs, How to verify, Out of scope.
- PR and commit sections: Changes, Evidence, Risk if merged now.
- The language rule is in CLAUDE-snippet.md ("Language") and in the workflow README's whole-workflow rules.
- The CLAUDE.md code rule "README.md changes go to every README.*.md" (#49's out-of-scope line) is added here, since CLAUDE.md is translated here.
Gaps: the Korean README.md still names the snippet section and settings items; after 1's rule (renamed names in first-read documents) requires fixing those names now; #49 translates the rest.
Means of verification: Hangul grep on the files in scope; link and anchor check; stage names compared with records 0046/0047.
Questions: none. Category: DOCS.

### 2026-12-14 10:57 before 7. Confirm the category

DOCS (same as the issue). Written late with before 6.

### 2026-12-14 10:57 before 8. Check past records

0046, 0047: same epic; stage names and field names come from them.

### 2026-12-14 10:57 before 9. Write the plan

1. docs/issue-workflow, one file at a time  2. diagrams  3. skills  4. snippet, CLAUDE.md  5. Hangul grep, links  6. renamed names in README.md  7. grading

### 2026-12-14 10:57 DOCS 1. Write the documents

Translated: docs/issue-workflow/README.md, brainstorming.md, categories.md, code-review.md, registration.md, structure-review.md; docs/diagrams/issue-workflow.md, issue-registration.md, structure-review.md; .claude/skills/issue, issue-new, structure; CLAUDE-snippet.md (with a "Language" section); CLAUDE.md (with the ko branch note and the README translations rule).
Rules, step numbers, stops and yellow boxes unchanged. Anchor README.md#after-common matches "## after (common)".
README.md (still Korean): the snippet section name and the settings item names it quotes were switched to the English names (8 places), because they were renamed here.

### 2026-12-14 10:57 after 1. Tests and checks pass

scripts/tests/work_history.test.sh → 21 passed, 0 failed. bash -n both scripts → no errors.
Hangul grep (count) on docs, CLAUDE-snippet.md, CLAUDE.md, .claude → 0 in every file.
Links: every relative link target exists; the one anchor (README.md#after-common) matches the heading.
Renamed names (snippet section, settings items): searched README.md and fixed 8 places; none left.
Output: English document titles and step names → in docs/issue-workflow.
Stops: still four in the README rules and the snippet; diagram class wait line unchanged.

Grading (this issue changed workflow documents and CLAUDE.md):

| Entry | Mistake | Changed | Verdict | Reason |
|---|---|---|---|---|
| 1 | Changed the flow without updating diagrams and README summaries | CLAUDE.md code rules (translated, same meaning) | not blocked | The rule is the same as before; translation adds no new check |
| 2 | Wrote Hangul into an English record | CLAUDE-snippet.md "Language", workflow README rules | not blocked | It was already required by the epic when the mistake happened; a written rule alone did not prevent it |
| 3 | Relied on zsh word splitting | none related | none | Not about the workflow documents |

### 2026-12-14 10:57 after 2. Commit · push · PR

Committed and pushed. PR https://github.com/timonPark/issue-harness/pull/54. Commented on #49 with the settings item names.

### 2026-12-14 11:32 after 3. PR review

The user approved with "Yes, please merge".

### 2026-12-14 11:32 after 4. Merge

pr view 54 → MERGEABLE. After gh pr merge 54 --squash, state → MERGED.

### 2026-12-14 11:32 after 5. Retrospective

None.

Not raised:
- Wrote before 6–9 after the documents step: my mistake; the "Record" rule already says to add an entry when each step ends. Added to the mistake book as entry 4.

### 2026-12-14 11:32 after 6. Final record

PR #54 merged. Workflow documents, diagrams, snippet, skills and CLAUDE.md are English on main, with the always-English rule.
