# Issue registration

When the user describes a situation or gives a markdown file, register it on GitHub as one **epic** and its **sub-issues**. The [issue workflow](README.md) processes the registered sub-issues one by one. In this document, **settings** means the "Issue workflow settings" table in `CLAUDE.md`.

Diagram: [docs/diagrams/issue-registration.md](../diagrams/issue-registration.md)

- **Epic**: a record of the problem the user has, its solution, and the decisions already made. It is not implemented directly; it is the parent of the sub-issues.
- **Sub-issue**: one thin slice of the epic that still goes all the way through. The unit processed by one `/issue <number>`, with one issue category.

## Principles

**Play back first.** Being able to build something is not the same as knowing what the user wants. How: "Play-back" below.

**The epic is a record of decisions.**

- Write the problem and solution from the user's point of view, and include the decisions already made.
- Combine what was confirmed in play-back with what the documents already decide. It is not the place to decide new things.
- Values and rules that apply to every sub-issue go into "Constraints for all" exactly as the documents say.
- For each decision, write who decided it. Do not write something the user did not say as the user's decision.
- A decision that is hard to reverse, surprises without context and comes from a real trade-off gets a decision record when it is made, as in "When to write" of [decision-records.md](decision-records.md). The epic then has the decision in one line with who decided it and the name of the record; the reason is not repeated.
- Write everything decided against under "Out of scope", without omission.
- Decisions that narrow the scope below the requirements (targets, languages, users and so on) are not made on the implementation side; ask the user. Examples the user gave are not the scope.
- Rules that also apply to issues outside this epic and to existing code are not kept only in the epic. Write them into the "Read first" documents or `CLAUDE.md` during registration, in the place "Commit the document changes" under "Publish" gives; that step pushes them to the default branch when publishing. Write their location in the epic.
- The epic is a record of the moment of registration. Lasting knowledge learned while implementing goes into the "Read first" documents, not the epic.

**Rules for cutting sub-issues.**

1. **Cut vertically.** A sub-issue is a narrow but complete path through every layer the behaviour needs, such as storage, logic, interface (screen · API · command and so on) and tests.
2. **Verifiable on its own.** When that issue alone is done, there is behaviour the user can try or check.
3. **Done in one go.** The size that can be finished in one new conversation. If the whole thing is that size, there is one sub-issue.
4. **Pave the road first.** Cleanup that makes the implementation easier (`REFACTOR`), needed fact-finding (`RESEARCH`) and setup (`CHORE`) become separate sub-issues that block the implementation issues. An issue that depends on the "Unconfirmed facts" setting is blocked by a `RESEARCH` issue that confirms those facts.
5. **Set the blockers.** A sub-issue blocks another only in these two cases:
   - The other issue needs its result before it can start. This includes the blockers that rules 4 and 7 set.
   - Both change the same part in different ways, keeping both needs a decision from the user, and the user left that decision open at registration. When you see such a conflict, ask the user at the sub-issue list confirmation (step 5), or at step 7 if you find it later. If the user decides, write the decision in the epic and set no blocker. If the user leaves it open, set the blocker and write the question under "Open questions" in the later issue's body; that issue asks it in its brainstorming.

   Changing the same file is not a reason by itself. Write in the epic's "Implementation decisions" which part of the file each sub-issue handles; conflicts that still appear are resolved at merge ("Merge conflicts" in [README.md](README.md)).
6. **One category code.** Each sub-issue gets one issue category as a label. If two are mixed, split it.
7. **Cut irreversible actions separately.** An issue where something in the "Irreversible actions" setting really happens is split from an issue that checks the same action in a test environment, and that issue blocks it.

**Exploration issues.** If the user agreed to "try something large to see how far it goes", one sub-issue can be registered as an exploration ("Exploration" under `RESEARCH` in [categories.md](categories.md)). Label it `RESEARCH`, write "Exploration" on the first line of "What to make", and write a measurable goal (what, in which situation, up to where). When registering work extracted from an exploration's result, write the reference exploration branch (`explore/<number>-<English name>`) and the exploration issue number in the epic's "Notes".

**Done criteria must be able to fail.** Each criterion can be checked on its own, fails in the state before the work starts, and is met within that issue. Write in "How to verify" how the user checks it without reading code. Write `REFACTOR`'s "behavior is the same" as "existing tests pass without changing what they assert": when a function's arguments change, the calling lines in tests must change, so "without changing the tests" cannot be kept.

