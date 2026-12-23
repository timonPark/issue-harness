# Mistake book

## 1. Changed the flow of the text without updating the diagrams and README summaries

- Situation: #35 (how to measure a numeric goal) and #38 (mistake book), adding conditional steps to the workflow text. The step that decides "what not to make" in before 6 brainstorming
- What was done: judged that "the step boxes do not change" and did not update the processing diagram or the README's features and "What's inside". The user asked "Did you really update README.md, the diagrams and so on?", which found five missed places
- What should have been done: treat conditional steps (dotted lines) and new files as flow changes too, and check with grep that the change is visible in the diagrams, README and snippet summaries
- Source: 0035-measure-first.md before 6 · after 1, 0038-mistakes.md before 6, 0043-diagram-sync.md
- Rule that prevents it: CLAUDE.md code rule "When a workflow step or flow changes, change the diagrams in docs/diagrams/ and the summaries in README.md and CLAUDE-snippet.md together"

## 2. Wrote Hangul into a record that must be English

- Situation: #46, writing history entries while the epic #45 decision required English records (before 1, before 6, after 1)
- What was done: quoted the user's Korean words, wrote the literal Hangul grep range, and quoted an old Korean heading in English entries. The code review found two; the third was found by a Hangul grep before the PR
- What should have been done: translate quotes, describe checks in words ("Hangul grep"), and run a Hangul grep on the record before each commit
- Source: 0046-history-english.md REFACTOR 4, REFACTOR 5, after 1 (correction)
- Rule that prevents it: epic #45 "Implementation decisions" (records of this epic are English from the start)

## 3. Relied on word splitting in the zsh shell

- Situation: running shell commands from the agent's shell, which is zsh. #45 registration (sub-issue creation with an argument held in a variable), #47 REFACTOR 2 (fake gh calls in a loop)
- What was done: passed several arguments through one unquoted variable (`$3`, `$c`) and used a 0-based array index, as in bash. zsh did not split them: one issue was created without blockers and failed, and the loop ran the script with one argument
- What should have been done: pass arguments explicitly, use a function with "$@", or run the snippet with `bash -c`
- Source: 0047-project-fields.md REFACTOR 2; issue #45 registration (conversation)
- Rule that prevents it: none

## 4. Wrote history entries after the fact instead of at each step

- Situation: #48, a long translation; before 6 to before 9 were done but not recorded before starting the documents
- What was done: went from before 5 straight into translating, and wrote the before 6–9 entries after the documents step, marked as late
- What should have been done: add each entry when its step ends, before going on
- Source: 0048-docs-english.md before 6 ("Written after the documents step")
- Rule that prevents it: docs/issue-workflow/README.md "Rules for the whole workflow" → "Record"

## 5. Wrote Hangul into an English record again (recurrence of entry 2)

- Situation: #49, writing the brainstorming entry and the translation review table, which discussed Korean wording
- What was done: quoted the Korean words under review and the Korean language name directly in the English record; found by a Hangul grep after committing, fixed before the PR review answer
- What should have been done: describe Korean wording in English in records, and run the Hangul grep on the record before committing
- Source: 0049-readme-i18n.md after 3 (correction)
- Rule that prevents it: CLAUDE-snippet.md "Language"; docs/issue-workflow/README.md "Rules for the whole workflow" → "Language"

## 6. Narrowed the user's decision on my own and kept defending it

- Situation: #47 review and #49, keeping two Hangul lines in the English README although the user decided "main is English" (epic #45)
- What was done: accepted a reviewer's suggestion to keep the old Korean field names, added the exception in an issue comment without asking the user, and when the user asked why, explained and asked again instead of fixing it
- What should have been done: treat an exception to a user decision as the user's question (docs/issue-workflow/registration.md: decisions that narrow the requirements are asked, not made); when the user points it out, fix it
- Source: 0047-project-fields.md REFACTOR 4, 0049-readme-i18n.md before 6, 0058-readme-no-hangul.md before 1
- Rule that prevents it: docs/issue-workflow/registration.md "The epic is a record of decisions" (narrowing decisions are asked)

## 7. Promised a merge without checking a session hook that blocks it

- Situation: #65 after 4, working on this repository from a session started in another repository (krx-screener) that has a merge hook
- What was done: told the user both PRs would be merged on approval, then the hook blocked the merge three times (missing section, then the PR number looked up in the other repository), and asked the user to run the merge by hand
- What should have been done: before asking for merge approval, check which hooks the session loads and whether they apply to this repository's merge; pass `-R <owner>/<repository>` to merge commands run from outside the repository
- Source: 0065-skipped-not-pass.md after 4, after 5
- Rule that prevents it: none

## 8. Wrote Hangul into an English record again and trusted a check that could not match (recurrence of entries 2 and 5)

