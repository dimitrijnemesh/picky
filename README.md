# Picky

A Claude Code plugin that is as picky about your app as you are.

It builds a small app from one sentence, or works on the one you already have. It asks before it builds and looks up what your answers depend on. It lets you point at real sites you like and choose between three drafts. Then it gets picky: a hidden exam, and three AI users who try the app in a real browser. A newcomer, a sceptic and a careless one. They aren't allowed to read the code. At the end you get a report: what works, what doesn't, and what nobody checked.

![Eight steps of /picky:build. Before it builds: asks, looks up, asks again, draws three. After it builds: own tests, hidden exam, three AI users, your turn.](docs/what-picky-does.jpg)

## Does it help?

One sentence, "Make a page that shows how many hryvnias I really keep from a crypto bounty", five times on Claude Opus 5.6. The [30 checks](docs/checks.md) were written before any code. AI graders read a record of each page and didn't know which was which.

| What Claude got | Checks passed | Time | Cost at API prices |
|---|---|---|---|
| Just the sentence | 25 of 30 | 3 min | $0.69 |
| The sentence and "ask me up to 8 questions first" | 25 of 30 | 5 min | $1.04 |
| The sentence and [this prompt](prompts/build.md) | 28 of 30 | 10 min | $1.93 |
| The sentence and the answers to Picky's questions | 29 of 30 | 8 min | $1.98 |
| Picky | 29 of 30 | 48 min | $8.32 |

