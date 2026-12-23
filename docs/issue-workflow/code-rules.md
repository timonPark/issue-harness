# Code rules

Nine principles for code. Steps that write code follow them, and the independent review ([code-review.md](code-review.md)) checks them, when the "Code rules" setting names this document. **Settings** means the "Issue workflow settings" table in `CLAUDE.md`.

## Where they apply

- **Which code**: code that an issue writes or changes, tests included. Code the change does not touch is not a finding of the review.
- **A function that already breaks a principle**: a change does not make it worse, and does not have to fix the rest; what the function broke before the change is not a finding of the review either. Lines added to a function that is already too long go into a function of their own, and only the call is added to the old one. Changing a line that is already there does not mean splitting the function.
- **When the language lacks it** (types, classes, immutable objects): the principle is skipped for that language, without a note. The other principles hold. The other way round, where the language or a library requires a class, a class that only holds functions does not break principle 8.
- **A repository's own rules come first**: where a rule of the repository says something else than a principle, the repository's rule is followed. A repository that copied the template adds and changes rules among its own, not in this document: an update of the template replaces it.

## The nine principles

1. **A name that shows the purpose.** The name alone tells what a function, variable or file is for.
2. **Functions of 20 lines or fewer.** Count the lines of the body without blank lines and comment lines. A longer function is split by what it does, not cut at line 20.
   - A program in another language held in a function, such as a query or a text filter, is not counted as lines of the function, but follows principles 1, 4 and 6.
   - Code at the top level of a file, outside any function, counts as one function.
   - A single test case has no line limit. Helper functions of tests do.
3. **Explicit types.** Where the language can state types, state them for arguments, return values and the fields of data. A local variable whose type is plain from its value needs none.
4. **One job per function.** If what a function does cannot be said in one sentence without "and", split it. Do not mix a calculation with outside work (network, files, storage, the current time) in one function. For a function that only calls others in order, that order is its one job.
5. **TDD.** When behaviour is added or changed, write the failing test first, see it fail, then implement. Write the failure seen in the issue's record.
   - This holds for code that is merged and stays. A one-off patch of a `DATA` issue and code of a `RESEARCH` issue that is not merged need no failing test first.
   - Where the category's own steps say how tests come in (`FIX` and `REFACTOR` in [categories.md](categories.md)), follow those steps.
   - A test added while applying a review's findings is checked as "Applying" in [code-review.md](code-review.md) says.
6. **Comments only where needed.** Write what the code cannot show: the reason, a condition that must hold, the odd behaviour of something outside. Do not restate the code; a comment that does is removed. When the code changes, change its comment.
7. **Functional style.** Write calculations and decisions as pure functions: the same input gives the same result, and what was passed in is not changed. Outside work stays with the caller.
8. **Object orientation.** Functions are the default. Use a class only to hold data that belongs together, or to keep a state together with the rules that protect it. The state is not changed directly from outside. Inherit only when a library requires it, or to tell kinds of errors or data apart.
9. **Immutable objects.** An object that holds data is not changed after it is made; a changed value is a new object. There are two exceptions, each with the reason in a comment: an object whose purpose is to collect progress, and one that a library requires to be changeable.