- Situation: #72 after 2, recording the ko PR, which quoted the ko section title
- What was done: wrote the Korean title in the record; the check run before committing (`LC_ALL=C grep -P` with byte ranges) matches nothing on macOS, so it passed. Found by a working grep before committing; the same grep then showed the mistake already in 0065 and 0069
- What should have been done: describe Korean wording in English, and check with a pattern confirmed to match (try it on a known Hangul line first)
- Source: 0072-claude-rules-count.md after 2 (correction), after 5
- Rule that prevents it: CLAUDE-snippet.md "Language"; docs/issue-workflow/README.md "Rules for the whole workflow" → "Language"

## 9. Chose a branch name that collides with an existing branch, and the failed checkout overwrote the work tree

- Situation: #72 after 2, creating the ko PR branch from origin/ko
- What was done: `git checkout -b ko/72-claude-rules-count origin/ko`; git refused the ref because a local branch `ko` exists, but had already written origin/ko's files into the current branch's work tree and index. Restored with `git reset --hard HEAD` since all work was pushed
- What should have been done: follow the past record checked in before 8 (0069 used `issue/69-claude-md-size-ko`)
- Source: 0072-claude-rules-count.md after 2 (ko PR)
- Rule that prevents it: none

## 10. Wrote "Closes" in a PR body, which would close the issue at merge before the final record

