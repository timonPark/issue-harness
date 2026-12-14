---
name: issue
description: Process one GitHub issue with the issue workflow (before → branch → after). Usage /issue <issue number>
disable-model-invocation: true
---

Process the issue number given as the argument with the issue workflow. Without an argument, ask for the number.

1. Read `docs/issue-workflow/README.md` and `work_history/README.md`.
2. Check whether `work_history/` has a record file for this issue number.
   - If not, start from before 1.
   - If so, read its last history entry and pauses table, fill the resume time, and continue from the step where it stopped.
3. Follow the workflow document's order. When a step reaches its "Done when", add a history entry and go to the next.
4. At the stops the document defines, write the pauses table, say in one line what you are waiting for, and stop.