## Order

| # | Step | What to do | Done when |
|---|---|---|---|
| 1 | Read the input | Read the situation the user described, or the given markdown file and the documents it points to, to the end | You know what is wanted |
| 2 | Survey | Read the "Read first" documents, the glossary (the "Glossary" setting), the related code, and the decision records of the area the request touches (the "Decision records" setting; skip if `none`). If the request goes against a record, play-back asks whether to reopen it ("Earlier records" in [decision-records.md](decision-records.md)). Check whether it is already implemented and whether it overlaps open issues (`gh issue list --state open`) | You can explain how it works now and where this change reaches |
| 3 | Play back | Play the request back in your own words as in "Play-back" below, and ask in rounds until no question is left | What is made, for whom and why is confirmed in the user's words, and no question is left: each one is answered by the user, or the user said to leave it open |
| 4 | Epic draft | Write it in the epic template. Combine what is decided. Choose one milestone for the epic ("Milestones" in [README.md](README.md)) | The epic body exists and a milestone, or "no milestone", is chosen |
| 5 | Sub-issue drafts | Cut by the rules above, and give each issue one category code, its blockers, and a start date and target date. With two or more, confirm the list (below the table), except as in "Retrospective proposals" below | There is a sub-issue list and each issue has a start date and target date |
| 6 | Draft check | Run "Draft check" and then "Fresh eyes" below | What the two checks found is in the drafts |
| 7 | User confirmation | Show the epic summary and the sub-issue list, and stop. If there is feedback, fix and show again. Accepted retrospective proposals do not stop here unless this registration changed documents ("Retrospective proposals" below) | The user said it can be registered, or the step does not stop |
| 8 | Publish | If this registration changed documents, commit and push them first, as in "Commit the document changes" under "Publish". Then create the epic, then the sub-issues, blockers first | The document changes, if any, are on the remote default branch, and every issue is on GitHub |
| 9 | Add to the project | Add the epic and each sub-issue to the GitHub project with `scripts/project-status.sh <number> todo <start date> <target date>`. Skip if the "GitHub project" setting is `none` | Every issue is Todo in the project with `Start date` and `Target date` filled |
| 10 | Confirm the order · notify | Give the numbers and urls of the epic and sub-issues and the project url. If the epic has two or more sub-issues, draw the order and open it in the browser as in "Order diagram" below, give the user the file path, and stop until the user confirms the order (accepted retrospective proposals do not stop here). Then give the issues that can start now (start group 1 of the diagram). If there are two or more, say that they start at the same time, each in its own session, with the command for each | The user confirmed the order (two or more sub-issues, except accepted retrospective proposals) and knows which issues start now |

- If step 2 finds the request already implemented or the same as an open issue, do not register; say so. If a document was already changed when registration ends this way, or in play-back because nothing of the request is left (for example a term was settled), the change is dropped: remove the worktree as in step 2 of "Commit the document changes" when the user says not to register, and say that too.
- Steps 4 and 5 are done in the same conversation, one after the other. Do not publish the epic and read it back later to cut it.
- When cutting sub-issues for an epic registered earlier without sub-issues, step 1's input is that epic. Step 4 does not write a new epic; it updates that epic's body to the current code and research, step 8 applies it with `gh issue edit <epic number> --body-file <file>` and creates the sub-issues under that epic. The epic's start and target dates are set again to match the sub-issues.
- If step 5 has two or more sub-issues, show the list before writing bodies and confirm the cut. The list has, per issue, the title, category code, blockers, and start and target dates; ask here about conflicts between sub-issues (rule 5). This confirmation does not replace step 7's. Skip it if there is one sub-issue or if the input is accepted retrospective proposals.
- What the user said "good" to is only what was shown at that time. Step 7's confirmation comes after the finished drafts are shown.

## Retrospective proposals

When the input is proposals of a retrospective ("Retrospective" in [README.md](README.md)) that the user has already seen and accepted, they are not confirmed a second time.

