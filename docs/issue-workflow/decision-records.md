# Decision records

A decision record is a short file that says what was decided and why, so that a later session does not question the decision again or undo it without knowing the reason. [Issue registration](registration.md), issue processing ([brainstorming.md](brainstorming.md), [code-review.md](code-review.md)) and the [structure review](structure-review.md) read them and add to them; for the last two, those documents say when they ask and where they write. In this document, **settings** means the "Issue workflow settings" table in `CLAUDE.md`.

The "Decision records" setting names the folder they are in. It is `none` while there is no record; a settings table without this item is read as `none`.

## When to write

Write a record only when all three are true:

1. **It is hard to reverse.** Changing one's mind later costs something real.
2. **It surprises without context.** A later reader would ask why it was done this way.
3. **It comes from a real trade-off.** There were real alternatives, and one was chosen for a stated reason.

If one is missing, write no record; a decision that belongs in the epic stays there with its reason. The name of a variable, for example, is easy to change and gets no record.

What usually qualifies:

- The shape of the structure
- A technology choice that locks in
- Where a boundary lies, and what is deliberately not done
- A deliberate departure from the obvious way
- A constraint that cannot be seen in the code
- A rejected alternative whose rejection is not obvious

**At registration.** When a decision made in play-back or while drafting meets the three conditions, write the record then; do not gather records for later. This holds whoever decided it.

- Write it in the worktree that "Commit the document changes" under "Publish" in [registration.md](registration.md) gives for registration's document changes.
- If the "Decision records" setting is `none`, create the folder `docs/adr/` with this first record, and write `docs/adr/` as the value of the setting in `CLAUDE.md` (add the row if the table does not have it).
- In the epic, "Implementation decisions" has the decision in one line with who decided it, and the file name of the record. The reason is only in the record.
- New and changed records are shown at step 7 (user confirmation) with the other changed documents, and "Commit the document changes" commits them. Remove a record the user does not want, together with what was written because of it: the setting's value if no record is left. The decision then stays in the epic with its reason. A record that replaces an earlier one is not simply removed, because the earlier one would be in force again: say so, and ask whether to keep the new record or to go back to the earlier decision. Going back also removes the status line in the earlier record and changes the drafts.

## A rejected proposal

When the user rejects a proposal, for example a candidate of the structure review, the rejection can be recorded so that it is not proposed again. This case does not need condition 1; conditions 2 and 3 still apply.

- **Only for a reason that will still hold when it is proposed again.** A reason that will pass, like "not now", gets no record.
- **Only when the user says yes.** Say in one line that it can be recorded so it is not proposed again, and show the text of the record. Say it in the next message that waits for the user anyway (the next round of questions, or a confirmation), not as a stop of its own. Without a yes, write nothing.

## Format

One file per decision, in the folder of the "Decision records" setting, named `NNNN-<short English name>.md`. The short name has only lowercase letters, digits and `-`. Records are written in English like the other documents of this edition.

```markdown
# <The decision as a title>

<One to three sentences: the context, what was decided, and why.>

Decided by: <the user | the documents | the implementation side>
```

Example, `0001-data-in-files.md`:

```markdown
# Keep data in files, not in a database

One person uses the tool on one machine, and the data has to stay readable without it. We compared files with a database and keep the data in files, because a database adds a server to run and backups nobody would make.

Decided by: the user
```

Add these only when they say something the sentences do not:

- **Status**: a line `Status: <status>` under the title, for example when the record was replaced ("Earlier records" below)
- **Options considered**: the alternatives, with why each was not chosen
- **Consequences**: what follows from the decision that a reader would not expect

**The number.** Four digits, starting at `0001`: the next after the highest one on the remote default branch, counting also the records this same work has already added. Gaps are not filled.

**Two records with the same number.** Two pieces of work at the same time can take the same number, and git reports no conflict when the names differ. So whenever you bring the default branch in while a record of yours is not on it yet, list the folder and look for a number that appears twice. The record that is not on the default branch yet takes the next free number. Change the places that name it too: the epic and sub-issue drafts, other records, documents.

## Earlier records

Step 2 of registration (survey) reads the records of the area the request touches: go through the titles in the folder and read the ones that concern it. Read the setting and the records as they are on the remote default branch (`git fetch origin`, then `git show origin/<default branch>:<path>`), because the folder registration was called from may be older. A record with a "replaced by" status is not in force; follow the one it names.

When the request goes against a record, say so in play-back: name the record, its decision and its reason, and ask whether to reopen the decision. Ask as in "Rounds" under "Play-back" in [registration.md](registration.md).

- **Not reopened**: the record stays as it is, and the drafts follow it. If nothing of the request is left then, do not register; say so.
- **Reopened and changed**: write a new record with the new decision and why it changed, also when the three conditions are not all met. In the old one add one line under the title, `Status: replaced by <file name of the new record>`. Nothing else in the old record changes.
- **Reopened and kept**: change nothing in the old record.
