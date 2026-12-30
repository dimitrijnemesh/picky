---
name: improve
description: Works on an app that already exists. Changes only what you ask for, or lets three AI users try the app first and shows you what to fix. A hidden exam also guards what works today.
argument-hint: "[quick] [what to add, change or fix, or leave empty]"
disable-model-invocation: true
allowed-tools: WebSearch WebFetch mcp__plugin_picky_playwright__*
---

# Picky: improve

This project already exists, and people may depend on it. Make it better without breaking or restyling what is there.

The wish: $ARGUMENTS

First read `${CLAUDE_PLUGIN_ROOT}/skills/build/SKILL.md`. Its "Rules for the whole run" and its steps 4 to 9 hold here too, unless this file says otherwise. Where that file says `CLAUDE_PLUGIN_ROOT`, use `${CLAUDE_PLUGIN_ROOT}`. If the wish starts with `quick`, use 5 scenarios and one AI user.

## 1. Get to know the project

1. Read what it says about itself: README, CLAUDE.md, package files, folders, the last commits. Find out what it is for, how it starts, how it is tested, and how its code and its look are made: colours, fonts, spacing, shared components.
2. Start it on this computer, not on the live address. If it sends, charges or saves anything for real, use its test mode or a stand-in. If it needs a secret or an account, ask the user to start it and give you the address. Never look for secrets.
3. Run the checks it already has. Note which ones fail today.
4. Photograph the main screens at 375 and 1280 px into `picky/before/`.
5. Save the starting point: `sh "${CLAUDE_PLUGIN_ROOT}/scripts/versions.sh" save "before"`. If git shows uncommitted work, tell the user. Never commit, stash or switch branches yourself.
6. Write `picky/PROJECT.md`, at most 40 lines: the purpose, the commands, the rules of its code and its look, the checks that fail today, and a list **Must stay**: what works today and has to work after you.

## 2. Decide what to do

**There is a wish.** Say in three lines what you understood about the project. Then **ask** what only the user can know, at most 4 questions, once. Show the screen it is about. If they name a site they like, look at it first.

**There is no wish.** The user has seen this app too often to notice its problems, so let others look first.
1. Launch the three AI users on the app as it is, as in step 6 of build.
2. Go through `${CLAUDE_PLUGIN_ROOT}/skills/build/eye.md` yourself.
3. Reproduce every finding. Show at most 7, the worst first. For each one: a picture, what a visitor loses because of it, and whether it is a small, medium or large job.
4. **Ask** which ones to fix. Say what you would start with and why. Change nothing before the answer.

## 3. Write down the change

1. Put only the change into `SPEC.md`: R1, R2 and so on, visible from outside, with one example and its right result. Copy "Must stay" as S1, S2 and so on.
2. Research only what the change depends on, such as a rule, a price or an API. One `picky:researcher` is enough.
3. Launch `picky:examiner` with the path of `SPEC.md` and the number of scenarios: 10. Half of them guard the S list. Then run `seal.sh` as in step 3 of build.
4. Drafts only if the change adds a screen or the user wants a new look:
   - New screen: three drafts in the project's own colours, fonts and components. Only the layout differs.
   - New look: send the scout and let the user point at sites, as in steps 2 and 3 of build.

## 4. Change it

- Make the smallest change that does the job. Follow the project's own patterns, names and components, even if you would do it differently.
- No new dependency, no renaming, no clean-up, no rewrite along the way. If you find something else that is broken, put it on the list for the user.
- Put tests where the project keeps its tests, and its own check commands into `picky/checks.txt`. Leave out checks that failed before you came, and name them in the report.
- Then go on with build: the gate, your own walk-through, the exam, the AI users, the fixes. Give the AI users a goal that leads through the changed part.

## 5. Report

Add to the report from build: before and after in one picture for every changed screen; each changed file with its reason in one line; what was broken before you came; what you noticed and left alone. The user commits. After that the rules of "The user's turn" hold.
