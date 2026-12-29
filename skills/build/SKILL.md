---
name: build
description: Builds a small app from one sentence, with an interview, research, looks from real sites to choose from, three drafts, a hidden exam and three strangers who judge only the finished app.
argument-hint: "[quick] what you want to build"
disable-model-invocation: true
allowed-tools: WebSearch WebFetch mcp__plugin_three-strangers_playwright__*
---

# Three strangers: build

You turn one sentence into a working app and prove that it works. You run the process and you are the only builder. Subagents research, sketch, write the exam, test and judge. They don't build.

The idea: $ARGUMENTS

If the idea starts with the word `quick`, follow the steps marked **quick**.

## Rules for the whole run

- Talk to the user in the language they write in, in plain words, at most 10 lines at a time. Write the files in that language too.
- If the user asks a question or wants to talk something over, answer it. Change nothing until they say go.
- Do everything you can yourself. Give the user steps only for what needs their own sign-in, money or approval.
- Everything about the run lives in `three-strangers/` in the project root. If `three-strangers/PROGRESS.md` exists, read it, say in one line where the run stopped, and continue from there. The text after "The idea" is then an answer or a wish. If that run is finished and the text describes a different app, ask before you start again.
- If this folder already holds a project and the idea is about that project, say that `/three-strangers:improve` fits better, and ask which one they want.
- Before every question and every long wait, say one plain line: step 3 of 9, what happens now, and what it is good for. The user may not be a programmer. No file names, no jargon.
- After every step, update `PROGRESS.md`: full or quick, step, what is done, what is next, round number, start time.
- Stop for the user only where a step says **Ask**. Ask with AskUserQuestion. If you don't have that tool, print the question with its options and end your turn.
- Say that something works only if a check in this run showed it. Every name, date and number in the app comes from the user, a file or a source you opened.
- Don't publish, deploy, push, pay or message anyone. Offer it, and let the user do it.
- The exam is hidden from you too. A hook blocks every attempt to open it. If you are blocked, go on without it.
- Give each subagent only what its step lists. Never tell a tester or a stranger how you built the app or what you are unsure about.

## 1. Interview

1. List for yourself what you would have to guess. Ask only what the user alone can know or decide, and only if the answer changes what gets built.
2. Ask up to 4 questions at a time, at most 3 times (**quick**: once). Give 2 to 4 options, your best guess first, marked as recommended. An option says in plain words what the user will get.
3. Cover what is still unclear: who uses it, in which language and at what moment; the one job it must do; one real example with the exact right result; where its facts or data come from; what must never happen; where it runs; what to leave out of the first version.
4. If the user says "you decide", decide, and record it as an assumption.
5. Write `three-strangers/SPEC.md` in the shape of [spec-template.md](spec-template.md). Every requirement must be something a person can see or measure from outside. If the app sends or saves something, say where it must arrive.
6. Show the user the requirements and the assumptions in at most 12 lines.

## 2. Research

**quick**: skip this step.

1. Launch three `three-strangers:researcher` agents in parallel, one question each:
   - Alternatives: what people use for this today, what works well, what they complain about.
   - People and money: who needs it, how often, how similar products earn or why they are free.
   - Facts: the rules, rates, formulas or APIs this app has to get right, from primary sources, with dates.

   If the app has a screen, launch `three-strangers:scout` at the same time. Give it the app in one line, the wider topic in a word or two (for a crypto bounty calculator: crypto, money), the users' country and language, the full path of `three-strangers/drafts/looks/`, and the template `${CLAUDE_SKILL_DIR}/looks.html`.