- Situation: #72 after 2, the main PR body
- What was done: started the body with "Closes #72"; noticed and changed it to "Refs #72" before review
- What should have been done: use "Refs" like earlier PRs (#70), since after 7 closes the issue after the final record
- Source: 0072-claude-rules-count.md after 2 (main PR)
- Rule that prevents it: none

## 11. Switched branches with the PR url still uncommitted in the record

- Situation: #78 after 2, going from the main PR to the ko PR
- What was done: set the PR url in the record with work_history.sh, then switched to a new branch from origin/ko; git refused because the change would be overwritten. Committed it first, nothing lost
- What should have been done: commit and push the PR url right after setting it, as after 2 says, before doing anything else
- Source: 0078-worktree-per-issue.md after 2 (ko PR)
- Rule that prevents it: docs/issue-workflow/README.md after 2 ("Write the PR url in the record and commit and push that too")

## 12. Merged after a mergeable check that did not say MERGEABLE

- Situation: #78 after 4, merging the main PR
- What was done: chained `gh pr view --json mergeable` and `gh pr merge` with `&&`; the view printed UNKNOWN but exits 0, so the merge ran. GitHub accepted it
- What should have been done: read the mergeable value first and merge only when it is MERGEABLE, in a separate command
- Source: 0078-worktree-per-issue.md after 4
- Rule that prevents it: docs/issue-workflow/README.md after 4 ("wait until ... MERGEABLE")

## 13. Wrote Hangul into an English record while describing a Hangul check, and filtered the check's hit away (recurrence of entries 2, 5 and 8)

- Situation: #77 after 5, writing the retrospective entry
- What was done: quoted the awk character range (two Hangul syllables) in the entry body; the check run before the commit piped its result through `grep -v` on that same range, so the only hit was hidden and the record was pushed to main
- What should have been done: describe the range in English ("a Hangul syllable range") and run the check without filtering its output
- Source: 0077-plan-size-judgement.md after 5, after 6 (correction)
- Rule that prevents it: CLAUDE-snippet.md "Language"; docs/issue-workflow/README.md "Rules for the whole workflow" → "Language"

## 14. Wrote a history entry for a later step before the step in front of it

- Situation: #76 FEAT 2 and FEAT 3, after TDD
- What was done: wrote the "FEAT 3. Real check" entry right after FEAT 1, saying the manual check would be run later in after 1, then wrote FEAT 2 and a FEAT 3 correction after it
- What should have been done: finish and record FEAT 2 (tests and checks pass), then run the real check and record FEAT 3 with its result
- Source: 0076-hangul-guard.md FEAT 3, FEAT 2, FEAT 3 (correction)
- Rule that prevents it: docs/issue-workflow/categories.md FEAT steps; docs/issue-workflow/README.md "Rules for the whole workflow" → "Record"

## 15. Listed a skill's allowed commands from the backticked commands only

- Situation: #79 CHORE 1, writing `allowed-tools` for `/issue` and `/issue-new`
- What was done: grepped the documents for commands in backticks and listed those, so `gh pr edit` (after 4, merge conflicts), `gh issue edit` (before 7) and `gh label list`/`create` (registration Publish 2) were missing, and `git push *`, `git branch *`, `gh pr merge *` allowed force pushes and deleting the default branch
- What should have been done: walk every step that acts (including ones described only in words) and write each command in the narrowest form the documents use
- Source: 0079-skill-allowed-tools.md CHORE 1 (code review entry)
- Rule that prevents it: none (code review caught it)

## 16. Wrote Hangul into an English record when naming a Korean setting, and pushed in the same command as the check (recurrence of entries 2, 5, 8 and 13)

- Situation: #79 after 2, recording the ko PR; after 6, pushing the final record
- What was done: quoted the ko branch's Korean name of the "Run and check" setting in the history entry; the worktree's work_history.sh predated #76, so nothing refused it; the Hangul grep before the final commit was chained with the commit and push, so its hit did not stop them
- What should have been done: name the setting in English ("the ko name of the Run and check setting"), and run the check as its own command before committing
- Source: 0079-skill-allowed-tools.md after 2 (ko PR), after 6 (correction)
- Rule that prevents it: CLAUDE-snippet.md "Language"; scripts/work_history.sh Hangul refusal (#76) for worktrees branched after it

## 17. Named a past record file in the plan without checking that it exists

- Situation: #88 before 8, writing the overlapping past records into the history
- What was done: wrote 0076-hangul-reject.md from memory; the file is 0076-hangul-guard.md. Found right after by listing work_history/ and corrected in a new entry
- What should have been done: list or search work_history/ first and copy the file names from the result, as before 8 says ("Search work_history/")
- Source: 0088-history-check.md before 7-9, before 8 (correction)
- Rule that prevents it: docs/issue-workflow/README.md before 8

## 18. Stated "it never happened" after checking only part of the files

- Situation: #88 after 3, answering whether the ko branch could get English where Korean belongs
- What was done: grepped only the ko issue records with a narrow pattern, then told the user it had never happened, without saying what was not checked. The user asked whether I had checked everything; a full check of all 37 markdown files on origin/ko followed
- What should have been done: say the scope checked and what was not, or check everything before answering
- Source: 0088-history-check.md after 3
- Rule that prevents it: CLAUDE-snippet.md "When telling the user results ... say only what was run now"

## 19. Quoted Korean names in an English record entry, and put the next commands on later lines of the same shell call (recurrence of entry 16)

- Situation: #91 after 2, writing the ko PR entry
- What was done: quoted the Korean step and setting names in the entry. `work_history.sh append` refused it and wrote nothing, but the pause, check, commit and push were on the next line of the same shell call, so they ran anyway and the record was pushed without the after 2 entry. The entry was added in English in a following commit
- What should have been done: name Korean text by what it is ("the new setting row") instead of quoting it, and run the commit and push in a separate call after the record commands succeed
- Source: 0091-issue-graph.md after 2
- Rule that prevents it: docs/issue-workflow/README.md "Record" (records in English, `check` before committing); work_history.sh refuses Hangul

## 20. Recorded several steps together after the work instead of at each step (recurrence of entry 4)

- Situation: #95 FIX 1 to FIX 3
- What was done: ran the reproduction, edited the four documents and ran the checks, then wrote the three entries at once
- What should have been done: add the FIX 1 entry before editing, and each later entry when its step ended
- Source: 0095-review-resume.md FIX 1, FIX 2, FIX 3
- Rule that prevents it: docs/issue-workflow/README.md "Rules for the whole workflow" → "Record"

## 21. Wrote a rule wider than the issue asked, which would have broken another stop

- Situation: #96 DOCS 1, writing what happens when an issue is called again without a reply
- What was done: wrote that every stop stays closed without a reply; at FIX's bug reproduction the user only calls again after reproducing, so the issue would never have continued. Found while re-reading, before the commit
- What should have been done: go through each of the stops with the new sentence before writing it as a general rule
- Source: 0096-merge-approval.md DOCS 1
- Rule that prevents it: none

- 12 blocked: docs/issue-workflow/README.md "Rules for the whole workflow" → "Separate commands", after 4 (#96)
- 16 blocked: docs/issue-workflow/README.md "Rules for the whole workflow" → "Separate commands" (#96)
- 19 blocked: docs/issue-workflow/README.md "Rules for the whole workflow" → "Separate commands" (#96)

## 22. Wrote in an issue draft what a check misses without trying each case

- Situation: before registering #107, drafting the issue about `bash -n` checking only the first script
- What was done: wrote that a syntax error in project-status.sh or issue-graph.sh passes "Run and check", from the behaviour of `bash -n` alone. The whole command also runs the tests, which catch issue-graph.sh. Found when the user asked for a review of the draft
- What should have been done: break each script in a throwaway copy and run the whole command before writing the draft
- Source: 0107-syntax-check.md after 5
- Rule that prevents it: docs/issue-workflow/registration.md, the survey step and the draft check

## 23. Picked one of several issues that could all start now

- Situation: after registering #111, #112 and #113 (no blockers); the user said to start
- What was done: began with #111 only and recommended one at a time with a reason made up afterwards, although I had just reported that all three can start at the same time
- What should have been done: start all three at the same time, each in its own session
- Source: 0114-start-together.md before 6, after 5
- Rule that prevents it: none

- 23 blocked: CLAUDE-snippet.md "Issue processing", docs/issue-workflow/registration.md step 10 (#114)

## 24. Read an issue without comments with the comments-only option

- Situation: #112 before 2, reading the issue and its epic
- What was done: ran `gh issue view <number> --comments`, which printed nothing for both issues, and had to read them again with `--json`
- What should have been done: use the `--json` command written in before 2
- Source: 0112-claim-basis.md after 5
- Rule that prevents it: docs/issue-workflow/README.md before 2

- 18 blocked: CLAUDE-snippet.md "Issue processing", the bullet on claims (#112)

## 25. Read an issue without comments with the comments-only option again (recurrence of entry 24)

- Situation: #111 before 2, reading the issue and its epic
- What was done: ran `gh issue view <number> --comments` for both, which printed nothing, and had to read them again with `--json`. The workflow document with the right command was read in the same turn, not before
- What should have been done: read the workflow document first, then use the `--json` command written in before 2
- Source: 0111-real-blockers.md after 5
- Rule that prevents it: docs/issue-workflow/README.md before 2

## 26. Recommended leaving the READMEs alone, with a past judgement as precedent that the mistake book records as a mistake (related to entry 1)

- Situation: #113 before 6, presenting the plan before the worktree existed
- What was done: recommended not changing the README summaries because #35 left them alone, and the user agreed. Entry 1 of this file says that judgement of #35 was wrong and was fixed in #43. Found when reading the file in full, after the user had agreed; told the user and asked again
- What should have been done: read the mistake book entries and later records on a past decision before giving it as a precedent
- Source: 0113-refactor-test-result.md before 6
- Rule that prevents it: CLAUDE.md code rule "When a workflow step or flow changes, change the diagrams in docs/diagrams/ and the summaries in README.md and CLAUDE-snippet.md together"

## 27. Read an issue without comments with the comments-only option a third time (recurrence of entries 24 and 25)

- Situation: #113 before 2, reading the issue and its epic
- What was done: ran `gh issue view <number> --comments` in the same turn as reading the workflow document; it printed nothing and both were read again with `--json`
- What should have been done: read the workflow document first, then use the `--json` command written in before 2
- Source: 0113-refactor-test-result.md after 5
- Rule that prevents it: docs/issue-workflow/README.md before 2

## 28. Wrote steps 1 to 5 as one history entry with a title that is not a step name (related to entries 4 and 20)

- Situation: #125 before 5, creating the record after the worktree
- What was done: added one entry titled "before 1-5. Receive · read · branch · worktree · record" for five steps, and added the entries of before 7, 8 and 9 in the same shell call as before 6
- What should have been done: one entry per step with the step's name exactly as in the workflow documents, each added when that step ends
- Source: 0125-ask-in-rounds.md before 1-5, after 5
- Rule that prevents it: work_history/README.md "History entry titles use the part and step names exactly", docs/issue-workflow/README.md "Rules for the whole workflow" → "Record"

## 29. Read a check's exit code with a bash-only variable in zsh (related to entry 3)

- Situation: #125 after 1, running the "Run and check" commands through a pipe
- What was done: printed `${PIPESTATUS[0]}` in the zsh shell; it was empty, so the run showed the test counts but no exit code. Ran each command again and read `$?` one by one
- What should have been done: read each command's exit code with `$?` right after it, without a pipe
- Source: 0125-ask-in-rounds.md after 5
- Rule that prevents it: none

## 30. Stopped for a confirmation with a long summary after the user had said to register and proceed

- Situation: registration of #131 and #132, step 7, after the user said to register the two accepted retrospective proposals and proceed
- What was done: showed a long summary of the drafts with a list of decisions and one minor question, and stopped. The user asked three times what the point was, and the answers stayed long until the third
- What should have been done: say in two or three lines what is made, decide the minor point with the recommendation, and go on; when asked what the point is, answer with what is made, not with the procedure
- Source: 0132-cold-read.md before 1, after 5
- Rule that prevents it: none

## 31. Ran a record command with another issue's number

- Situation: #132 before 7, setting the category in the record
- What was done: typed `scripts/work_history.sh set 125 Category DOCS` before the same command for 132. The script refused because the cell of #125 was filled; nothing changed
- What should have been done: read the issue number in the command before running it; an empty cell in the other record would have been filled
- Source: 0132-cold-read.md after 5
- Rule that prevents it: work_history/README.md "`set` fails without changing a filled cell" (only when the cell is filled)

## 32. Brought obvious details and an unsolved problem to the user as choices, and worked when asked to answer

- Situation: #124 before 6, asking the user to confirm the plan
- What was done: asked the user to choose on three points: two had an obvious answer, and the third proposed accepting that a done criterion ("no form that allows a force push") could not be met, without having tried to meet it. When the user asked whether it was a problem, ran a GitHub lookup instead of answering, then went on to the next point after misreading a short reply
- What should have been done: decide the obvious details and report them in one line; find and check a way to meet the criterion before saying anything (a rule without a wildcard did meet it); answer a question with an answer and run nothing until told; ask what a reply means when it can be read two ways
- Source: 0124-commit-registration-docs.md before 6, after 5
- Rule that prevents it: docs/issue-workflow/brainstorming.md step 4 ("Is it an implementation detail?", "Can I check it myself?")

## 33. Claimed a permission rule allowed only one form without trying to fill its wildcards (related to entry 22)

- Situation: #124 before 6 and DOCS 1, writing the push rule of the `/issue-new` skill
- What was done: wrote in the record and in the document that the rule ended in fixed text and so allowed no force push; the rule had two wildcards before that text, and the review ran a force push and a branch deletion through them
- What should have been done: for each wildcard, try a command that fills it with more options before claiming what the rule excludes; prefer a rule with no wildcard for a push
- Source: 0124-commit-registration-docs.md DOCS 1 (review)
- Rule that prevents it: none

## 34. Wrote steps 1 to 5 as one history entry and three steps in one shell call again (recurrence of entries 4, 20 and 28)

- Situation: #124 before 1-5 and before 7-9
- What was done: added one entry titled "before 1-5. Issue read, worktree and record created", copying the shape of record 0114, and added the entries of before 7, 8 and 9 in one shell call
- What should have been done: one entry per step with the step's name exactly as in the workflow documents, each added when that step ends
- Source: 0124-commit-registration-docs.md before 1-5, after 5
- Rule that prevents it: work_history/README.md "History entry titles use the part and step names exactly", docs/issue-workflow/README.md "Rules for the whole workflow" → "Record"

## 35. Left out registration's fresh-eyes check when told to proceed at once

- Situation: registering #137 and #138 after the user said to register the proposal and proceed at once
- What was done: published the drafts without the fresh-eyes check of step 6, and wrote in the epic that it was not run
- What should have been done: skip only the stop for the user confirmation, which the user had waived, and run the check, which needs no one's answer
- Source: 0138-message-language.md after 5
- Rule that prevents it: docs/issue-workflow/registration.md step 6 and "Fresh eyes"

## 36. Started the cold read before all "Run and check" commands had passed

- Situation: #138 after 1
- What was done: started the cold read subagent in the same turn as the first test script, before the second test script and the syntax checks had run
- What should have been done: run every command of the "Run and check" setting first, then start the cold read
- Source: 0138-message-language.md after 1, after 5
- Rule that prevents it: docs/issue-workflow/README.md "Cold read" ("after the commands pass")

## 37. Reported an extra check nobody asked for and defended it when asked why (related to entries 30 and 32)

- Situation: #142 after FEAT 3, telling the user the state while the review ran
- What was done: wrote that Linux could not be checked because Docker was not running. The issue does not ask for that check. When the user asked why Docker came up, gave long reasons three times before saying it was not needed
- What should have been done: tell only the result and what the user has to know or decide; when asked why something was said, answer that in one sentence
- Source: 0142-one-step-entry.md after 5
- Rule that prevents it: none

## 38. Wrote a count into the record without adding it up

- Situation: #142 before 6, writing how many earlier titles name several steps
- What was done: wrote 28 from a list of counts that adds up to 29; found right after and corrected in a new entry
- What should have been done: let a command print the total and copy it
- Source: 0142-one-step-entry.md before 6 (correction)
- Rule that prevents it: none

## 39. Planned to process two issues one after the other although neither blocked the other (recurrence of entry 23)

- Situation: #141 before 1, right after registering #141 and #142
- What was done: was going to process the two issues one after the other; the user asked why, and it was changed to both at the same time
- What should have been done: start both at the same time, each in its own session
- Source: 0141-retro-one-pass.md before 1, after 5
- Rule that prevents it: CLAUDE-snippet.md "Issue processing", docs/issue-workflow/registration.md step 10

## 40. Wrote the entries of several steps together again (recurrence of entries 4, 20, 28 and 34)

- Situation: #141 before 2 to before 9
- What was done: wrote one entry per step, but all of them at the same minute, after the steps were done
- What should have been done: add each entry when its step ends, before going on
- Source: 0141-retro-one-pass.md before 2 to before 9, after 5
- Rule that prevents it: docs/issue-workflow/README.md "Rules for the whole workflow" → "Record"

## 41. Ran a merge in the same shell call as the check of its state (recurrence of entry 12)

- Situation: #141 after 4, merging the Korean pull request after the main one
- What was done: printed the mergeable value of #146 and ran the merge on the same line without reading the value first. An earlier call had shown MERGEABLE, and it still was, so nothing went wrong
- What should have been done: read the value, then merge in a separate command
- Source: 0141-retro-one-pass.md after 4, after 5
- Rule that prevents it: docs/issue-workflow/README.md "Rules for the whole workflow" → "Separate commands"

- 3 blocked: docs/issue-workflow/README.md "Rules for the whole workflow" → "Shell" (#141)
- 29 blocked: docs/issue-workflow/README.md "Rules for the whole workflow" → "Shell" (#141)
- 30 blocked: docs/issue-workflow/registration.md "Retrospective proposals", CLAUDE-snippet.md "Issue processing" (#141)
- 35 blocked: docs/issue-workflow/registration.md "Retrospective proposals" (#141)

## 42. Wrote a count into the record without counting (recurrence of entry 38)

- Situation: #127 after 1, writing the cold read's result
- What was done: wrote "Nine points" above a table of seven rows; found right after and corrected in a new entry before the commit
- What should have been done: count the rows of the table and write that number
- Source: 0127-decision-records.md after 1 (correction)
- Rule that prevents it: none

## 43. Added the entries of two steps in one shell call (recurrence of entries 4, 20, 28, 34 and 40)

- Situation: #127 before 6 and before 7, and again after 5 and after 6
- What was done: wrote the brainstorming entry, set the category and wrote the before 7 entry in one shell call; the entries of after 5 and after 6 were written the same way
- What should have been done: add the before 6 entry, then do before 7 and add its entry
- Source: 0127-decision-records.md before 6, before 7, after 5
- Rule that prevents it: docs/issue-workflow/README.md "Rules for the whole workflow" → "Record"

## 44. Ran a commit and a push in one shell call (related to entries 12, 16, 19 and 41)

- Situation: #127 after 2 and after 4, pushing the record; after 2, opening the Korean pull request
- What was done: chained `git commit` and `git push` twice, and `git push` and `gh pr create` once. The record had been checked in an earlier call, and nothing went wrong
- What should have been done: run each in its own command after reading the result of the one before
- Source: 0127-decision-records.md after 5
- Rule that prevents it: docs/issue-workflow/README.md "Rules for the whole workflow" → "Separate commands"

## 45. Left a file pattern unquoted in zsh (related to entries 3 and 29)

- Situation: #127 before 5, searching the documents for "glossary" and "decision record"
- What was done: passed `--include=*.md` unquoted; zsh stopped the command with "no matches found", and the search was not run again
- What should have been done: quote the pattern, and run the search again when it fails
- Source: 0127-decision-records.md after 5
- Rule that prevents it: none

## 46. Wrote a count into the record that did not match what it counts (recurrence of entries 38 and 42)

- Situation: #126 after 1, writing the cold read's result
- What was done: wrote that 9 points came back; the report has 10. Corrected in the after 2 entry; the commit message and the pull request had the right number
- What should have been done: count the points in the report before writing the number
- Source: 0126-glossary-terms.md after 1, after 2 (correction)
- Rule that prevents it: none

## 47. Added the entries of two steps in one shell call (recurrence of entries 4, 20, 28, 34, 40 and 43)

- Situation: #126 after 2 and after 3, and again after the conflict (after 4 and after 1, after 2 and after 3)
- What was done: added both entries in one shell call, three times
- What should have been done: add each entry when its step ends, before going on
- Source: 0126-glossary-terms.md after 2, after 3, after 4, after 1
- Rule that prevents it: docs/issue-workflow/README.md "Rules for the whole workflow" → "Record"

## 48. Ran two commits and two pushes in one shell call (related to entry 44)

- Situation: #126 after 2 after the conflict was resolved, for the main and the Korean branch
- What was done: chained the merge commits of both branches in one call, and pushed both branches in one call. The checks had been read before, and nothing went wrong
- What should have been done: run each commit and each push in its own command
- Source: 0126-glossary-terms.md after 5
- Rule that prevents it: docs/issue-workflow/README.md "Rules for the whole workflow" → "Separate commands"

## 49. Left a file pattern unquoted in zsh (recurrence of entry 45, related to entries 3 and 29)

- Situation: #126 before 2, searching the documents for "glossary"
- What was done: passed `--include=*.md` unquoted; zsh stopped the search with "no matches found", and it was run again in another form before the brainstorming entry was written
- What should have been done: quote the pattern
- Source: 0126-glossary-terms.md after 5
- Rule that prevents it: none

## 50. Recommended retrospective proposals without weighing whether they would work (related to entry 26)

- Situation: #127 after 9, telling the user the four proposals of its retrospective
- What was done: recommended accepting all four because the same kinds of mistake had come back. When the user asked to mark each as suitable or not, three did not hold up: a warning that would show at almost every step, a sentence unlikely to change behaviour, and a case the "Shell" rule already covers
- What should have been done: before recommending a proposal, check that it would have stopped what happened and what it costs when nothing is wrong
- Source: 0152-separate-command-rows.md before 1, after 5
- Rule that prevents it: docs/issue-workflow/README.md "Retrospective", the three filtering questions (only for a case already prevented)

- 12 blocked: docs/issue-workflow/README.md after 4 (#152)
- 16 blocked: docs/issue-workflow/README.md after 2, "Rules for the whole workflow" → "Separate commands" (#152)
- 19 blocked: docs/issue-workflow/README.md after 2, "Rules for the whole workflow" → "Separate commands" (#152)
- 41 blocked: docs/issue-workflow/README.md after 4 (#152)
- 44 blocked: docs/issue-workflow/README.md after 2, after 4 (#152)

## 51. Used a term of my own where the Korean edition already has one

- Situation: #156 after 1, writing the count rule in the Korean workflow document
- What was done: called the mistake book by another Korean name than the document uses everywhere else. Found by counting the term in the file, before the commit
- What should have been done: look up the edition's own term before writing the sentence
- Source: 0156-count-and-quote.md after 5
- Rule that prevents it: none

- 38 blocked: docs/issue-workflow/README.md "Rules for the whole workflow" → "Record" (#156)
- 42 blocked: docs/issue-workflow/README.md "Rules for the whole workflow" → "Record" (#156)
- 46 blocked: docs/issue-workflow/README.md "Rules for the whole workflow" → "Record" (#156)
- 45 blocked: docs/issue-workflow/README.md "Rules for the whole workflow" → "Shell" (#156)
- 49 blocked: docs/issue-workflow/README.md "Rules for the whole workflow" → "Shell" (#156)

## 52. Passed the text of record entries where the script takes a file or `-`

- Situation: #128 before 1 to before 7, the first entries of the record
- What was done: gave `scripts/work_history.sh append` the body as an argument, in several calls sent together; the calls for before 1 to 5 and before 7 failed, and only before 6, which used standard input, went in. The uncommitted record was deleted and created again to keep the order, so its start time is later than the real one
- What should have been done: pass the body with `-` and a heredoc, and read the first call's result before sending the next
- Source: 0128-follow-glossary.md before 5, after 5
- Rule that prevents it: work_history/README.md "Commands that create and edit"

## 53. Wrote the entries of several steps together after the work (recurrence of entries 4, 20, 28, 34, 40, 43 and 47)

- Situation: #128 before 1 to before 9
- What was done: one entry per step and one call per entry, but all sent together after the documents had been read and the brainstorming was done
- What should have been done: add each entry when its step ends, before going on
- Source: 0128-follow-glossary.md before 1 to before 9, after 5
- Rule that prevents it: docs/issue-workflow/README.md "Rules for the whole workflow" → "Record"

## 54. Left the Category cell of the record empty at before 7

- Situation: #162 before 7, confirming the category
- What was done: added the history entry "REFACTOR, same as the label" and went on without `scripts/work_history.sh set 162 Category REFACTOR`; the code review found the empty cell
- What should have been done: fill the header cell in the same step, as the step's "Done when" says
- Source: 0162-project-from-setting.md REFACTOR 3, after 5
- Rule that prevents it: docs/issue-workflow/README.md before 7 "Done when"

## 55. Wrote the number of cases as the number of tests added (recurrence of entries 38, 42 and 46)

- Situation: #162 REFACTOR 5 and after 2, writing how many tests were added after the code review
- What was done: wrote "five tests" in the record and in both pull requests; the test command's count had gone from 99 to 107, so eight were added, and three of them had not been seen failing
- What should have been done: take the number from the test command's count before and after, and see each added test fail
- Source: 0162-project-from-setting.md REFACTOR 5, after 5
- Rule that prevents it: docs/issue-workflow/README.md "Rules for the whole workflow" → "Record"

## 56. Wrote the entries of several steps together after the work (recurrence of entries 4, 20, 28, 34, 40, 43, 47 and 53)

- Situation: #162 REFACTOR 1, 2 and 4
- What was done: added the entries of REFACTOR 1 and 2 together after both were done, and the entry of REFACTOR 4 after its findings had been applied
- What should have been done: add each entry when its step ends, before going on
- Source: 0162-project-from-setting.md REFACTOR 1 to 5, after 5
- Rule that prevents it: docs/issue-workflow/README.md "Rules for the whole workflow" → "Record"

## 57. Named a setting in the Korean edition in a form of my own (recurrence of entry 51)

- Situation: #162, writing the Korean edition's README for the pull request on `ko`
- What was done: wrote the reference to the setting in a form the Korean edition does not use; found when reading the diff before the commit and changed to the edition's form
- What should have been done: copy the form from the edition's own sentences before writing
- Source: 0162-project-from-setting.md after 5
- Rule that prevents it: none

## 58. Recommended a retrospective proposal without weighing whether it would work (recurrence of entry 50)

- Situation: #162 after 9, telling the user the one proposal of its retrospective
- What was done: recommended accepting it because the same kind of mistake had come back. When the user asked to mark it as suitable or not, it did not hold up: a second sentence of the kind that had just failed to stop the mistake, covering one of the four places where it had happened
- What should have been done: before recommending a proposal, check that it would have stopped what happened and what it costs when nothing is wrong, and show the verdict with it
- Source: the conversation after 0162-project-from-setting.md after 9; 0166-ko-field-check.md after 5
- Rule that prevents it: none

## 59. Wrote a done criterion at registration that could not be met as written

- Situation: registration of #166, the done criterion "the failing output is in the record"
- What was done: asked for the output of the Korean edition's test file in the record, although a record takes no Hangul and that file's test names are Korean; the code review found the output missing
- What should have been done: check each criterion against the rules of the place it writes to, and ask for the failing lines in English
- Source: 0166-ko-field-check.md FIX 5, after 5
- Rule that prevents it: docs/issue-workflow/registration.md "Draft check" 4

## 60. Ran the next step's commands before adding the entry of the step just ended (recurrence of entries 4, 20, 28, 34, 40, 43, 47, 53 and 56)

- Situation: #166 FIX 2 and FIX 3, FIX 6 and after 1
- What was done: ran the commands of FIX 3 in the same call as the last check of FIX 2, and those of after 1 with FIX 6's, then added each pair of entries together
- What should have been done: add each entry when its step ends, before the next step's commands
- Source: 0166-ko-field-check.md FIX 2 to after 1, after 5
- Rule that prevents it: docs/issue-workflow/README.md "Rules for the whole workflow" → "Record"

## 61. Wrote two claims into the record without checking them (related to entries 17, 18 and 22)

- Situation: #169 after 1, the entries before and after the review
- What was done: wrote that no document outside the records names the old step name, and that the documents of both editions are smaller than before; `work_history/README.md` had the old name, and the Korean edition was 14 bytes over
- What should have been done: run the search and the count, and write what they print
- Source: 0169-final-review.md after 1
- Rule that prevents it: docs/issue-workflow/code-review.md "Look for" 5 (found by the review, not prevented)

## 62. Sent a merge and pushes before reading the result of the command in front of them, and wrote entries together (recurrence of entries 41, 44, 48 and 60)

- Situation: #169 before 1 to before 9, after 2 and after 4
- What was done: sent the commands as separate calls but in one go, so the merge of the Korean pull request did not wait for the result of the first; added the entries of several steps in one call. Nothing went wrong
- What should have been done: read each result before sending the next command, and add each entry when its step ends
- Source: 0169-final-review.md after 5
- Rule that prevents it: docs/issue-workflow/README.md "Rules for the whole workflow" → "Separate commands" and "Record"

## 63. Called a script with a form of arguments it does not take, without reading its usage

- Situation: #173 before 1 to before 7, adding the first entries of the record
- What was done: gave the text of the entry to `scripts/work_history.sh append` as an argument; it takes a file or `-`. Six entries failed while the one between them went in, so the uncommitted history was emptied and written again
- What should have been done: read the command's usage first, and add one entry and read its result before the next
- Source: 0173-code-rules.md after 5
- Rule that prevents it: work_history/README.md "Commands that create and edit"

## 64. Showed the user a guessed address (related to entries 17, 18, 22 and 61)

- Situation: #173, the first message, before anything was read
- What was done: wrote an issue address with a guessed owner and repository, saying it would be checked later. It was wrong
- What should have been done: read the address with a command first, or leave it out until then
- Source: the conversation of #173; 0173-code-rules.md after 5
- Rule that prevents it: CLAUDE-snippet.md "Issue processing", what a claim is based on

## 65. Wrote the entries of several steps together and sent commands of two editions in pairs (recurrence of entries 60 and 62)

- Situation: #173 before 1 to DOCS 1, after 1 and after 2
- What was done: added the entries of several steps in one call, and sent the commits, pushes and pull request creations of both editions in pairs, without reading the first result before the second. Nothing went wrong
- What should have been done: add each entry when its step ends, and read each result before the next command
- Source: 0173-code-rules.md after 5
- Rule that prevents it: docs/issue-workflow/README.md "Rules for the whole workflow" → "Separate commands" and "Record"