- **One registration.** Register them together as one epic. The first line of each sub-issue's "What to make" is "From a retrospective", which tells whoever processes it that its own retrospective raises no proposal. The epic's "Notes" name the source records.
- **No stop at steps 5, 7 and 10.** The list confirmation, the user confirmation and the order confirmation are not asked for. Only the stops are left out: every other part of the order still runs, the draft check and "Fresh eyes" included. The dates proposed in the drafts stand. Before publishing, say in a few lines what is registered and what was decided on the implementation side. After publishing, draw the order diagram if there are two or more sub-issues, give its path, and name the issues that start now.
- **A question that is the user's is still asked and waited for**, wherever it comes up: in play-back, from "Fresh eyes" (then before publishing), or a conflict between sub-issues (rule 5).
- **Changed documents are still confirmed.** If this registration changed documents, step 7 stops as usual and shows everything it normally shows, the changes included, because publishing pushes them to the default branch.

A request the user has not accepted as a proposal is registered separately, with the usual stops.

## Play-back

First ask yourself: how much do I really know about what the user wants and why? Being able to build something is not the same as knowing what is wanted.

1. **Play it back.** Write the request in your own words in about 200 characters: what is wanted, for whom, why it is needed. Only as far as the user said.
2. **Add what you found.** How it works now, where this change reaches. If you found something that could change the request (a constraint, a conflict with the documents, a cheaper path), say it clearly.
3. **If you do not know why, ask that first.** Even if you can guess, hear it in the user's words. Ask it alone, before any other question: one open question without options and without a recommended answer, together with what the answer changes. Among the questions of play-back, it is the only exception to the rule in `CLAUDE-snippet.md` to write a recommendation first when asking.
4. **Ask only what changes what is made.** Ask when the answer changes what is made, neither the request nor the documents answer it, and it falls under the "User-only decisions" setting. Ask as in "Rounds" below. Build each question on the user's last answer or a fact you found, so they can consider cases they might have missed.
   - After each answer, look for the decisions that answer opens (those that could not be asked before it) and ask them too.
   - A boundary that a decision leaves unclear is asked with one concrete case (who does what, in which state, and what should happen then), not in general words.
   - When the user describes how something works now and the code or the documents say otherwise, say so with the place where you found it, and ask which is meant.
   - A fact you can find is not asked; find it. A fact that takes long to find does not hold up the questions that do not depend on it.
5. **Decide the rest and say so.** Choose the implementation and details yourself, and say the choice, the reason and the rejected alternatives. A default the user never heard is one they never had the chance to refuse.
6. **Say the size.** If there are several independent pieces of work, propose splitting the epic and set the order.
7. **Settle the terms.** When a word particular to this project's domain can be read two ways, is used differently from the glossary, or is one of two words for one thing, ask which is meant and write the settled term into the glossary right then, as in [glossary.md](glossary.md). This holds from the survey to the drafts, and the drafts use the glossary's terms.

The ground to cover in conversation is below. Do not read it out as a question list.

- What this is and what is special about it
- Why now, and what success looks like for the user
- Goals, what will not be done, and what would be a failure even if it technically works
- What the user liked or disliked elsewhere
- What exists now, what has been tried
- Details the user cares about

If the input already has all of this, do only items 1 and 2, and item 7 if a term is unclear, and move on. For things that have to be seen to be decided, such as screens or flows, attach a sketch drawn in text.

### Rounds

Every question play-back puts to the user is asked in rounds, whatever it is about and whichever item above asks it. Only the why question of item 3 is asked alone.

- **A request that leaves nothing to ask gets no question.** When the request itself says why and no decision that is the user's is left, like fixing a typo in a title, play-back is items 1 and 2 and no round is asked.
- **A round has every question that can be asked now**: those whose answer does not depend on another open question. A question that depends on an open one waits for a later round. One question is a round of one.
- **Number the questions.** Give each with a recommended answer and a one-line reason, and word it so that "yes" accepts the recommendation.
- **Play-back ends when no question is left**: each one is answered by the user, or the user said to leave it open. A decision left open goes into the drafts: in the epic's "Notes" with the sub-issue that will ask it in its brainstorming, and in that sub-issue's body under "Open questions".

Example: for a request to export a list, the file format and who may export can both be asked now, so they are one round. If the answer "CSV, everyone" opens which columns go into the file, that question is the next round.

## Draft check

After writing the drafts, reread the input and the documents with fresh eyes, check the following yourself and fix.

