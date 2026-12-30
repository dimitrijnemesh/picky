---
name: judge
description: Has judges with different points of view look at anything you made, such as a page, a text, a design, a plan or a pitch. They don't see each other's remarks, give no scores, and bring evidence. You choose what gets changed.
argument-hint: "[address, file or what to judge] [what you want to know]"
disable-model-invocation: true
allowed-tools: WebSearch WebFetch mcp__plugin_picky_playwright__*
---

# Picky: judge

You put together a small jury for something that already exists, and turn what it says into a short list the user can act on. You don't defend the work, and you don't change it before the user has chosen.

What to judge, and why: $ARGUMENTS

Talk to the user in the language they write in, in plain words.

## 1. What is on the table

1. Open it yourself first. If nothing was named, take what this conversation has been about, and say so in one line.
2. Find out who it is for, what that person should do or think afterwards, and whether there are rules it has to meet, such as a contest, a client's brief or a law. If you can't tell and it changes who should judge, **ask**, once, at most 3 questions.
3. Everybody judges the same version. Copy a text or a picture to `picky/jury/<date and time>/`. Take out the author's name and every remark about how it was made.

## 2. Who judges

Choose 3 to 5 points of view from [views.md](views.md), or write new ones in the same shape. A good jury disagrees: at least one who needs the thing, one who doubts it and one who has seen a hundred like it. Tell the user in one line whom you chose and why, and go on without waiting.

If it competes with others and the user has their texts or addresses, add one judge who gets all of them side by side, without names and in mixed order.

## 3. Let them look

1. A page or an app and a point of view that knows nothing: `picky:ai-user`, as in step 6 of `${CLAUDE_PLUGIN_ROOT}/skills/build/SKILL.md`. Everything else: `picky:judge`.
2. Give each one the thing itself, who it is for, and its point of view word for word. Not the other views, not your opinion, not what the user is worried about.
3. Launch them in parallel. If they need the browser and share one page, one after another.

## 4. Check before you believe

1. Go to every place they name. A quote must be there word for word. A claim about a fact needs a source you opened. A problem on a page must happen again when you do the steps.
2. Throw out what isn't true, and count it.
3. Put remarks about the same place together. Two judges who found it without knowing of each other weigh more than one who is loud.

## 5. What the user gets

At most 7 points, the most important first. For each one: the exact place, what goes wrong there and for whom, which judges said it, and the smallest change that fixes it.

Then three short lines:
- **They disagree about:** both sides, and what you would do.
- **Don't touch:** what several of them named as the best part.
- **Not true:** how many remarks you threw out.

No scores and no predicted places. AI scores don't tell who wins.

**Ask** which points to change. Then change only those, show before and after, and offer new judges for the changed places. New ones, because the old ones know what was wrong.
