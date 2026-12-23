# Brainstorming

before 6. Check whether the issue can be done as written. Even if the issue already has a category, do not just follow it; look again here. **Settings** means the "Issue workflow settings" table in `CLAUDE.md`.

## What to check

- **Content**: Will building what the issue says be right? Does it conflict with the documents or miss cases?
- **Scope**: Is it the size of one issue? If independent pieces of work are mixed, say it should be split. This does not apply to exploration issues ("Exploration" under `RESEARCH` in [categories.md](categories.md)); instead check that they do not touch irreversible actions and that they have a measurable goal, and ask in step 4 if not.
- **Category**: Does the attached category code match what the work really is?
- **Means of verification**: For each done criterion, do I have the command, data and screen access to run and check it myself now? The way to measure a numeric goal is one of these (the done criteria in step 6). If something is missing:
  - If I can provide it myself (make test data, write a check command), put that work in the plan.
  - If only the user can provide it (their account, keys, real data, a real device), ask with step 4's question.

  This looks at gaps that can be known before starting. Gaps that first appear during the work are handled by the retrospective's "Information".

## Order

1. **Read.** Read the documents the issue touches (the related ones among the "Read first" setting) and the related code. Also read the glossary (the "Glossary" setting) and the decision records of the area the issue touches (the "Decision records" setting; which ones, and which are in force: "Earlier records" in [decision-records.md](decision-records.md)), even when they are not among the "Read first" documents; skip either one whose setting is `none`. Read until you can explain how it works now and where this change reaches.
2. **Play back.** Rewrite the issue in your own words: what is wanted, why it is needed, how it is now, what it touches. If the issue changes a screen the user sees, walk through it in the order the user enters and uses it: what is visible on arrival, what they press, what happens when they leave and come back. If something feels awkward, ask in step 4 "may I change it like this?", even if the issue or an earlier decision says otherwise. Do not walk through issues that do not change a screen (including repositories without a screen). For an issue with a numeric goal, find in the issue the situation in which the user experiences that number (when, with which data) and write it down. If the situation you are about to measure differs from it, write that in step 3.
3. **Write the mismatches.** Where the issue conflicts with the documents, simpler paths, cases the issue missed, and these three:
   - **A word that differs from the glossary**: the issue uses a word differently from the glossary, or uses a word listed there under `_Avoid_`. Use the glossary's term in the plan and in what this issue makes, without asking, and write the replacement in the record. Ask in step 4 only when the issue, its epic and the documents leave unclear which thing is meant and the answer changes what is made.
   - **An issue that goes against a decision record**: ask in step 4 whether to reopen the decision.
   - **The same problem elsewhere**: the problem this issue handles is also in another place (another edition, another file), or what the issue changes has another defect. If it is small and in a file this issue changes, include it and say so in the record. Otherwise ask in step 4 whether to include it. Do not put it off as "outside the scope" to bring it up at the end. Yes: it is part of this issue, with its own done criteria. No: write that in the record, and do not bring it again at the PR review.
4. **Ask what only the user can decide.** Only about the "User-only decisions" setting, and what step 3 says to ask here. The questions under "Open questions" in the issue, which the user left open at registration, are asked here too, unless the user has answered them since. Ask together the questions that can be asked now (those whose answer does not depend on another open question): numbered, each with a recommended answer and a one-line reason, worded so that "yes" accepts it, and stop. A question that depends on an open one is asked after that answer, in this same step. A request for something only the user can provide has no recommended answer; put it in the same message. Before asking or requesting a check, look first:
   - **Do the documents answer it?**: If the "Read first" documents, the issue or decisions already made give the answer, use it. A decision record the issue goes against is not such an answer; ask as below.
   - **Can I check it myself?**: If the check you would ask for can be done with an available tool (a browser and so on), do it yourself.
   - **Is it an implementation detail?**: Do not ask about details of how to implement (comparison rules, data shapes, limits and so on). Decide on the implementation side and report the result briefly.

   What is left to the user is what only the user can do (for example a real action with their own account or keys).

   **Reopening a decision**: name the record, its decision and its reason, and ask whether to reopen it, saying what would be decided instead, so that "yes" settles both. If keeping the decision would leave nothing of the issue to do, say so in the question and recommend what to do with the issue; if the user ends the issue there, its change is only the record: write the answer in it and go on to after. "Earlier records" in [decision-records.md](decision-records.md) says what follows from each answer: when the decision is kept, the plan follows the record; when it is changed, the new record and the status line in the old one are part of this issue's change.
5. **Choose the implementation.** Choose it yourself and write the choice, the reason and the rejected alternatives in one or two lines. Then write down what later work must know, in the issue's worktree:
   - **A decision record**, when the choice meets the three conditions of "When to write" in [decision-records.md](decision-records.md), or when it replaces a record the user reopened in step 4 (then without the conditions).
   - **A glossary entry**, when the issue brings in a new term of the project's domain, or step 4 settled one. What is an entry and what is not: [glossary.md](glossary.md).

   Both are part of this issue's change and go through its pull request. When the setting is `none`, the first one creates the file or folder and fills the setting, as those documents say. A decision or term of this kind that first comes up later, while doing the work, is written the same way then.
6. **Record the result.** Write these five in the issue record's history.
   - What to make. Copy each output listed in the issue's "Inputs and outputs" (after 1 checks against this list)
   - What not to make
   - Done criteria: in a form the user can check without reading code (what is visible on screen, what is left in records, tests that pass). With a numeric goal (changing a time, size, count and so on to some value), write the target value and what is measured, in which situation, with which data. How to measure: "If there is a numeric goal, measure before changing" in [categories.md](categories.md)
   - Means of verification: how each done criterion is checked. If something was missing, what it was and how it was handled (put in the plan, or asked in step 4). The way to measure a numeric goal is pointed to, not repeated, if it is already in the done criteria
   - The category judged and why

If there is nothing to ask in step 4, go on to step 5 without stopping. After step 6, go to before 7.
