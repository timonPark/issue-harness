---
name: issue-new
description: Register a situation or a markdown file on GitHub as one epic and its sub-issues. Usage /issue-new <situation or file path>
disable-model-invocation: true
---

Register the situation or markdown file given as the argument as an epic and sub-issues. Without an argument, use the conversation so far as the input.

1. Read `docs/issue-workflow/registration.md`.
2. Follow that document's order. When a step reaches its "Done when", go to the next.
3. At step 5, if there are two or more sub-issues, show the list and stop before writing bodies. At step 7, show the epic summary and the sub-issue list and stop again. Publish only after the user says it can be registered.
