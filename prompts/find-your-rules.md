# Find your own rules

This plugin is one person's list of corrections. Yours is different, and Claude Code can find it: your old conversations are on your computer. Open Claude Code in any folder and paste this. You don't need the plugin for it.

```text
Read my past Claude Code conversations on this computer: ~/.claude/projects/**/*.jsonl

1. Write a small script that keeps only the messages I typed myself. Skip tool results, system text, pasted logs and anything longer than 500 characters. Before anything is saved or shown, throw away every message that could hold a secret: words like password, key, token or seed, four groups of four letters (that is how Google app passwords look), or an unbroken string of 20 or more letters and digits. If you still meet one, don't repeat it. Tell me its date and project, so that I can revoke it.
2. Find the messages where I corrected you, asked you to undo something, or had to repeat a request. Group them by what went wrong. Keep only what happened on at least 3 different days.
3. For each group show me two or three of my own messages, word for word, with dates, and one rule that would have prevented them. A rule has to be something you can check, like "look at the page at 375 px before you say it is done", not "be careful".

Show me the list, at most 12 rules, the most frequent first. Change nothing yet. After I say yes, add the rules to CLAUDE.md.
```

On the author's history (12 weeks, almost 1,200 messages) it took less than two minutes and gave 12 groups. A second run gave 11: the grouping changes a little, the complaints don't.

Old chats can hold passwords and keys. The prompt throws such messages away before anything is shown, but no filter catches everything. If one still turns up, revoke it.

To use your rules inside the plugin, put them in your project's `CLAUDE.md`. Claude Code reads that file at the start of every session.
