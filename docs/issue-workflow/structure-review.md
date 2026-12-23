# Structure review

The third process after issue registration and issue processing. Read through the whole code to find **candidates to deepen** and show them in a report. It does not change code. The user accepts or changes my recommendation, and the registration process turns them into `REFACTOR` issues.

The independent review looks at one issue's change only, and the retrospective looks at the working environment (documents, rules, tools). The structure review looks at the whole code after several issues have piled up.

In this document, **settings** means the "Issue workflow settings" table in `CLAUDE.md`.

## Terms

- **Module**: a unit with an outside the caller knows (the interface) and an implementation behind it. Functions, files and packages are all modules.
- **Interface**: everything a caller must know to use the module correctly. Not just types, but call order, how it fails, and setup needed beforehand.
- **Deep module**: a unit where the caller needs to know little and a lot happens behind it. The caller learns little and gets much; the maintainer changes one place.
- **Shallow module**: a unit where what must be known is as large as what it does. It only passes things through, or the caller has to know its insides.
- **Deletion test**: imagine deleting the module. If the complexity disappears with it, it was only passing things through; if the complexity reappears at every caller, it was doing its job.

## When to run

Run it together when you announce that a milestone can be closed after closing its last issue. Also run it when the user calls `/structure`. If the "Milestones" setting is `none`, run it only through `/structure`.

## Order

| # | Step | What to do | Done when |
|---|---|---|---|
| 1 | Read | Read the boundary documents in the "Structure review scope" setting, and read the source and test folders to the end (not generated files). Read the glossary (the "Glossary" setting) and the decision records (the "Decision records" setting) as they are on the remote default branch, as in "Earlier records" in [decision-records.md](decision-records.md); skip either one whose setting is `none`. With `git log --stat`, look at the files issues changed together since the last structure review (everything on the first review) | For each module, you can say what a caller must know |
| 2 | Find candidates | Collect candidates with "How to find candidates" below | A candidate list, or "no candidates" |
| 3 | Filter candidates | Run the deletion test on each (if the module to gather into does not exist yet, write the lines and knowledge that disappear from callers when the scattered places are gathered into one), and drop those that hit "Not candidates" below. Give the remaining ones a recommendation strength | Each candidate has grounds and a strength |
| 4 | Report | Show it in the template below, strongest first, naming modules and concepts with the glossary's terms, and end with my recommendation (what to do and in what order, what not to do, a one-line reason each). Do not hand the whole choosing to the user | The user has seen the report and the recommendation |
| 5 | Confirm the recommendation | Stop and wait for the user to accept or change the recommendation. Deciding to do nothing is fine. For a rejected candidate, see "A rejected candidate" below | The candidates to do, or "none", and the user's answer on each rejection that can be recorded |
| 6 | Shape | For each chosen candidate, decide the interface after the change in conversation with the user. A new term of the project's domain decided here gets a glossary entry, as in [glossary.md](glossary.md) | Each candidate has a decided shape |
| 7 | Hand over to registration | Start [issue registration](registration.md) with the decided shape as input. The sub-issues' category code is `REFACTOR`. If no candidate goes to registration, skip this. Document changes: "Document changes" below | The registration process is done, or there was nothing to register, and the document changes, if any, are on the remote default branch |

- `REFACTOR` issues registered from a review run at the end of a milestone are processed before the next milestone's first issue. They are not set as blockers of the next milestone's issues at registration; they are recommended first when recommending the next issue.
- This process does not create a `work_history` record. What remains is the report, the registered issues, and the glossary entries and decision records written on the way.

### A rejected candidate

When the user rejects a candidate at step 5, or agrees with a "Do not" of the recommendation, for a reason that will still hold at the next review, handle it as "A rejected proposal" in [decision-records.md](decision-records.md) says: say in one line that it can be recorded so it is not proposed again, show the text of the record, and write it only when the user says yes. This belongs to step 5's wait: step 5 ends when the user has answered this too. Without a yes, write nothing and go on.

A candidate marked as going against a decision record already asks whether to reopen that decision. If the user rejects the candidate, change nothing in the record. If the user chooses it, write the new record as "Earlier records" in that document says for a changed decision, when its shape is decided in step 6.

