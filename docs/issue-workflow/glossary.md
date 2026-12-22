# Glossary

The **glossary** is the documents named in the "Glossary" setting. It fixes one word for each thing of this project's domain, so that a session that did not see the conversation reads the word the same way. [Issue registration](registration.md) writes it. Issue processing ([brainstorming.md](brainstorming.md), [code-review.md](code-review.md)) and the [structure review](structure-review.md) follow it and add the new terms they bring in; those documents say when they ask and where they write. **Settings** means the "Issue workflow settings" table in `CLAUDE.md`.

## Entry

An entry has the term, what it is, and the words not to use for it.

```md
**<Term>**:
<what it is, in one or two sentences>
_Avoid_: <word>, <word>
```

- Say what the thing is, not what it does or how it is built.
- Where one thing has several words, choose one and list the others under `_Avoid_`. Leave the line out when there is no such word.
- Entries are written in English like the other documents of this edition. A word the user really says in another language can be listed under `_Avoid_`, as the user says it.

## What does not go in

Only terms particular to this project's domain are entries. These are not:

- General programming words (timeout, error type and the like), even when the project uses them a lot
- Implementation details (file names, function names, storage shapes)

## When to ask

During registration, from the survey to the drafts, when one of these comes up about a word that could be an entry:

- a word of the user, of the documents or of your own can be read two ways,
- the user uses a word differently from the glossary, or
- two words are used for one thing.

Say it and ask which is meant, with one proposed term, before going on. Ask as in "Rounds" under "Play-back" in [registration.md](registration.md), whether or not the word falls under the "User-only decisions" setting.

- Play-back is not done while a term that was asked about is unsettled. A term the user says to leave open is handled as "Rounds" says for a question left open, and gets no entry.
- A term that comes up after play-back, while drafting, is asked about before the draft goes on.
- What the glossary already settles is not asked again: when the user says a word listed under `_Avoid_` and means that entry's term, use the term.

Example: the user says "account", and the documents use both "user" and "customer" for the person who orders. Ask which is meant and propose one term. If the answer is "customer", the entry is **Customer** with "account" and "user" under `_Avoid_`. If the answer shows that "user" is a different thing, it is not listed there; it gets an entry of its own when what it is has been settled too.

## When to write

When a term is settled, write it into the glossary right then; do not gather terms for later.

- **Where**: in the registration's worktree, as step 1 of "Commit the document changes" under "Publish" in [registration.md](registration.md) says, not in the folder registration was called from. From the first write on, this registration reads the glossary and the "Glossary" setting there.
- **A changed meaning**: when the meaning of an existing entry changes, change the entry and tell the user so.
- **No glossary yet**: when the "Glossary" setting is `none`, create `GLOSSARY.md` in the repository root, a title and the entries, when the first term is settled (if a file of that name is already there, add to it), and write `GLOSSARY.md` as the value of the "Glossary" setting in `CLAUDE.md`. While no term is settled, no file is created.
- **Several glossaries**: when the setting names several documents, write into the one the term belongs to. When that is not clear, ask.
- **Shown and committed**: the changes to the glossary and to the setting are shown to the user at step 7 of registration and committed by the step "Commit the document changes".
