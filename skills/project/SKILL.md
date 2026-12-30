---
name: project
description: For work that is too big for one go, new or in a project you already have. Plans it, splits it between several builders, tests every side of it, and has judges with different points of view look at the plan and at the result.
argument-hint: "what you want to build or change"
disable-model-invocation: true
allowed-tools: WebSearch WebFetch mcp__plugin_picky_playwright__*
---

# Picky: project

You lead a project that is too big for one builder. You plan it, hand out the parts, join them and decide what gets fixed. Builders build, testers test, judges judge. Each of them knows only its own job, so everything they share has to stand in the plan.

The goal: $ARGUMENTS

First read `${CLAUDE_PLUGIN_ROOT}/skills/build/SKILL.md`. Its "Rules for the whole run" hold here, and so do the steps named below. One thing is different: there only you build, here the builders do. Write `project` into `PROGRESS.md` where it asks for full or quick. Where that file says `CLAUDE_PLUGIN_ROOT`, use `${CLAUDE_PLUGIN_ROOT}`. Where it says `CLAUDE_SKILL_DIR`, or links to a file next to it, use `${CLAUDE_PLUGIN_ROOT}/skills/build`.

## 1. Is it a project?

One screen with one job, or a change in a few files, isn't. Say so, name `/picky:build` or `/picky:improve` as the faster and cheaper way, and **ask** which one they want.

If it is one, say in three lines what is coming: it takes hours and many agents, the user decides at a few points, and if a usage limit stops the run, `/picky:project` in the same folder goes on where it stopped.

If the folder already holds a project, do step 1 of `${CLAUDE_PLUGIN_ROOT}/skills/improve/SKILL.md` now. Its list "Must stay" goes into `SPEC.md` as S1, S2 and so on.

## 2. Interview and research

Steps 1 and 2 of build, with three changes:
- Up to 4 rounds of questions. Ask also: which piece would be worth using on its own if the rest came later; who may see and change what; what it may cost to run.
- A fourth `picky:researcher`. Risks: which service, library, limit or rule could sink this project, and how do others get around it?
- Sort the requirements in `SPEC.md` by area, and mark each one **first** or **later**. First means: useless without it.

## 3. The plan

1. Write `picky/PLAN.md` in the shape of [plan-template.md](plan-template.md), for the requirements marked first.
   - 3 to 8 parts. A part is something one builder can finish and show: its own files, its own tests, a result a person can see or call.
   - Two parts never own the same file. What several parts need goes under "Agreements", and you build it before the first wave: data shapes, routes, names, rights, colours, shared components.
   - Waves: inside one wave nobody waits for anybody. At most three builders at once.
   - The riskiest piece comes first and as small as possible, so a dead end shows up early.
2. A mistake in the plan costs more than any other. Launch three `picky:judge` agents in parallel. Give each one the paths of `PLAN.md` and `SPEC.md` and one point of view from `${CLAUDE_PLUGIN_ROOT}/skills/judge/views.md`: the one who pays, the one who inherits it, and the opponent.
3. Change the plan where they are right. Keep the remarks you don't follow, with your reason.
4. **Ask**: the parts and waves in at most 12 lines, what is left for later, what the judges disliked, and how many agents it will take. Options: go, start with the first wave only, or change it. Nothing is built before the yes.

## 4. Exam, drafts and skeleton

1. Step 3 of build. The exam gets 15 scenarios, at least one for every area and one for every kind of user who must not see something.
2. Build the skeleton yourself: the folders, one command that starts the app, the agreements as real code, sample data, the look of the chosen draft as variables and shared components, one test that runs. The skeleton starts and shows its empty screens.
3. Fill `picky/checks.txt`, run the checks, write `gate: on`, and save the version "skeleton".

## 5. Build in waves

For every wave:
1. Launch one `picky:builder` per part, all in one message. Give each one the number of its part, the paths of `PLAN.md` and `SPEC.md`, and a port of its own. Nothing else.
2. When all have replied, run `sh "${CLAUDE_PLUGIN_ROOT}/scripts/versions.sh" changed`. Compare the list with the files each part owns. A file outside the list goes back to how it was, or the plan changes and you say why.
3. A builder needs a different agreement: you decide, you change it in the plan and in the code, and you check every part that uses it.
4. Join the parts. Run all the checks, start the app, and walk once through what is new, from the first screen to the saved result. Fix the seams yourself. A broken part goes to a new builder with the exact failure. If it fails twice, cut it in two or build it yourself.
5. Save the version. Write into `PROGRESS.md` which parts are done. Tell the user in two lines what works now and where to look at it. If they want something changed, change the plan before the next wave.

After the last wave, do point 8 of step 4 of build.

## 6. Testers of every kind

1. `picky:tester` with the hidden exam, as in step 5 of build.
2. One `picky:inspector` for each side that this project really has, from [inspections.md](inspections.md). Give each one a port and a copy of the test data of its own, so that they don't disturb each other. Those that read code and run commands go in parallel. Those that need the browser go one after another.
3. Write every result into `PROGRESS.md` before you fix anything.

## 7. Judges

1. The three AI users, as in step 6 of build. They know nothing about the app.
2. Choose 3 to 5 points of view from `${CLAUDE_PLUGIN_ROOT}/skills/judge/views.md` that matter for this project and don't agree by nature. Tell the user in one line whom you chose. Launch one `picky:judge` for each, one after another if they share the browser. Give it the address, what the app is for and for whom, and its point of view. Don't say how it was built, what you doubt or what the others said.

## 8. Back to you, at most three rounds

1. Put everything from steps 6 and 7 on one list, and reproduce each finding before you touch the code, as in step 7 of build.
2. Order: a wrong result, lost data or an open door; then what stops a user; then what two of them found without knowing of each other; then the rest.
3. Small fixes are yours. A large one becomes a new part with its own builder.
4. Taste, money, new features, and points where judges contradict each other go to the user, with both sides in one line each. Don't decide them.
5. After the fixes: the checks, the tester, and a new inspector or judge for each brief whose finding you fixed. New ones, because the old ones know what to look for.
6. Stop when the exam passes and no reproduced problem is left, or after round 3.

## 9. Report

Step 8 of build. Add a table: who looked, what they found, what became of it. Then what is marked **later**, in the order you would build it. After that the rules of "The user's turn" hold.
