# Writing rules

Every post explains one tool or solves one problem. If a sentence doesn't help the reader run the tool or fix the problem, cut it.

## Structure

- Open with the problem in one or two sentences. No intro about "today's world".
- Show what the tool does with a screenshot or a command, not adjectives.
- Give the shortest path to run it. Link the README for the rest.
- End with the limits. No summary, no "conclusion", no call to action.
- Aim for under 600 words. A guide can be longer if every step is needed.

## Sentences

- One idea per sentence. Active voice. Name who does what: "MARS downloads the log", not "the log is downloaded".
- Use numbers instead of adverbs: "syncs 400 migrations in 2 minutes", not "syncs quickly".
- Use the plain word: use, help, many, if. Not leverage, facilitate, numerous, in the event that.
- No em dashes. Use a period or a comma.
- No "not just X, but Y". No groups of three for rhythm.
- Headings in sentence case. No emojis in headings or lists.
- Bold only UI labels the reader clicks, like **Settings**.

## Check before you publish

`scripts/check-prose.sh` runs in CI and fails on em dashes, curly quotes, and a list of words that usually mean filler. It doesn't replace reading the post out loud.