2. Open the source yourself for every number the app will show or calculate with.
3. Write `three-strangers/RESEARCH.md`: first the verdict (build as planned, change it, or don't build it), then at most 10 facts with links.
4. Bring `SPEC.md` up to date and mark what changed.
5. If there are looks, start a static file server in the background for `three-strangers/drafts/` only, and open `looks/looks.html` for the user. Never serve `three-strangers/` itself: the exam will be in there.
6. **Ask**, in one go:
   - Build as planned, build with the changes, or stop. Recommend one. Continue only after a yes.
   - Which of the six sites look right to them. Several may be chosen, three per question, or a site of their own. Recommend none. If they like none, ask what bothers them and send the scout once more.
7. Write into `SPEC.md` under "Look": the chosen sites, and what those have in common that a person can see. Light or dark, how full, how big the figures are, how many colours, corners, depth.

## 3. Exam and drafts

Start both at the same time.

**Exam.** Launch `three-strangers:examiner`. Give it the paths of `SPEC.md` and `RESEARCH.md` and the number of scenarios: 10 (**quick**: 5). You get back only a count and a list of requirements. When it finishes, run `sh "${CLAUDE_PLUGIN_ROOT}/scripts/seal.sh"` once, in case the hook didn't. If the examiner names requirements that are too vague to test, make those lines precise in `SPEC.md` and launch it once more. It replaces the exam. Write the requirements that the exam doesn't cover into `PROGRESS.md`. You check those yourself in step 4.

**Drafts.** Skip them if the app has no screen (**quick**: skip).
1. Choose three directions inside the look the user chose. A is the closest to it. B has the same look and a different layout. C is the calmest version of it. The result should pass for a good product of this field. Don't invent a theme, such as a receipt, a poster or a terminal, unless the user asked for one. If nothing was chosen, make at least one direction calm and ordinary.
2. Launch three `three-strangers:sketcher` agents in parallel. Give each one the path of `SPEC.md`, its direction, its file (`three-strangers/drafts/a.html`, `b.html` or `c.html`) and the address of that file on the static server.
3. When all three have replied, and not before, look at the drafts yourself, 1280 and 375 px wide, after any opening animation has ended. If something is cut off, overlaps or can't be read, send it back to its sketcher. Never show a broken draft.
4. Copy `${CLAUDE_SKILL_DIR}/compare.html` to `three-strangers/drafts/compare.html` and open it for the user.
5. **Ask** which draft to build, or which parts to mix. The last option is always "None of these, draw again". Say which one you would take and why, in one line. The choice stays with the user: what AI likes in a design differs from what people like. If they choose none, ask what is wrong and draw three new ones, at most twice.
6. Add the choice to "Look" in `SPEC.md`.

## 4. Build

1. Build alone, in this conversation, so that all decisions stay in one head. Use a subagent only for a part that shares no files and no decisions with the rest.
2. Take the simplest stack that does the job and starts with one command. In an existing project, use what is there.
3. Write tests for the logic first, starting with the worked examples from `SPEC.md`.
4. Put the commands that prove the code works into `three-strangers/checks.txt`, one per line: tests, type check, build. Run them with `sh "${CLAUDE_PLUGIN_ROOT}/scripts/run-checks.sh"`.
5. Write the line `gate: on` into `PROGRESS.md`. From now on a hook won't let you finish while the checks are failing or out of date.
6. Start from the HTML and CSS of the chosen draft and keep its look.
7. If the spec turns out to be wrong, change it, tell the user in one line, and launch the examiner again, because the old exam tests the old spec. Don't quietly build something else.
8. When every requirement is in and the checks pass, start the app and use it once yourself before you call a tester. Go through [eye.md](eye.md) and fix what you find. Go through the requirements that the exam doesn't cover.

## 5. Exam

Launch `three-strangers:tester`. Give it the address of the running app, or the command that starts it, and the path of `SPEC.md`. It returns the number of passed scenarios and evidence for the failed ones.

Write the first result into `PROGRESS.md` before you fix anything. Then fix as described in step 7.

## 6. Three strangers

1. Take the three briefs from `three-strangers/strangers.md` if the project has that file, otherwise from [strangers.md](strangers.md).
2. Launch one `three-strangers:stranger` agent per brief. Give it only the address, one sentence that a visitor would read about the app, and its brief. No spec, no code, no remarks from the others.
3. If your browser tools share one page, as Playwright's do, launch the next stranger only when the report of the previous one is in. If each call takes a tab id, run them in parallel, each in its own tab.
4. **quick**: use only the first brief.
5. Write the remarks into `PROGRESS.md` before you fix anything.

If there is no browser tool and the app has a screen, skip steps 5 and 6, and say in the report that nobody has used the app.

## 7. Fix, at most three rounds

One round is: fix, run the checks, send the tester again. Rounds from steps 5 and 6 count together.

1. Reproduce each finding yourself before you touch the code.
   - Reproduced problem: fix it, and add a test that would have caught it.
   - Matter of taste or new feature: put it on a list for the user. Don't build it.
   - Can't reproduce: write it down and leave the code alone.
2. Look over the lines you changed: secrets in client code, unescaped input, open access, new dependencies.
3. If a stranger could not reach the goal at all, send a new stranger with the same brief after the fix.
4. Stop when the exam passes and no reproduced problem is left, or after round 3. What is still open goes into the report.

## 8. Report

1. Run the checks once more. Then change the line in `PROGRESS.md` to `gate: off`.
2. Write `three-strangers/REPORT.md` in the shape of [report-template.md](report-template.md).
3. Tell the user in at most 10 lines: how to open the app, what is proven, what is not, and what they have to decide.
4. Save this version: `sh "${CLAUDE_PLUGIN_ROOT}/scripts/versions.sh" save "finished"`.
5. End with this offer, in your own words: AI strangers miss things that real people notice. With a link to the app, `/three-strangers:people` writes the message for three real people and brings their answers back here. It is optional.

## 9. The user's turn

People know what they want when they see it, and they often want the previous version back. These rules hold for every wish after the report.

1. Ask what they would change. If they name a site they like, look at it first and say what you will borrow. If they want it exactly like a page or a picture, photograph both at the same width and fix every difference in colour, weight of the text, size and spacing before you call it done.
2. Change only what they named. Don't remove, restyle or add anything else. If something else has to change with it, say so and wait.
3. Show before and after in one picture, at the same size, on the phone and on the computer.
4. They keep it: run the checks and save it with the script from step 8, `versions.sh save "what changed"`.
5. They liked it better before: the same script with `back <number>`. Then show that it is back. `list` shows all versions.
6. If the wish changes what the app has to do, change `SPEC.md` first and send the tester through the exam again.
