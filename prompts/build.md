# The way of working, as one prompt

The steps of Picky without the plugin, for a new page or a small app. Put your idea in the last line.

```text
Before you build anything, ask me what only I can know: up to 4 questions at a time, each with 2 to 4 options and the one you would choose. Then look up every rule, price and limit the result depends on, with its source and date. If a fact goes against what I asked for, show me both and ask again.

After you build it, use it like three different people: a newcomer on a phone, a sceptic who checks the numbers another way, and someone careless who types nonsense. Fix what stops them. At the end, tell me what you couldn't check.

<your idea in one sentence>
```

## Is it tested?

Once, on the task from the [README](../README.md): 28 of 30 checks, against 25 for the same sentence alone and 25 for the sentence with "ask me up to 8 questions first". It took 10 minutes and $1.93 on Claude Opus 5.6. It was written after the results of the other versions were known, so its score may be a little flattering. The tested text said "three strangers" where it now says "three different people". Nothing else has changed.

How it differs from "ask me questions first": Claude looks up the rules between two rounds of questions, finds one that goes against a wish, and comes back with both before it builds. One run can't show which part of the prompt helped. Two of the three extra points were a dated rate and named sources, and the prompt asks for those directly.

Its weak spot is the last part. Claude plays the three people itself, and it doesn't notice everything it built. Finish with [three separate AI users](three-users.md).
