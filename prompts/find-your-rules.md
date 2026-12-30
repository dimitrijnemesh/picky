# Find your own rules

This plugin is one person's list of corrections. Yours is different, and Claude Code can find it: your old conversations are on your computer. Open Claude Code in any folder and paste this. You don't need the plugin for it.

```text
Read my past Claude Code conversations on this computer: ~/.claude/projects/**/*.jsonl

1. Write a small script that keeps only the messages I typed myself. Skip tool results, system text, pasted logs and anything longer than 500 characters. Before you save or show anything, throw away every message that could hold a secret: words like password, key, token or seed; four groups of four letters; 20 or more letters and digits in a row; 12 or more words in a row that are all 3 to 8 letters long; a long list of numbers in brackets. If you still meet a secret, don't repeat it. Tell me its date and project, so that I can change it.
2. Find the messages where I corrected you, asked you to undo something, or had to repeat a request. Group them by what went wrong. Keep only what happened on at least 3 different days.
3. For each group show me two or three of my own messages, word for word, with dates, and one rule that would have prevented them. A rule has to be something you can check, like "look at the page at 375 px before you say it is done", not "be careful".

Show me the list, at most 12 rules, the most frequent first. Change nothing yet. After I say yes, add the rules to ~/.claude/CLAUDE.md, so that they work in every project.
```

On the author's history (12 weeks, almost 1,200 messages) it took less than two minutes and gave 12 groups. A second run gave 11: the grouping changes a little, the complaints don't.

Claude Code also has a command of its own, `/insights`. It writes a broader report about your sessions: which projects you work in, where things go wrong, which features to try. This prompt keeps only what you repeated on at least 3 days, in your own words, with one rule for each that Claude can check.

Claude Code keeps chats from the terminal for 30 days unless you change `cleanupPeriodDays`, so you may see one month and not twelve weeks.

Old chats can hold passwords and keys. The prompt throws such messages away before anything is shown. On an invented history with six planted secrets, among them a wallet phrase and a private key, two runs let none of them through. No filter catches everything, so if one still turns up, change it.

Claude Code reads `~/.claude/CLAUDE.md` at the start of every session, so your rules also hold inside the plugin.
