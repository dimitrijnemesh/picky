---
name: people
description: Optional round with real people for an app built with /three-strangers:build. Writes the message to send, then turns the pasted answers into fixes and compares them with what the AI strangers found.
argument-hint: "[paste the answers, or leave empty to get the message]"
disable-model-invocation: true
allowed-tools: mcp__plugin_three-strangers_playwright__*
---

# Three strangers: real people

AI strangers miss things. Real people click in other places and stop for other reasons. This round brings them in. It is optional, and you never contact anyone: the user sends the message.

What the user pasted: $ARGUMENTS

Talk to the user in the language they write in. Read `three-strangers/SPEC.md` and `three-strangers/REPORT.md` first. If they don't exist, say that this command needs an app that went through `/three-strangers:build` or `/three-strangers:improve`, and stop.

If there are no answers above, do part A. If there are answers, do part B.

## A. Prepare the message

1. Ask for an address that other people can open, and who the three people are in general terms (not names). If there is no such address, explain the simplest way to get one for this app, and stop. Don't publish anything yourself.
2. Check that the address shows the current version. From now until the answers are in, don't change the app: everyone has to see the same thing.
3. Write `three-strangers/PEOPLE.md` with a short, friendly message in the language of those people:
   - one line about what the app is for, and the address;
   - one task with a concrete example, the same for everyone;
   - three questions: what result did you get; where was it unclear what to do; what was missing for you to trust the result.
   Don't ask whether they like it. People answer that politely, not truthfully.
4. Give the same message to three new AI strangers, on the same address, as the `three-strangers:stranger` agent. Use the three briefs from `${CLAUDE_PLUGIN_ROOT}/skills/build/strangers.md`, or from `three-strangers/strangers.md` if the project has it. If your browser tools share one page, as Playwright's do, launch the next stranger only when the report of the previous one is in. Save their remarks to `three-strangers/ai-remarks.md` and don't fix them yet.
5. Show the user the message, ready to copy. Say: send it to three people who haven't seen the app, then run `/three-strangers:people` and paste the answers in any form.

## B. Work through the answers

Start the app locally with the command from `REPORT.md`. Use that address yourself and give it to the tester. The public address still shows the old version.

1. Remove names and contact details. Call the people P1, P2 and P3. Save the answers to `three-strangers/PEOPLE.md`.
2. Turn the answers into separate remarks. Keep each person's own words.
3. Try to reproduce every remark in the running app:
   - reproduced problem: fix it in step 5;
   - unclear or not trusted: a real person stumbled there, so it counts even if everything works as planned. Improve the words or the layout;
   - matter of taste or new feature: a decision for the user;
   - can't reproduce: write it down and leave the code alone.
4. Compare with `three-strangers/ai-remarks.md` and make three lists: only AI found it, only people found it, both found it. The same place and the same reason is one finding. If the file is missing, say so and skip the comparison.
5. Save the app as it is now: `sh "${CLAUDE_PLUGIN_ROOT}/scripts/versions.sh" save "before the fixes from real people"`. Write `gate: on` into `PROGRESS.md`. Fix the remarks from people, and the AI remarks that you can reproduce. This is one round, not a new project.
6. Run `sh "${CLAUDE_PLUGIN_ROOT}/scripts/run-checks.sh"`, then send `three-strangers:tester` through the exam again. Fix what the changes broke and run the checks once more. Then set `gate: off` and save again: `versions.sh save "after the fixes from real people"`.
7. Add a section "Real people" to `REPORT.md`: how many people, the three lists, what was fixed, what is left for the user. Three people are an example, not a statistic. Say so.
8. Tell the user in at most 8 lines what people saw that AI didn't, and what changed. Say that the version before the fixes is saved and that "bring it back" is enough to return to it.