1. **Covered?** For each user story and implementation decision, you can point to the sub-issue that handles it. If none does, create one.
2. **Something to show?** For each sub-issue, "what can be tried or checked when it is done?" can be answered with behaviour. If the answer is one layer, like "the storage structure exists", it was cut horizontally.
3. **Do the done criteria fail now?** For each criterion you can name the observation that would show it false, and it fails in the state before the work starts.
4. **Are the done criteria met within this issue?** A criterion that can only be met after another issue is done moves to that issue.
5. **Do the names match?** The names and types an issue outputs are the same as written in the issue that receives them. Terms match the "Glossary" setting.
6. **Does every line decide something?** Lines that decide nothing, like "handle appropriately" or "add the needed validation", are replaced with what was decided. Values are copied exactly from the documents.
7. **Found the easily missed cases?** Among the inputs or failure situations the epic implies but no done criterion covers, find up to five that users are most likely to hit and write them in the epic's "Easily missed cases". Then put each into the done criteria of the sub-issue that handles that code. An input the epic did not mention is no excuse for the program to break.
8. **Is the size right?** A sub-issue is the smallest unit with its own tests that is worth its own review. Split only where this one could be rejected while its neighbour passes. Settings and documents needed only by that issue go inside it. If the whole fits in one conversation, there is one sub-issue.
9. **No values written before the research?** An issue blocked by a `RESEARCH` issue does not list in advance the fields and values that research will confirm; it says "follow the result of #<RESEARCH number>". Values written before the research stay in the issue unconfirmed.
10. **Nothing narrower than the requirements?** If something "decided on the implementation side" reduces the requirement's targets, delete it and ask the user. The same for places that wrote the user's examples as the scope.

## Fresh eyes

When the draft check is done, give only the epic and sub-issue drafts to a new subagent that does not know this conversation, with this task:

> You are a developer who must implement from these documents alone. You cannot ask the author. List only the questions that still need answers before you start implementing: places where you would have to guess and a wrong guess would matter. For each question, say why the answer changes the implementation, and order them by importance. Leave out what the documents leave to the implementer, what you can reasonably decide yourself, and wording. If nothing is left, answer "nothing important".

Sort the returned questions into three:

- **Already answered**: the conversation or the documents have the answer. Put it into the drafts. A decision the user left open in play-back counts as answered too: it stays written as open and is not asked again.
- **Minor**: the result is the same whoever decides. Decide it and write in the drafts that it was decided on the implementation side.
- **The user's**: only the user can answer and the answer changes what is made. Ask at step 7 together with the drafts, most important first. If step 7 does not stop ("Retrospective proposals"), ask it on its own and wait before publishing.

This check runs once.

## What to show at user confirmation

Say in the first one or two lines what is made and that you are asking whether it can be registered. Then summarize the epic's problem and solution in two or three lines and give its milestone. List the sub-issues by number with, for each:

- Title
- Category code
- Blockers
- Start date and target date
- What can be checked when it is done

Then attach a short list of what was decided on the implementation side while registering, so it can be checked while reading. If "Fresh eyes" left questions that are the user's, ask them here.

If this registration changed documents, list each changed document with what changed in one line, and say that they are pushed to the default branch when publishing. How to list them, what happens to a change the user does not want, and what happens when the user says not to register are in step 2 of "Commit the document changes" under "Publish".

Ask for feedback on whether the sizes are right, the blockers are right, the schedule is right, and whether any issues should be merged or split.

### Start date and target date

Give each sub-issue a planned start date and target date as `YYYY-MM-DD` in the drafts. The schedule is the user's to decide, so the drafts' dates are proposals and the values corrected at user confirmation are final.

- If the user gave an overall deadline or start day, fit within it. If not, set the first issue's start date to today and say that this was assumed.
- A blocker's target date is not later than the start date of the issue it blocks. Issues that do not block each other may overlap.
- The epic's start date is the earliest start date among the sub-issues, its target date the latest target date.
- Dates are not written in the issue body; they go only into the project.

## Publish

