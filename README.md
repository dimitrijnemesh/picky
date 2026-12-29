# three-strangers

A Claude Code plugin for building small apps and for improving the ones you already have. A new app starts with one sentence. Claude asks about the rest, researches the idea, and shows you well-known sites from the same field, so you can point at a look you like. Then it draws three versions of the main screen and builds the one you choose. Then agents that know nothing about the project test it. At the end you get a report: what works, what doesn't, and what nobody checked.

## Does it help?

One sentence, "Make a page that shows how many hryvnias I really keep from a crypto bounty", three times, on Claude Opus 5.6. The 30 checks were written before any code. Two AI graders didn't know which page was which.

| | Checks passed | Time | Cost at API prices |
|---|---|---|---|
| Just the sentence | 25 of 30 | 3 min | $0.69 |
| The sentence and the answers to the plugin's questions | 29 of 30 | 9 min | $1.98 |
| The plugin | 29 of 30 | 48 min | $8.32 |

On these checks the whole gain came from the questions, and you can have that part without the plugin: ask Claude to ask you first. The rest of the plugin found and fixed six more problems that weren't on the list, in a page that had already passed its own tests. The strangers also named a mistake in the owner's own wishes. The second and third rows also had a browser and Anthropic's design plugin; the first one had neither. This is one task with one run each, so take it as a hint and not as proof.

## Install

Open Claude Code in a terminal and type these two lines, one after the other:

```text
/plugin marketplace add dimitrijnemesh/three-strangers
/plugin install three-strangers@three-strangers
```

It's free. It comes from this repository and not from an official store, so look through the files first. There are about thirty, all short.

You need Node.js and Google Chrome, because the agents use your app in a real browser ([Playwright MCP](https://github.com/microsoft/playwright-mcp) by Microsoft). Tested on macOS. Linux should work. Windows needs Git Bash, and nobody has tried it yet.

For better-looking drafts, add Anthropic's design skill. The plugin uses it when it's there:

```text
/plugin install frontend-design@claude-plugins-official
```

## Use

```text
/three-strangers:build a page that tells freelancers what is left of a payment after fees and tax
```

### In a project you already have

```text
/three-strangers:improve let people pay for several months at once
/three-strangers:improve
```

With a wish, Claude changes only that and follows the code and the look you already have. Without one, three strangers use your app first, and you choose from a short list of problems with pictures. Before anything changes, Claude writes down what works today, and half of the hidden exam checks that it still does. It never commits for you.

### Short version

Put `quick` before the idea:

```text
/three-strangers:build quick a page that ...
```

| | Full | Quick |
|---|---|---|
| Rounds of questions to you | up to 3 | 1 |
| Research | 3 agents | no |
| Looks from real sites | 6 | no |
| Drafts to choose from | 3 | no |
| Hidden exam | 10 scenarios | 5 scenarios |
| Strangers | 3 | 1 |
| Agents started | 12 or more | 3 or more |

A full run uses far more time and tokens than a single prompt (see the table above). A quick run on a cups-to-grams page took 7 minutes and $1.08 with Claude Sonnet 5.6. For a small change, plain Claude is the better tool.

Auto mode is the comfortable way to run it: Claude Code reviews each action itself instead of asking you every time. Press Shift+Tab until it says auto, or read [how it works](https://code.claude.com/docs/en/permission-modes) first.

If a run stops, start the command again in the same folder. It continues where it was.

## What happens

1. **Interview.** Claude asks what it would otherwise guess, and writes down what the app has to do.
2. **Research.** Three agents look at alternatives, people and facts. You get a verdict, and nothing is built before your yes.
3. **Looks.** A scout photographs six well-known sites from your topic. You point at the ones you like. The drafts borrow their qualities, never their brand.
4. **Hidden exam.** An examiner writes test scenarios from the same description. They are packed away, so the builder can't build to the test.
5. **Three drafts.** Three agents draw the main screen in the look you pointed at, and check their own drawing in a browser. You choose one, or send them back.
6. **Build.** One builder, not a team. If it wants to finish while its own tests fail, a script sends it back, at most three times in a row.
7. **Exam.** A tester who has never seen the app runs the hidden scenarios.
8. **Three strangers.** A newcomer on a phone, a sceptic, and someone who breaks things. They see only the app. Each gives at most three remarks, with evidence and without scores.
9. **Fixes.** At most three rounds, and only for problems that can be reproduced.
10. **Report.** What is proven, what is open, and what nobody checked.
11. **Your turn.** Say what you would change. Claude changes only that, shows before and after, and keeps every version. If the previous one was better, say so and it's back.

### Optional: three real people

```text
/three-strangers:people
```

This writes a message for you to send to three people, and shows the same version of the app to three new AI strangers. Paste the answers, and you get fixes and a comparison: what only AI found, what only people found, and what both found. The plugin never contacts anyone itself.

## Where the rules come from

The author built a product with Claude Code for 12 weeks and typed almost 1,200 messages. Read back, they were the same 12 corrections over and over: the picture is cut off, it changed what nobody asked for, bring the previous version back. This plugin is those corrections, turned into steps and checks. The ones about looks are in [eye.md](skills/build/eye.md).

Your list is different. [This prompt](prompts/find-your-rules.md) finds it in your own chat history in a few minutes, and you don't need the plugin for it.

## Your own strangers

Copy `skills/build/strangers.md` to `three-strangers/strangers.md` in your project and describe the people you build for.

## What it touches

- It writes to your project: the app, and a folder called `three-strangers/` with its notes.
- As long as the plugin is switched on, Claude Code runs three small scripts from this repository by itself, in every project. One keeps the exam hidden, one packs it, and one reminds the builder to run the tests. Outside a run they find nothing to do and stop at once. They write only to the folder `three-strangers/` and don't use the network. A fourth script runs your project's own tests, and Claude starts it like any other command.
- The browser starts empty, without your logins.
- Claude is told not to publish, push, pay or send anything, and to offer it to you instead.

## Limits

- The exam is hidden from an honest agent. It isn't locked away from one that is determined to read it.
- The tester and the strangers are Claude too, so they can share the builder's blind spots.
- AI strangers don't replace real people. In [one study](https://arxiv.org/abs/2605.18302), AI clicked differently from people in 53% of the tasks. That is why the optional round exists.

## Where the ideas come from

- Test scenarios that the builder never sees: [StrongDM's software factory](https://factory.strongdm.ai/). In [ImpossibleBench](https://arxiv.org/abs/2510.20270), hiding the tests brought cheating close to zero. We haven't measured that for this plugin.
- AI people who walk through a running app: [Dress Rehearsal](https://github.com/taltara/dress-rehearsal).
- Measuring a skill against plain Claude before trusting it: [gstack](https://github.com/garrytan/gstack/blob/main/docs/cut-skills.md).

Built together with Claude Code. MIT licence.
