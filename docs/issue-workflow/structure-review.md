# Structure review

The third process after issue registration and issue processing. Read through the whole code to find **candidates to deepen** and show them in a report. It does not change code. The user accepts or changes my recommendation, and the registration process turns them into `REFACTOR` issues.

Code review looks at one issue's change only, and the retrospective looks at the working environment (documents, rules, tools). The structure review looks at the whole code after several issues have piled up.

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
| 1 | Read | Read the boundary documents in the "Structure review scope" setting, and read the source and test folders to the end (not generated files). With `git log --stat`, look at the files issues changed together since the last structure review (everything on the first review) | For each module, you can say what a caller must know |
| 2 | Find candidates | Collect candidates with "How to find candidates" below | A candidate list, or "no candidates" |
| 3 | Filter candidates | Run the deletion test on each (if the module to gather into does not exist yet, write the lines and knowledge that disappear from callers when the scattered places are gathered into one), and drop those that hit "Not candidates" below. Give the remaining ones a recommendation strength | Each candidate has grounds and a strength |
| 4 | Report | Show it in the template below, strongest first, and end with my recommendation (what to do and in what order, what not to do, a one-line reason each). Do not hand the whole choosing to the user | The user has seen the report and the recommendation |
| 5 | Confirm the recommendation | Stop and wait for the user to accept or change the recommendation. Deciding to do nothing is fine | The candidates to do, or "none" |
| 6 | Shape | For each chosen candidate, decide the interface after the change in conversation with the user | Each candidate has a decided shape |
| 7 | Hand over to registration | Start [issue registration](registration.md) with the decided shape as input. The sub-issues' category code is `REFACTOR` | The registration process is done |

- `REFACTOR` issues registered from a review run at the end of a milestone are processed before the next milestone's first issue. They are not set as blockers of the next milestone's issues at registration; they are recommended first when recommending the next issue.
- This process does not create a `work_history` record. What remains is the report and the registered issues.

## How to find candidates

Use only what is visible in the real code as grounds. Give `file:line` for each.

1. **An order spread over callers**: the same call order or the same knowledge (for example read, check, save, commit) repeats in two or more files. Moving that order into a module shrinks the callers. Tests are callers too: the same setup (changing settings, building request helpers) in several test files counts.
2. **A module that only passes through**: it hands arguments on as they are, or calls something under another name. The complexity disappears in the deletion test.
3. **Scattered changes**: issues that changed several files together to change one thing keep recurring (`git log --stat`). That knowledge was not gathered in one place. A vertically cut issue changing several layers together (for example server, generated types, screen) is expected and not counted.
4. **Tests that reach past the outside**: tests swap inner functions rather than the interface (mocks, monkeypatching), or need paths or state that exist only for testing. The module's shape does not match the behaviour to test.
5. **Mismatch with the documented boundaries**: the code differs from the boundary documents in the "Structure review scope" setting (component roles, rules between modules).

## Not candidates

- Adding an abstraction where there is only one caller (abstract when there are two). Except where the documents decided from the start to have several implementations.
- Extension points for features later than the current milestone.
- What linters and code review catch, like function length, types and names. Duplication within one file is code review's job too.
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
- Cost and risk: <files to change, tests that change, whether it touches the "Riskiest failure" setting>

(If there are no candidates) No candidates. <What was looked at and why, in one or two lines>

### Dropped

- <what was found but dropped as "Not candidates", and why. "none" if none>

### Recommendation

- Do: <numbers and order. One line each on why now (a repeated bug, the next issue uses it, and so on)>
- Do not: <numbers. One line each on why (small gain, high risk, can be done inside another issue, and so on)>

Shall I go ahead like this? Tell me any number you want to change.
```
