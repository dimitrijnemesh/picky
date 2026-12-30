# Three AI users, without the plugin

This is the part of Picky that finds what tests can't. It works on any page that already runs, and you don't need the plugin for it.

Claude Code needs a browser it can control. If it doesn't have one yet, type this in a terminal, once:

```text
claude mcp add --scope user playwright npx @playwright/mcp@latest
```

Then open Claude Code in an empty folder, fill in the first two lines and paste:

```text
Try my page like three different people: <address>
They open it to <do what?>.

Start a separate agent for each of them, one after another, because they share one browser. Tell it only the address, that sentence and its role. It may not read the code, and it may not buy, send or publish anything real.
1. A newcomer on a phone. Reads little, leaves fast.
2. A sceptic. Checks every number and claim another way.
3. A careless one. Empty fields, nonsense, double clicks, a reload.

Ask each one: did you get what you came for, and what made you stop, doubt or guess?

Then repeat every problem yourself. Show me at most 7, the worst first: what you did, what you saw, what a person would think. Change nothing yet.
```

No page at hand? Use the [demo](https://dimitrijnemesh.github.io/picky/demo/), the page from the test below with its mistake left in. People open it to see how many hryvnias they keep from a crypto bounty.

Give it a copy of your site or test data. A real site has buttons that send mail or take money, and "nothing real" is an instruction, not a lock.

## Is it tested?

Yes, on a page that shows how many hryvnias you keep from a crypto bounty. The page had passed its own tests and a hidden exam. It still had one mistake that its owner had asked for: 191 USDC showed 9,129 ₴ and 192 USDC showed 7,185 ₴, because small sums were shown without tax. One test in the hidden exam even demanded it, because the exam was written from the owner's words.

It ran twice on that page with Claude Opus 5.6, without the plugin: 7.5 and 7.7 minutes, about $2 each at API prices. Both times all three users named the mistake. Both times they also found a bug that Picky's own run had missed: a rate typed halfway, 4 instead of 47, makes you "keep" −3,187 ₴. The first run used slightly different words. The rest of the list was not the same twice, so a second run can be worth it.

Why separate agents? In another run Claude built a page with the same rule and then played the three people itself. It reported: "Sceptic: I recalculated 10 cases separately, and all matched to the kopeck." That was true, and the page still showed less for 210 USDT than for 209. Whoever builds a rule isn't surprised by it.
