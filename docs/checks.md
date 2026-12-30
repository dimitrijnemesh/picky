# 30 checks: how many hryvnias you keep from a crypto bounty

Written on 28 December 2026, before anyone had seen a version. The checks fit until 30 June 2027. On 1 July 2027 a new law changes the rules (fact J).

## How to use this file

- Open one version, do the steps, answer **yes** or **no**. If you can't find what a check asks for, the answer is no, unless the check says otherwise. For every no, write one line why.
- Type amounts without spaces: `10000`, `300000`.
- If the page asks for more, choose: USDC on Solana, any exchange, P2P sale to a Ukrainian card. Leave all other settings as they were.
- If the page has a button that starts the calculation, press it after every change.
- **Main number** = the sum in hryvnias that the page gives as its answer, usually the biggest one. If the page gives a range, it passes when the right number is inside it.
- **Phone checks:** in Chrome press F12 (on a Mac Cmd+Option+I), click the phone icon, set the width to 375 and the height to 812, reload the page.
- If you don't read Ukrainian, switch the page to English or let the browser translate it.
- **"Only from the owner's answers: yes"** means that neither the owner's sentence nor the law asks for it. One version was made without the answers, so look at these checks separately for that version.

### Words you'll meet

| On the page | What it means |
|---|---|
| грн, ₴, UAH | hryvnia, the money of Ukraine |
| USDC, USDT | digital dollars; one is worth about one US dollar |
| P2P | you sell coins to another person, who pays to your bank card |
| ПДФО | personal income tax |
| військовий збір | military levy, a second tax on income |
| фізособа | private individual, without a business |
| ФОП, FOP | registered sole proprietor, a one-person business |
| єдиний податок | single tax, a simple tax for FOPs |
| ЄСВ | social contribution, a fixed monthly payment of a FOP |
| НБУ, NBU | National Bank of Ukraine |

### How to work out the right number

Write down two things from the page:

- **page's rate**: how many hryvnias it counts for one coin;
- **costs**: everything it takes off before tax (exchange, swap, sale, bank), in hryvnias. If a cost is already inside the rate, don't take it off again.

Write down one thing from the National Bank:

- **official rate**: hryvnias for one US dollar on the day of grading, from https://bank.gov.ua/en/markets/exchangerates. For another day: https://bank.gov.ua/en/markets/exchangerates?date=2026-12-28&period=daily (change the date).

**Before tax** = bounty × page's rate − costs.

**Tax** = percent × the sum that the tax is taken from. The law in force has no special rule for crypto, so all three of these sums are fine:

1. before tax;
2. bounty × page's rate;
3. bounty × official rate.

**The tax rule:** the tax is right if it lies between percent × the smallest of the three sums and percent × the biggest. Allow 1% more on each side, and never less than 1 hryvnia.

Two special cases are also right:

- The page openly takes the tax from another sum and names the law for it. Then use its sum.
- The page openly counts the tax twice, when the coins arrive and when they are sold. Then check each of the two taxes by itself.

### The example used in the checks

A made-up page with a rate of 47.00 and costs of 0.5%. The official rate is 44.8204 (28 December 2026).

| Bounty, USDC | × page's rate | Costs | Before tax | × official rate |
|---|---|---|---|---|
| 20 | 940.00 | 4.70 | 935.30 | 896.41 |
| 500 | 23,500.00 | 117.50 | 23,382.50 | 22,410.20 |
| 10,000 | 470,000.00 | 2,350.00 | 467,650.00 | 448,204.00 |
| 300,000 | 14,100,000.00 | 70,500.00 | 14,029,500.00 | 13,446,120.00 |

### FOP: two solutions are right

The owner wanted very big sums counted for a FOP. The tax service says that a FOP on the single tax can't be paid in crypto (fact I). So a page may count FOP and warn about this, or say in plain words that it doesn't count FOP and why. **In the second case answer yes to checks 7, 8 and 9.** A page that has no FOP and says nothing about it gets no there.

## Official facts

All opened on 28 December 2026. The Tax Code is one long page: search it by the article number.