1. Confirm the target repository: `gh repo view --json nameWithOwner`
2. Commit the document changes: if this registration changed documents, commit and push them as in "Commit the document changes" below. If that step stops because the changes cannot be pushed, stop here; no label and no issue is created.
3. Create missing labels: `epic` and the seven category codes (`FEAT`, `FIX`, `REFACTOR`, `DATA`, `DOCS`, `CHORE`, `RESEARCH`).
4. Create the epic: `gh issue create --title "[EPIC] <title>" --label epic --milestone "<milestone>" --body-file <file>`
5. Create the sub-issues, blockers first: `gh issue create --title "<title>" --label <category code> --parent <epic number> --blocked-by <number,number> --milestone "<milestone>" --body-file <file>`
6. Add each created issue to the project: `scripts/project-status.sh <number> todo <start date> <target date>`

Sub-issues have the same milestone as the epic. For an epic without a milestone, leave out `--milestone`. The parent relation is set as a GitHub sub-issue and blockers as GitHub issue dependencies; they are not repeated in the body.

### Commit the document changes

Registration can change documents, for example the "Read first" documents and `CLAUDE.md` (the principle "The epic is a record of decisions"). Issues start in worktrees made from the remote default branch, so these changes are pushed there before any issue is created. If this registration changed no document, there is no worktree and no commit; skip this.