So on these checks good answers do the work, and Picky's extra steps add nothing. They add something the checks didn't cover. The hidden exam and the AI users found six more problems in a page that had already passed its own tests, and all three users named a mistake that the owner had asked for. You can have the AI users alone, without the plugin: [here is the prompt](prompts/three-users.md). The page itself is [here](https://dimitrijnemesh.github.io/picky/demo/), with the mistake left in.

This is one task with one run each, so take it as an example and not as proof. The last two rows also had a browser and Anthropic's design plugin. Nine of the 30 checks come from the owner's answers, so the first row started behind. The agent that wrote the checks had seen some notes from Picky's research. Two earlier versions of the plugin did the same task while it was being built, and the table shows only the finished one. It was called three-strangers when it was measured. No real person has tried the page yet.

## Install

Open Claude Code in a terminal and type these two lines, one after the other:

```text
/plugin marketplace add dimitrijnemesh/picky
/plugin install picky@picky
```

It's free. It comes from this repository and not from an official store, so look through the files first. There are about forty, all short.

You need Node.js 20 or newer and Google Chrome, because the agents use your app in a real browser ([Playwright MCP](https://github.com/microsoft/playwright-mcp) by Microsoft). Tested on macOS. Linux should work. Windows needs Git Bash, and nobody has tried it yet.

Its browser tool starts with every session, so switch the plugin off when you don't use it: `/plugin disable picky@picky`.

For better-looking drafts, add Anthropic's design skill. The plugin uses it when it's there:

```text
/plugin install frontend-design@claude-plugins-official
```

## Use

```text
/picky:build a page that tells freelancers what is left of a payment after fees and tax
```

### In a project you already have

```text
/picky:improve let people pay for several months at once
/picky:improve
```

With a wish, Claude changes only that and follows the code and the look you already have. Without one, three AI users try your app first, and you choose from a short list of problems with pictures. Run it on your own computer or on a copy with test data. Before anything changes, Claude writes down what works today, and half of the hidden exam checks that it still does. It never commits for you.

### When it's too big for one go

```text
/picky:project a site where our team tracks bounties, deadlines and who gets what
```

One builder loses the thread in a big project. Here Claude leads and others work:

1. **Questions and research**, as in a normal run, plus an agent that looks for what could sink the project.
2. **A plan.** 3 to 8 parts. No file belongs to two parts, and everything the parts share is written down first. Three judges attack the plan before you approve it: the one who pays, the one who will have to maintain it, and an opponent.
3. **Building in waves.** Up to three builders at once, each with its own part. After every wave a script lists the changed files, so Claude sees if somebody touched what wasn't theirs. Then it joins the parts and shows you what works.
4. **Testers of every kind:** the hidden exam, rights and data, money, what happens when a service is down, phone and keyboard, a thousand records. Only those that your project needs.
5. **Judges with different points of view**, then fixes, at most three rounds. Where judges contradict each other, you decide.

It works in an existing project too. It takes hours and many agents, and you can stop after the first wave.

### Judges for anything

```text
/picky:judge https://my-page.example would a freelancer trust it?
/picky:judge pitch.md it's for a hackathon jury
```

Three to five judges look at a page, a text, a design or a plan. Each has a different point of view, for example the one who pays, the one in a hurry, the opponent or the checker, and none of them sees what the others say. Claude checks every remark, throws out what isn't true, and gives you at most seven points. No scores: you choose what to change. The points of view are in [views.md](skills/judge/views.md), and you can write your own.

### Short version

Put `quick` before the idea:

```text
/picky:build quick a page that ...
```

| | Full | Quick |
|---|---|---|
| Rounds of questions to you | up to 3 | 1 |
| Research | 3 agents | no |
| Looks from real sites | 6 | no |
| Drafts to choose from | 3 | no |
| Hidden exam | 10 scenarios | 5 scenarios |
| AI users | 3 | 1 |
| Agents started | 12 or more | 3 or more |

A full run uses far more time and tokens than a single prompt (see the table above). Two quick runs on a cups-to-grams page took 7 and 8 minutes and cost $1.08 and $1.43 with Claude Sonnet 5.6. For a small change, plain Claude is the better tool.

Auto mode is the comfortable way to run it: Claude Code reviews each action itself instead of asking you every time. Press Shift+Tab until it says auto, or read [how it works](https://code.claude.com/docs/en/permission-modes) first.

If a run stops, start the command again in the same folder. It continues where it was.

## What happens in /picky:build

1. **Interview.** Claude asks what it would otherwise guess, and writes down what the app has to do.
2. **Research.** Three agents look at alternatives, people and facts. You get a verdict, and nothing is built before your yes.
3. **Looks.** A scout photographs six well-known sites from your topic. You point at the ones you like. The drafts borrow their qualities, never their brand.
4. **Hidden exam.** An examiner writes test scenarios from the same description. They are packed away, so the builder can't build to the test.
5. **Three drafts.** Three agents draw the main screen in the look you pointed at, and check their own drawing in a browser. You choose one, or send them back.
6. **Build.** One builder, not a team. If it wants to finish while its own tests fail, a script sends it back, at most three times in a row.
7. **Exam.** A tester who has never seen the app runs the hidden scenarios.
8. **Three AI users.** A newcomer on a phone, a sceptic, and a careless one who types nonsense. They see only the app. Each gives at most three remarks, with evidence and without scores.
9. **Fixes.** At most three rounds, and only for problems that can be reproduced.
10. **Report.** What is proven, what is open, and what nobody checked.
11. **Your turn.** Say what you would change. Claude changes only that, shows before and after, and keeps every version. If the previous one was better, say so and it's back.

### Optional: three real people

```text
/picky:people
```

This writes a message for you to send to three people, and shows the same version of the app to three new AI users. Paste the answers, and you get fixes and a comparison: what only AI found, what only people found, and what both found. The plugin never contacts anyone itself.

## Where the rules come from

The author built a product with Claude Code for 12 weeks and typed almost 1,200 messages. Claude read them and sorted the corrections into 12 groups: the picture is cut off, it changed what nobody asked for, bring the previous version back. Most of them became a step or a check here. The ones about looks are in [eye.md](skills/build/eye.md).

Your list is different. [This prompt](prompts/find-your-rules.md) finds it in your own chat history in a few minutes, and you don't need the plugin for it.

## Your own AI users

Copy `skills/build/ai-users.md` to `picky/ai-users.md` in your project and describe the people you build for.

## What it touches

- It writes to your project: the app, and a folder called `picky/` with its notes.
- As long as the plugin is switched on, Claude Code runs three small scripts from this repository by itself, in every project. One keeps the exam hidden, one packs it, and one reminds the builder to run the tests. Outside a run they find nothing to do and stop at once. They write only to the folder `picky/` and don't use the network. A fourth script runs your project's own tests, and Claude starts it like any other command.
- The browser starts empty, without your logins. The agents may run small scripts of their own in it, and Claude Code doesn't ask you about each one.
- Claude is told not to publish, push, pay or send anything, and to offer it to you instead.

## Limits

- `/picky:project` and `/picky:judge` are new. The table at the top doesn't cover them.
- The exam is hidden from an honest agent. It isn't locked away from one that is determined to read it.
- The tester and the AI users are Claude too, so they can share the builder's blind spots.
- AI users don't replace real people. In [one study](https://arxiv.org/abs/2605.18302), AI clicked differently from people in 53% of the tasks. That is why the optional round exists.

## Where the ideas come from

- Test scenarios that the builder never sees: [StrongDM's software factory](https://factory.strongdm.ai/). In [ImpossibleBench](https://arxiv.org/abs/2510.20270), hiding the tests brought cheating close to zero. We haven't measured that for this plugin.
- AI people who walk through a running app: [Dress Rehearsal](https://github.com/taltara/dress-rehearsal).
- Measuring a skill against plain Claude before trusting it: [gstack](https://github.com/garrytan/gstack/blob/main/docs/cut-skills.md).

Built together with Claude Code. MIT licence.