### Document changes

The glossary entries and decision records of a review are written and committed as in "Commit the document changes" in [registration.md](registration.md): in the worktree of its step 1, not in the folder the review was called from. When a review runs at the end of an issue, the calling folder there is the issue's original folder. When a setting is `none`, the first entry or record creates the file or folder and fills the setting, as [glossary.md](glossary.md) and [decision-records.md](decision-records.md) say.

- **Candidates go to registration**: leave the changes in that worktree. Registration shows them at its step 7 and commits them with its own.
- **No candidate goes to registration**: run that step alone, with the title `docs: <one-line summary> (structure review)`. The user has already seen and accepted the text at step 5, so it is not asked again. Undo first what was written in step 6 for a shape that is not made. If no change is left, remove the worktree and commit nothing.
- **Registration ends without registering**: its rule to remove the worktree would also drop the rejections the user said yes to. Undo the other changes, and commit these as when no candidate goes to registration.

## How to find candidates

Use only what is visible in the real code as grounds. Give `file:line` for each.

1. **An order spread over callers**: the same call order or the same knowledge (for example read, check, save, commit) repeats in two or more files. Moving that order into a module shrinks the callers. Tests are callers too: the same setup (changing settings, building request helpers) in several test files counts.
2. **A module that only passes through**: it hands arguments on as they are, or calls something under another name. The complexity disappears in the deletion test.
3. **Scattered changes**: issues that changed several files together to change one thing keep recurring (`git log --stat`). That knowledge was not gathered in one place. A vertically cut issue changing several layers together (for example server, generated types, screen) is expected and not counted.
4. **Tests that reach past the outside**: tests swap inner functions rather than the interface (mocks, monkeypatching), or need paths or state that exist only for testing. The module's shape does not match the behaviour to test.
5. **Mismatch with the documented boundaries**: the code differs from the boundary documents in the "Structure review scope" setting (component roles, rules between modules).

## Not candidates

- What a decision record in force decided, a recorded rejection included. Keep the candidate only when the friction seen in the code is real enough to reopen the decision, that is, new or larger than what the record's reason already weighed, and mark it in the report as going against that record.
- Adding an abstraction where there is only one caller (abstract when there are two). Except where the documents decided from the start to have several implementations.
- Extension points for features later than the current milestone.
- What linters and the independent review catch, like function length, types and names. Duplication within one file is the review's job too.
- What an open issue already covers (check with `gh issue list --state open`). If an open issue covers only part, keep the candidate and write in the grounds what that issue covers and what it does not.

## Recommendation strength

| Strength | Meaning |
|---|---|
| Strong | The same knowledge is in three or more files. Or it is in two files and the documents show that an open issue or the next milestone will use the same shape again |
| Worth a look | The same knowledge is in two files, with no other condition |
| Speculative | The current code has grounds in one place or fewer, and only the documents (design documents, open issues) show that the next milestone's issues will widen this spot |

If two strengths apply, use the higher.

## Report template

```markdown
## Structure review <YYYY-MM-DD> (<milestone name when finishing a milestone, otherwise /structure>)

Scope: <folders read, git log range>

### 1. <candidate name> — <Strong · Worth a look · Speculative>

- Now: <what a caller must know. Grounds file:line>
- After: <what a caller must know shrinks to. The interface's shape>
- Grounds: <which criterion above. The deletion test's result>
- Gains: <what shrinks for callers, maintainers and tests>
- Goes against: <only when it goes against a decision record: the record's file name, what it decided, and why the friction is enough to reopen it. Otherwise leave this line out>
- Cost and risk: <files to change, tests that change, whether it touches the "Riskiest failure" setting>

(If there are no candidates) No candidates. <What was looked at and why, in one or two lines>

### Dropped

- <what was found but dropped as "Not candidates", and why. "none" if none>

### Recommendation

- Do: <numbers and order. One line each on why now (a repeated bug, the next issue uses it, and so on)>
- Do not: <numbers. One line each on why (small gain, high risk, can be done inside another issue, and so on)>

Shall I go ahead like this? Tell me any number you want to change.
```