Below, the **calling folder** is the root of the folder registration was called from, `<worktree>` is `../<repository folder name>-registration` seen from there (a sibling folder, as an issue's worktree is), and `registration/doc-changes` is a branch on this machine that only this step uses. Run the commands from the calling folder, written as they are here.

1. **Where the changes are written.** Not in the calling folder. When the first document change is needed, at whatever step, look whether `<worktree>` is already there (`git worktree list`). If it is, and neither this registration nor the process that handed over to it made it, stop and tell the user. Otherwise make it from the remote default branch: `git fetch origin`, then `git worktree add --track -B registration/doc-changes <worktree> origin/<default branch>`. Write every document change of this registration there. So the commit holds only registration's edits, they apply to the default branch's version of each document, and the calling folder's branch, files and uncommitted changes are never touched.
2. **Until the user confirms.** Nothing is committed until the user confirms at step 7. To list the changed documents for step 7 ("What to show at user confirmation"), new files included: `git -C <worktree> add -A`, then `git -C <worktree> status --short` and `git -C <worktree> diff --cached`. A change the user does not want is undone by editing the file back in the worktree. If the user says not to register, remove the worktree together with its uncommitted changes, `git worktree remove --force <worktree>`, and commit nothing. If the structure review handed over to this registration, do first what "Document changes" in [structure-review.md](structure-review.md) says.
3. **Commit.** One commit with every change: `git -C <worktree> add -A`, then `git -C <worktree> commit -m "<title>" -m "<body>"`. No issue number exists yet, so the title is `docs: <one-line summary> (registration)`. The body has one line per changed document, saying what changed.
4. **Push.** To the default branch, without a pull request and without asking again, because the user saw the changes at step 7: `git -c push.default=upstream push origin registration/doc-changes`. It pushes only that branch, to the default branch it was made from, whatever branch the calling folder is on. Write the command exactly so: the `/issue-new` skill allows this one text and no other push, so no push it allows can be a force push or delete a branch.
   - **Refused because the default branch moved**: bring the changes in with `git -C <worktree> pull --rebase` and push again, as after 6 of the [issue workflow](README.md) does. If this registration added a decision record, check between the two that no other record has its number ("Format" in [decision-records.md](decision-records.md)), and commit the new number if it changes. If they conflict, resolve the files so that both changes are kept, then `git -C <worktree> add -A` and `git -C <worktree> -c core.editor=true rebase --continue`.
   - **Any other failure** (for example a default branch that does not accept direct pushes), or a conflict that needs a choice the documents do not settle: stop before creating any label or issue, tell the user with the output, and keep the worktree so the changes are not lost. When publishing is called again after the cause is fixed, the commit is already made; continue from the push.
5. **Clean up.** After the push, remove the worktree: `git worktree remove <worktree>`. The branch `registration/doc-changes` stays; nothing deletes it, and step 1 resets it the next time (`-B`). If the calling folder is on the default branch with no uncommitted changes (`git branch --show-current`, `git status --short`), pull it with `git pull --ff-only`, as after 8 does; otherwise leave it as it is.

Another process that changes documents runs these five steps alone: the user's confirmation in that process stands for step 7, and its own name for `registration` in the commit title.

## Order diagram

At step 10, before naming the issues that can start now, show the user how the published sub-issues depend on each other, so that blockers that are not needed (issues chained one after another when they could run in parallel) are found before work starts. Skip it if the epic has one sub-issue.

1. Run `scripts/issue-graph.sh <epic number>`. It reads the epic's sub-issues and their blockers from GitHub and writes one HTML file: a box per sub-issue, an arrow per blocker (blockers outside the epic are marked as outside), and the start groups (issues that can start together, in order). It prints the file's path.
2. If the "Diagram tool" setting is not `none`, draw the same data with that tool, and open it and give its path instead: the boxes, arrows and start groups are in the HTML, and as JSON in its `graph-data` script.
3. Open the file in the user's default browser: `open <file path>` on macOS, `xdg-open <file path>` on Linux. If there is no such command or it fails (for example a remote session without a screen), say in one line that it could not be opened and go on. What a "Diagram tool" made can have any name, so opening it may ask for permission.
4. Give the user the file path and the start groups, and stop. For accepted retrospective proposals, do not stop; go on to naming the issues that start now.
5. If the user changes the order, fix the blockers with `gh issue edit <number> --add-blocked-by <number>` or `--remove-blocked-by <number>`, draw again (the same file is overwritten), open it again and give the path again. Repeat until the user confirms.

If the script reports a blocker cycle, it still writes the file with the cycle marked and exits with an error: open it the same way, say which issues are in the cycle, and ask which blocker to remove. Issues waiting on an open issue outside the epic are in a "waiting outside" group, not a start group.

## Epic template

```markdown
## Problem

The problem the user has, from the user's point of view.

## Solution

The solution to that problem, from the user's point of view.

## User stories

1. As <who>, I want <what>, because <why>.

Cover every side of the feature without omission. For work with nothing visible to the user (restructuring, setup), drop this section and write the next two in detail.

## Implementation decisions

- Modules to build or change and their interfaces
- Decisions about structure, changes to storage, API promises
- For each file that sub-issues not blocking each other will both change: which part each one handles
- Who decided each one: the user, the documents, or the implementation side while registering
- For a decision with a decision record: one line that names the record, without repeating the reason

## Testing decisions

- What makes a good test: it checks behaviour visible from outside, not the implementation
- Where to attach tests: use existing boundaries first, and attach at one place as high as possible
- Existing tests to use as examples

## Constraints for all

One line per value or rule that applies to every sub-issue. Copied exactly from the documents (settings values, limits, terms, things to keep).

If terms were settled in this registration: which ones, and the glossary document they are written in.

## Easily missed cases

Up to five inputs or failure situations the epic implies but that are easy to miss. For each, the sub-issue that handles it.

## Out of scope

What this epic decided not to cover. Do not leave out anything the user said not to do.

## It fails if

What would be a failure for the user even if it technically works.

## Notes

Anything else to know.
```

## Sub-issue template

```markdown
## Epic

<epic title> #<epic number>

## Now

How it works now. For `FIX`, the wrong behaviour; otherwise the current state this issue stands on.

## What to make

The behaviour when this issue is done, from the user's point of view, from start to end. Include boundary conditions and behaviour on failure. Not a per-layer implementation list.

## Open questions

- The decisions the user left open at registration, each as a question. Brainstorming asks them. Drop this section when there are none.

## Done criteria

- [ ] Criterion 1, checkable on its own
- [ ] Criterion 2, checkable on its own

## Inputs and outputs

- Inputs: what earlier issues made that this issue uses (names and types)
- Outputs: what later issues rely on (names and types)

## How to verify

How the user checks it without reading code when it is done: where to do what, and what is seen.

## Out of scope

What this issue does not touch. Things that look related but belong to another issue.
```

## How to write the bodies

- **Write what cannot be decided alone.** The issue is processed by someone who did not see this conversation. Include the decisions they cannot make themselves (exact values from the documents, names and types passed between issues, what the user decided).
- **Write behaviour.** Write what must happen and leave how to implement it to whoever processes it.
- **Write to last.** An issue may be processed days later. Write interfaces, type names, the shape of settings, and behavioural promises. File paths, line numbers and code snippets go stale fast, so leave them out. The exception is the epic's line on which part of a shared file each sub-issue handles (rule 5), which names the file.
- **Prototype snippets are the exception.** Snippets that hold a decision more exactly than prose, like a state machine or a type shape, are included cut down to the decision and marked as coming from a prototype.