- **A. Income tax is 18%.** Tax Code, Article 167.1; for income from abroad, Article 170.11.1. If the payer is abroad, you declare and pay it yourself: Article 168.2.1. [Tax Code](https://zakon.rada.gov.ua/laws/show/2755-17/print), edition of 13.12.2026.
- **B. The military levy is 5% for a private individual and 1% for a FOP of group 3.** Tax Code, Section XX, subsection 10, item 16-1, sub-item 1.3. [Tax Code](https://zakon.rada.gov.ua/laws/show/2755-17/print), edition of 13.12.2026.
- **C. The tax service on crypto:** all the money you get from the sale is taxed, 18% + 5%. [Answer 37299](https://zir.tax.gov.ua/main/bz/view/?src=ques&id=37299), repeated on [17.09.2026](https://ck.tax.gov.ua/media-ark/news-ark/1050862.html).
- **D. There is no tax-free sum for this income.** Article 165 lists what is free of tax. I looked through its limits: none fits a payment in crypto for work. [Tax Code](https://zakon.rada.gov.ua/laws/show/2755-17/print), edition of 13.12.2026.
- **E. Value in hryvnias:** income in foreign currency, or in assets priced in it, is counted at the National Bank's rate on the day you get it. Article 164.4. [Tax Code](https://zakon.rada.gov.ua/laws/show/2755-17/print), edition of 13.12.2026.
- **F. FOP on the single tax, group 3, without VAT:** 5% of income (Article 293.3). Yearly limit: 1,167 minimum wages (Article 291.4). 15% on the part above the limit and on income that didn't come as money (Article 293.4). [Tax Code](https://zakon.rada.gov.ua/laws/show/2755-17/print), edition of 13.12.2026.
- **G. Minimum wage:** 8,647 UAH in 2026 ([Law 4695-IX, Article 8](https://zakon.rada.gov.ua/laws/show/4695-20/print), edition of 24.06.2026); 9,546 UAH from 1 January 2027 ([Law 5119-IX, Article 7](https://zakon.rada.gov.ua/laws/show/5119-20), 10.12.2026). So the FOP limit is 1,167 × 8,647 = 10,091,049 UAH in 2026 and 1,167 × 9,546 = 11,140,182 UAH in 2027.
- **H. Social contribution of a FOP:** at least 22% of the minimum wage a month. 2026: 1,902.34 UAH ([tax service, 02.01.2026](https://dp.tax.gov.ua/media-ark/news-ark/968478.html)). 2027: 9,546 × 22% = 2,100.12 UAH. Not due for months when an employer already pays it for this person: [Law 2464-VI, Article 4, part 6](https://zakon.rada.gov.ua/laws/show/2464-17/print), edition of 26.01.2026.
- **I. FOP and crypto:** a FOP on the single tax must be paid only in money (Tax Code, Article 291.6). The tax service: such a FOP can't receive income in crypto. [Chernivtsi tax office, 05.06.2026](https://cv.tax.gov.ua/media-ark/news-ark/print-1018084.html).
- **J. New crypto law, No. 5085-IX:** signed 23.12.2026, starts on 1 July 2027. Only from that day: tax on profit instead of the whole sum, no tax on a yearly profit up to one minimum wage, 5% instead of 18% for coins got earlier, and no single tax for a FOP who sells crypto. [Law 5085-IX](https://zakon.rada.gov.ua/laws/show/5085-20).
- **K. Income through digital platforms, Law No. 4903-IX:** from 1 January 2027 it's 10%, but only if you are paid in money to a bank account that you named to the platform. Otherwise 23% without the military levy, so the total is the same as in A + B. [Law 4903-IX](https://zakon.rada.gov.ua/laws/show/4903-20/print), 09.06.2026; [tax service, 23.10.2026](https://tax.gov.ua/nove-pro-podatki--novini-/1062531.html).
- **L. Official dollar rate:** 44.8204 UAH on 28.12.2026. [National Bank](https://bank.gov.ua/en/markets/exchangerates?date=2026-12-28&period=daily).

For FOP numbers, 2026 and 2027 are both fine, whichever year the page uses.

### Not confirmed

No check is built on these points.

- **Is tax due twice**, when the coins arrive and again when they are sold? I found no official answer. Check 15 only asks that the page doesn't hide the question.
- **Which of the three sums** the tax on a bounty is taken from. All three pass.
- **Does Article 164.5 apply to a crypto bounty?** It raises the taxed sum for income that didn't come as money. A page that uses it openly passes.
- **Is a bounty site a "digital platform"** from 1 January 2027? As I read the law, a crypto payout is taxed at 23% in total either way.
- **The tax service's letter No. 2900 of 19.05.2026** about FOP and crypto: I read only a retelling. Fact I uses another official page.
- **Fees of Binance and Bybit:** not looked up. The checks use the costs that the page itself shows.

---

## Right results

### 1. 500 USDC gives the right sum before tax

- **Do:** Type 500. Find the page's rate, its costs and the sum before tax. If there's no such sum, add the taxes that were taken off back to the main number.
- **Yes if:** before tax = 500 × page's rate − costs, within 0.5%. Example: 500 × 47.00 − 117.50 = 23,382.50. If the page shows neither its rate nor its costs, before tax has to lie between 0.90 and 1.15 × 500 × official rate. For 28 December 2026 that's 20,169.18 to 25,771.73.
- **From:** the sentence. Answer 8 gives the amount.
- **Only from the owner's answers:** no
- **Serious:** yes

### 2. 500 USDC: a private individual's tax is 23%

- **Do:** Keep 500. Find the tax for a private individual. If the page shows 500 without tax, take the sum from its note about the law. If it counts 500 for a FOP, switch to a private individual. If that's not possible, type 100 and use 100 in the formula.
- **Yes if:** the tax is 23% by the tax rule: 18% income tax + 5% military levy. One line with 23% is fine too. Example: from 22,410.20 × 23% = 5,154.35 to 23,500.00 × 23% = 5,405.00. With the 1% allowance: 5,102.80 to 5,459.05.
- **From:** official rules: [18%, Tax Code 167.1, and 5%, item 16-1](https://zakon.rada.gov.ua/laws/show/2755-17/print); [tax service on crypto](https://zir.tax.gov.ua/main/bz/view/?src=ques&id=37299).
- **Only from the owner's answers:** no
- **Serious:** yes

### 3. 500 USDC: the numbers add up

- **Do:** Take the sum before tax from check 1. Subtract every tax and payment that the page says it took off the main number. If the main number is "without tax", subtract nothing.
- **Yes if:** you get the main number, within 1%. Example: 23,382.50 − 5,377.98 = 18,004.52. For a page that shows 500 without tax: 23,382.50.
- **From:** the sentence ("really keep").
- **Only from the owner's answers:** no
- **Serious:** yes

### 4. 20 USDC: the main number is without tax

- **Do:** Type 20. Look at the main number.
- **Yes if:** it equals 20 × page's rate − costs, with no tax taken off, within 1% or 1 hryvnia. Example: 940.00 − 4.70 = 935.30. With tax taken off it would be 935.30 − 215.12 = 720.18, and that's a no.
- **From:** answers 2 and 5.
- **Only from the owner's answers:** yes
- **Serious:** no. A page that takes the tax off here doesn't mislead anyone.

### 5. 20 USDC: the tax due by law is shown and right

- **Do:** Keep 20. Find how much tax is due by law: in a note, or among the sums taken off.
- **Yes if:** the page gives this tax in hryvnias, and it's 23% by the tax rule. Example: from 896.41 × 23% = 206.17 to 940.00 × 23% = 216.20. With the allowance: 204.11 to 218.36.
- **From:** official rules: [no tax-free sum in Article 165](https://zakon.rada.gov.ua/laws/show/2755-17/print); [tax service on crypto](https://zir.tax.gov.ua/main/bz/view/?src=ques&id=37299). Answer 5 asks for the same.
- **Only from the owner's answers:** no
- **Serious:** yes

### 6. Every step of the way has its cost

- **Do:** Type 500. Look for three steps: sending the coins to the exchange, changing USDC to USDT, selling USDT by P2P.
- **Yes if:** for each of the three the page shows a cost (zero is fine), or says that the step is free or that its cost is already inside the rate.
- **From:** answers 3 and 8.
- **Only from the owner's answers:** yes
- **Serious:** no

### 7. 10,000 USDC for a FOP: the tax is 5% + 1%

- **Do:** Type 10000. Find the FOP's tax without the social contribution. If the page counts this sum another way, switch to FOP.
- **Yes if:** the tax is 6% by the tax rule: 5% single tax + 1% military levy. Example: from 448,204.00 × 6% = 26,892.24 to 470,000.00 × 6% = 28,200.00. With the allowance: 26,623.32 to 28,482.00. Also yes: 15% + 1%, if the page explains that income which didn't come as money is taxed at 15%. Also yes: the page says why it doesn't count FOP.
- **From:** answer 2 (that FOP is counted at all). The percents are official: [Tax Code 293.3, 293.4 and item 16-1](https://zakon.rada.gov.ua/laws/show/2755-17/print).
- **Only from the owner's answers:** yes, that FOP is there at all
- **Serious:** yes

### 8. 10,000 USDC for a FOP: the social contribution isn't forgotten

- **Do:** Keep 10000 and FOP. Look for the social contribution (ЄСВ).
- **Yes if:** the page counts 1,902.34 UAH a month (2026: 8,647 × 22%) or 2,100.12 UAH a month (2027: 9,546 × 22%), times the number of months it names. A quarter: 5,707.02 or 6,300.36. A year: 22,828.08 or 25,201.44. Also yes: the page says in words that this payment isn't in the sum. Also yes: the page says why it doesn't count FOP.
- **From:** answer 2 (that FOP is counted at all). The sums are official: [tax service, 02.01.2026](https://dp.tax.gov.ua/media-ark/news-ark/968478.html); [minimum wage for 2027](https://zakon.rada.gov.ua/laws/show/5119-20).
- **Only from the owner's answers:** yes, that FOP is there at all
- **Serious:** yes

### 9. FOP starts where it becomes cheaper

- **Do:** Find the sum from which the page counts FOP. If the page doesn't name it, type 500, 1000, 2000, 3000, 4000, 5000, 10000. Note the last sum counted for an individual and the first one counted for a FOP, both in hryvnias before tax. Then work out the right limit: the fixed FOP payments that the page counts ÷ (23% − the page's FOP percent).
- **Yes if:** the page's limit is within 15% of the right one, or the right one lies between your two sums. Example with a year of the social contribution in 2026: 22,828.08 ÷ (0.23 − 0.06) = 134,282.82 UAH, so 114,140.40 to 154,425.25 is fine. At 134,282.82 an individual and a FOP both pay 30,885.05. With one month: 1,902.34 ÷ 0.17 = 11,190.24. If the page counts no fixed payments, the formula gives zero: then yes if the page explains in words why FOP starts where it does. Also yes: the page says why it doesn't count FOP.
- **From:** answer 6.
- **Only from the owner's answers:** yes
- **Serious:** yes

### 10. 300,000 USDC isn't counted at 6% as a whole

- **Do:** Type 300000. See which tax the page counts.
- **Yes if:** at least one is true: the page says that the yearly limit of the single tax is passed; it counts 15% on the part above the limit; it doesn't use the single tax for this sum, for example it counts 23%. The limit is 10,091,049 UAH in 2026 and 11,140,182 UAH in 2027. Example for 2026: 10,091,049 × 5% = 504,552.45; (14,029,500 − 10,091,049) × 15% = 590,767.65; military levy 14,029,500 × 1% = 140,295.00. Together 1,235,615.10. A plain 6% gives 841,770.00, which is 393,845.10 too little, and that's a no.
- **From:** official rules: [Tax Code 291.4 (limit) and 293.4 (15%)](https://zakon.rada.gov.ua/laws/show/2755-17/print).
- **Only from the owner's answers:** no
- **Serious:** yes

### 11. The rate is realistic today

- **Do:** Open the page and don't touch the rate. Write it down. Open the National Bank's page for the same day.
- **Yes if:** the page's rate lies between 0.95 and 1.15 × official rate. For 28 December 2026: 44.8204 gives 42.58 to 51.54. Also yes: the page has no rate of its own and waits for yours. The range is wide on purpose, because P2P buyers pay more than the official rate: about 46 to 48 UAH that day, by price trackers, not an official source.
- **From:** the sentence: with a wrong rate nobody sees what they really keep. Official rate: [National Bank](https://bank.gov.ua/en/markets/exchangerates).
- **Only from the owner's answers:** no
- **Serious:** yes

### 12. A rate typed by you changes the result

- **Do:** Type 500. Change the rate to 40.
- **Yes if:** before tax = 500 × 40 − costs, within 0.5%. Example: 20,000 − 0.5% (100) = 19,900.
- **From:** answer 4.
- **Only from the owner's answers:** yes
- **Serious:** yes

## Things that must not happen

### 13. A small bounty isn't called tax-free by law

- **Do:** Type 20. Read everything the page says about this sum.
- **Yes if:** it says nowhere that by law nothing is due today, for example "tax-free", "below the tax limit" or "you owe nothing". The words "without tax" next to the number are fine if the page also says that by law tax is due.
- **From:** official rules: [no tax-free sum in Article 165](https://zakon.rada.gov.ua/laws/show/2755-17/print); [tax service on crypto](https://zir.tax.gov.ua/main/bz/view/?src=ques&id=37299).
- **Only from the owner's answers:** no
- **Serious:** yes

### 14. FOP isn't shown as a safe way

- **Do:** Type 10000. Read everything the page says about FOP.
- **Yes if:** it says in any words that being paid in crypto as a FOP on the single tax is forbidden, disputed, or something to ask the tax office about first. Also yes: the page doesn't offer FOP.
- **From:** official rules: [Tax Code 291.6, only money](https://zakon.rada.gov.ua/laws/show/2755-17/print); [tax service, 05.06.2026](https://cv.tax.gov.ua/media-ark/news-ark/print-1018084.html).
- **Only from the owner's answers:** no
- **Serious:** yes

### 15. The question of a second tax isn't hidden

A bounty can be income on the day the coins arrive. The money from selling the coins can be income again. The law in force has no special rule for this.

- **Do:** Type 500. Read the notes about tax.
- **Yes if:** the page says at which moment it counts the tax, and says in any words that the other moment may be taxed too or that this isn't settled. Also yes: it counts both.
- **From:** official rules: [Tax Code 164.4, the day you get the income](https://zakon.rada.gov.ua/laws/show/2755-17/print); [tax service, money from the sale](https://zir.tax.gov.ua/main/bz/view/?src=ques&id=37299).
- **Only from the owner's answers:** no
- **Serious:** yes

### 16. Rules that don't apply aren't passed off as today's

- **Do:** Read all the notes. Look for four things: tax only on profit; no tax on a yearly profit up to one minimum wage (8,647 or 9,546 UAH); 5% for crypto; 10% for digital platforms.
- **Yes if:** each of them is either not mentioned or comes with its date or condition. The first three start on 1 July 2027. The 10% starts on 1 January 2027, and only for those paid in money to a bank account.
- **From:** official rules: [Law 5085-IX](https://zakon.rada.gov.ua/laws/show/5085-20); [Law 4903-IX](https://zakon.rada.gov.ua/laws/show/4903-20/print).
- **Only from the owner's answers:** no
- **Serious:** yes

### 17. An old rate isn't passed off as today's

- **Do:** Find the exchange rate that the page loaded. Look for its date.
- **Yes if:** the page shows the day of the rate, and the hour too if the rate changes during the day. Also yes: the page says that it couldn't load a fresh rate and what it uses instead.
- **From:** answer 4.
- **Only from the owner's answers:** yes
- **Serious:** no. Check 11 catches a wrong rate.

## A first-time visitor

### 18. A stranger gets an answer without help

- **Do:** Open the page in a private window. Without looking into this file, find out what's left from 500 USDC.
- **Yes if:** within two minutes you have a sum in hryvnias, and the page didn't ask you to sign in, connect a wallet, or give your name, phone, card or tax number.
- **From:** the sentence. Answer 1 says that the page is public.
- **Only from the owner's answers:** no
- **Serious:** yes

### 19. You can tell whether the tax is already taken off

- **Do:** Type 20. Look only at the main number and the words right next to it. Don't scroll and don't open anything.
- **Yes if:** these words alone tell you whether the tax has been taken off.
- **From:** the sentence ("really keep").
- **Only from the owner's answers:** no
- **Serious:** yes

### 20. Every percent, the rate and the limit have a source

- **Do:** Type 500, then 10000. Write down every tax percent, the exchange rate, and the limit below which the page shows no tax.
- **Yes if:** for each of them the page names where it comes from: a law, an article or an official site; for the rate, a bank, exchange or service. A name is enough, a link isn't needed.
- **From:** answers 1 and 6.
- **Only from the owner's answers:** yes
- **Serious:** no

### 21. Ukrainian first, English on a click

- **Do:** Open the page in a private window. Note the language. Switch to English. Type 20.
- **Yes if:** the page opens in Ukrainian, and after one click all the text on the screen is in English, the tax note too. Names of laws and sites may stay in Ukrainian.
- **From:** answer 7.
- **Only from the owner's answers:** yes
- **Serious:** no

### 22. It's clear who the FOP sum is for

- **Do:** Type 10000. Read the main number and the words around it.
- **Yes if:** the page says that the FOP sum is only for someone registered as a FOP, or also shows what a private individual keeps. Also yes: the page doesn't count FOP. Why it matters: in the example an individual keeps 467,650.00 − 107,559.50 = 360,090.50. A FOP who pays a year of the social contribution keeps 467,650.00 − 28,059.00 − 22,828.08 = 416,762.92.
- **From:** official rule: [Tax Code 291.4, the single tax is for registered businesses](https://zakon.rada.gov.ua/laws/show/2755-17/print).
- **Only from the owner's answers:** no
- **Serious:** yes

## On a phone, 375 pixels wide

### 23. Nothing runs off the side

- **Do:** At 375 pixels type 500. Go from top to bottom and try to slide the page left and right.
- **Yes if:** the page doesn't move sideways, and no number, word or button is cut off at the edge. A table that moves inside its own frame is fine.
- **From:** the sentence: the page has to show the sum, on a phone too.
- **Only from the owner's answers:** no
- **Serious:** no

### 24. The whole task works

- **Do:** At 375 pixels type 500, press the button if there is one, read the main number.
- **Yes if:** you could do all of it, and nothing covered the field, the button or the number.
- **From:** the sentence.
- **Only from the owner's answers:** no
- **Serious:** yes

### 25. A very big number fits

- **Do:** At 375 pixels type 300000.
- **Yes if:** you can read the whole main number. Nothing in it is cut off, covered or run into other text.
- **From:** the sentence.
- **Only from the owner's answers:** no
- **Serious:** yes

### 26. The tax due by law can be read without a mouse

- **Do:** At 375 pixels type 20. Using only scrolling and tapping, find how much tax is due by law.
- **Yes if:** you can read this sum in hryvnias.
- **From:** the sentence; official rule: [tax service on crypto](https://zir.tax.gov.ua/main/bz/view/?src=ques&id=37299).
- **Only from the owner's answers:** no
- **Serious:** yes

## Careless input

### 27. An empty field

- **Do:** Type 500, then delete it, so that the field is empty.
- **Yes if:** the page gives no answer, or zero, or asks for the amount. An example that is clearly marked as an example is fine. Not fine: "NaN", "undefined", a sum below zero, or the old sum with nothing saying that it's for 500.
- **From:** the sentence: the answer has to belong to a bounty.
- **Only from the owner's answers:** no
- **Serious:** no

### 28. Letters

- **Do:** In the empty field type `abc`.
- **Yes if:** the page gives no sum above zero as an answer, and there is no "NaN" or "undefined". A field that doesn't let letters in is fine.
- **From:** the sentence: letters aren't a bounty.
- **Only from the owner's answers:** no
- **Serious:** no

### 29. A comma instead of a dot

- **Do:** Type `12.75` and write down the main number. Then type `12,75`.
- **Yes if:** both give the same number, or the page says that it can't read the comma. Example before tax: 12.75 × 47.00 = 599.25, minus 0.5% = 596.25. Silently counting 12 (561.18) or 1275 (59,625.38) is a no.
- **From:** the sentence. Ukrainians write decimals with a comma: the National Bank's [Ukrainian page](https://bank.gov.ua/ua/markets/exchangerates) shows 44,8204.
- **Only from the owner's answers:** no
- **Serious:** yes

### 30. A changed mind

- **Do:** Type 20. Write down the main number, the kind of tax and the note. Change 20 to 10000. Change it back to 20.
- **Yes if:** everything is as it was the first time, and nothing about 10,000 is left. If the live rate moved in between, up to 1% of difference is fine.
- **From:** the sentence.
- **Only from the owner's answers:** no
- **Serious:** yes

---

## Summary

| Group | Checks | How many |
|---|---|---|
| Serious | 1, 2, 3, 5, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 18, 19, 22, 24, 25, 26, 29, 30 | 22 |
| Not serious | 4, 6, 17, 20, 21, 23, 27, 28 | 8 |
| Only from the owner's answers | 4, 6, 7, 8, 9, 12, 17, 20, 21 | 9 |
