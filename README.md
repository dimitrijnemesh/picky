# three-strangers

A Claude Code plugin that turns one sentence into a checked app. It interviews you, researches the idea, lets you choose between three drafts, builds, and then lets people who know nothing about the project judge the result.

> Version 0.1.0. Not measured against plain Claude yet. The numbers will be here, whichever way they go.

## Install

```text
/plugin marketplace add dimitrijnemesh/three-strangers
/plugin install three-strangers@three-strangers
```

It brings its own browser, Microsoft's [Playwright MCP](https://github.com/microsoft/playwright-mcp), which needs Node.js and Chrome. For better-looking drafts, add Anthropic's design skill. The plugin uses it when it's there:

```text
/plugin install frontend-design@claude-plugins-official
```

## Use

```text
/three-strangers:build a page that tells freelancers what is left of a payment after fees and tax
```

A short version with fewer agents:

```text
/three-strangers:build quick a page that ...
```

A run is long, so auto mode is the comfortable way to use it. If a run stops, start the command again in the same folder. It continues from `three-strangers/PROGRESS.md`.

## What happens

1. **Interview.** Claude asks what it would otherwise guess, and writes `SPEC.md`.
2. **Research.** Three agents look at alternatives, people and facts. You get a verdict, and nothing is built before your yes.
3. **Hidden exam.** An examiner writes test scenarios from the spec. They are sealed, so the builder can't build to the test.
4. **Three drafts.** Three agents draw the main screen in three directions. You choose.
5. **Build.** One builder, not a team. Tests run as a script, and a hook won't let the builder finish while they fail.
6. **Exam.** A tester who has never seen the app runs the hidden scenarios.
7. **Three strangers.** A newcomer on a phone, a sceptic and someone who breaks things. They see only the app. At most three remarks each, with evidence and without scores.
8. **Fixes.** At most three rounds, and only for problems that can be reproduced.
9. **Report.** What is proven, what is open, and what nobody checked.

### Optional: three real people

```text
/three-strangers:people
```

This writes a message for you to send to three people, and shows the same version to three new AI strangers. Paste the answers, and you get fixes and a comparison: what only AI found, what only people found, and what both found. The plugin never contacts anyone itself.

## Your own strangers

Copy `skills/build/strangers.md` to `three-strangers/strangers.md` in your project and describe the people you build for.

## What it touches

- It writes to your project: the app itself and the folder `three-strangers/`.
- While one of its commands is active, hooks run four small shell scripts from this repository. They block access to the hidden exam, encode it, and check that the tests are fresh. The hooks don't run commands from your project and don't use the network.
- While a command is active, the agents may use the plugin's own browser without asking you each time. It starts empty, without your logins, and closes with the session.
- It doesn't publish, push, pay or send anything.

## Limits

- The exam is hidden from an honest agent. It is not locked away from a determined one.
- AI strangers find the obvious problems. They don't replace real people. That is why the optional round exists.
- A full run starts more than ten agents, so it uses far more tokens than a single prompt. For a small change, plain Claude is the better tool.

## Where the ideas come from

Scenarios kept away from the builder: [StrongDM's software factory](https://factory.strongdm.ai/). Hiding tests brings cheating close to zero: [ImpossibleBench](https://arxiv.org/abs/2510.20270). AI people walking through a running app: [Dress Rehearsal](https://github.com/taltara/dress-rehearsal). Why real people still matter: [What Would GPT Click](https://arxiv.org/abs/2605.18302). Measuring a skill against plain Claude before trusting it: [gstack](https://github.com/garrytan/gstack/blob/main/docs/cut-skills.md).

Built with Claude Code. MIT licence.
