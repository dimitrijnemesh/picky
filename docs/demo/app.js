import { calculate, pickAdverts, parseNumber, amountError } from "./calc.js";
import { TEXTS, CHECKED, NEW_LAW } from "./texts.js";

const $ = (id) => document.getElementById(id);
const all = (s) => document.querySelectorAll(s);
const REFRESH = 25_000, TOO_OLD = 90_000;
const saved = (() => { try { return localStorage.getItem("lang"); } catch { return null; } })();
const state = { lang: TEXTS[saved] ? saved : (navigator.language || "").toLowerCase().startsWith("uk") ? "uk" : "en", coin: "USDC", own: false, rates: null, received: 0, loading: true };

const isLive = () => Date.now() - state.received < TOO_OLD;
const live = (rate) => (rate && isLive() ? rate : null);
// Rates are asked for all the time: untouched text stays, so that focus and screen readers are left alone.
const setHtml = (e, html) => { if (e.shownHtml !== html) { e.innerHTML = html; e.shownHtml = html; } };
const setText = (e, text) => { if (e.textContent !== text) e.textContent = text; };

function draw() {
  const t = TEXTS[state.lang];
  const num = (x, min = 2, max = min) => x.toLocaleString(t.locale, { minimumFractionDigits: min, maximumFractionDigits: max, useGrouping: true }).replace("-", "−");
  const uah = (x, d = 2) => `${num(x, d)}\u00a0₴`;
  const signed = (x) => (x > 0 ? "+" : "") + uah(x);
  const day = (d) => new Date(`${d}T12:00:00Z`).toLocaleDateString(state.lang === "uk" ? "uk-UA" : "en-GB", state.lang === "uk" ? { timeZone: "UTC", day: "2-digit", month: "2-digit", year: "numeric" } : { timeZone: "UTC", day: "numeric", month: "long", year: "numeric" });
  const time = (at) => new Date(at).toLocaleString(state.lang === "uk" ? "uk-UA" : "en-GB", { timeZone: "Europe/Kyiv", day: "numeric", month: "long", hour: "2-digit", minute: "2-digit" });

  document.documentElement.lang = state.lang;
  document.title = t.title;
  all("[data-t]").forEach((e) => { if (e.dataset.shown !== state.lang) { e.innerHTML = t[e.dataset.t]; e.dataset.shown = state.lang; } });
  all("[data-lang]").forEach((b) => b.setAttribute("aria-pressed", b.dataset.lang === state.lang));
  all("[data-coin]").forEach((b) => b.setAttribute("aria-pressed", b.dataset.coin === state.coin));

  const text = $("amount").value;
  $("amount").style.width = `${Math.max(2, text.length + 0.3)}ch`;
  const wrong = amountError(text), amount = parseNumber(text, { thousands: true });
  const usdc = state.coin === "USDC";
  const nbu = live(state.rates?.nbu), binance = live(state.rates?.binance), p2p = live(state.rates?.p2p);

  const usdt = usdc ? amount * (binance?.swap ?? 1) : amount;
  const picked = p2p?.source === "binance" ? pickAdverts(p2p.adverts, wrong ? 500 : usdt) : null;
  const liveRate = picked?.rate ?? p2p?.rate ?? null;
  const typed = parseNumber($("ownRate").value), badOwn = state.own && !(typed >= 1 && typed <= 200);
  const rate = state.own ? (badOwn ? null : typed) : liveRate;

  const problem = wrong ?? (state.loading && !isLive() ? "loading" : !nbu || !binance ? "noRates" : badOwn ? "badOwn" : rate === null ? "noP2p" : null);
  $("err").hidden = !problem;
  setText($("errText"), problem ? t[problem] : "");
  $("err").classList.toggle("wait", problem === "loading");
  $("retry").hidden = !["noRates", "noP2p"].includes(problem);
  $("retry").disabled = state.loading;
  $("ok").hidden = !!problem;
  $("panel").hidden = !!problem && !["badOwn", "noP2p"].includes(problem);
  $("panel").classList.toggle("only-rates", !!problem);

  $("own").hidden = !state.own;
  $("ownErr").hidden = !badOwn || !$("ownRate").value;
  setText($("edit"), state.own ? t.back : t.edit);
  setText($("rP2p"), rate === null ? "—" : num(rate, 2, 4));
  setText($("p2pSrc"), state.own ? t.p2pOwn : picked ? t.p2pBinance(picked.used.length, time(p2p.at)) : p2p ? t.p2pWhitebit(time(p2p.at)) : t.p2pNone);
  $("noFit").hidden = state.own || !picked || picked.fits || !!wrong;
  $("adsBox").hidden = state.own || !picked;
  setText($("adsTitle"), t.ads);
  setHtml($("ads"), picked ? picked.used.map(([price, min, max]) => `<li><b>${num(price)}</b><span>${t.ad(num(min, 0), uah(max, 0))}</span></li>`).join("") : "");
  $("swapRate").hidden = !usdc;
  if (nbu) {
    setText($("rNbu"), num(nbu.rate, 4));
    setText($("nbuSrc"), t.nbuSrc(day(nbu.date)));
    $("nbuSrc").href = `https://bank.gov.ua/NBUStatService/v1/statdirectory/exchange?valcode=USD&json&date=${nbu.date.replaceAll("-", "")}`;
  }
  if (binance) {
    setText($("rSwap"), num(binance.swap, 5));
    setText($("swapSrc"), t.swapSrc(time(binance.at)));
  }
  if (state.rates?.date >= NEW_LAW) setHtml(document.querySelector("footer p"), t.advice + t.newLaw);
  if (problem) { setText($("big"), ""); setHtml($("rows"), ""); return; }

  const r = calculate({ amount, coin: state.coin, p2p: rate, nbu: nbu.rate, swap: binance.swap, sol: binance.sol, date: state.rates.date });
  const big = uah(Math.round(r.keep) || 0, 0);
  setText($("big"), big);
  $("big").style.setProperty("--n", Math.max(6, big.length));
  setText($("sub"), r.small ? t.subNo : usdc ? t.sub : t.subUsdt);
  $("law").hidden = !r.small;
  if (r.small) setHtml($("law"), `<b>${t.lawH(uah(r.tax), uah(r.afterTax))}</b>${t.lawP(uah(r.limit, 0))}`);
  const row = (name, note, value, kind = "") => `<div class="row ${kind}"><div><strong>${name}</strong>${note ? `<small>${note}</small>` : ""}</div><div class="amt">${value}</div></div>`;
  setHtml($("rows"), [
    row(t.gross, `${num(amount, 0, 6)} × ${num(rate, 2, 4)}`, uah(r.gross)),
    row(t.network, t.networkS, signed(-r.network || 0)),
    usdc ? row(t.swap, t.swapS(num(r.usdt, 0, 3)), signed(r.swapGain)) : "",
    row(t.fee, t.feeS, uah(0)),
    ...(r.small
      ? [row(t.card, "", uah(r.card), "card"), row(t.taxDue, t.taxS(uah(r.base), day(CHECKED)), uah(r.tax)), row(t.ifPaid, "", uah(r.afterTax))]
      : [row(t.card, "", uah(r.card), "card"), row(t.tax, t.taxS(uah(r.base), day(CHECKED)), signed(-r.tax)), row(t.keep, "", uah(r.keep), "end")]),
  ].join(""));
}

async function load() {
  state.loading = true;
  if (!isLive() || !$("err").hidden) draw();
  try {
    const r = await fetch("api/rates", { cache: "no-store" });
    if (!r.ok) throw new Error(r.status);
    state.rates = await r.json();
  } catch {
    state.rates = { date: state.rates?.date, p2p: null, nbu: null, binance: null };
  }
  state.received = Date.now();
  state.loading = false;
  draw();
}

all("[data-lang]").forEach((b) => b.addEventListener("click", () => {
  state.lang = b.dataset.lang;
  try { localStorage.setItem("lang", state.lang); } catch { /* private mode */ }
  draw();
}));
all("[data-coin]").forEach((b) => b.addEventListener("click", () => { state.coin = b.dataset.coin; keep(); draw(); }));
// The sum survives a reload. It stays in this browser tab.
const keep = () => { try { sessionStorage.setItem("sum", JSON.stringify([$("amount").value, state.coin])); } catch { /* private mode */ } };
try {
  const [sum, coin] = JSON.parse(sessionStorage.getItem("sum")) ?? [];
  if (typeof sum === "string") $("amount").value = sum.slice(0, 16);
  if (coin === "USDT") state.coin = coin;
} catch { /* nothing saved */ }
$("amount").addEventListener("input", () => { keep(); draw(); });
// The first tap selects the whole sum, so that typing replaces it. A second tap places the cursor.
let entered = false;
$("amount").addEventListener("focus", () => { entered = true; $("amount").select(); });
$("amount").addEventListener("click", () => { if (entered && $("amount").selectionStart === $("amount").selectionEnd) $("amount").select(); entered = false; });
$("ownRate").addEventListener("input", draw);
$("retry").addEventListener("click", load);
$("edit").addEventListener("click", () => {
  state.own = !state.own;
  if (state.own) {
    const now = $("rP2p").textContent;
    $("ownRate").value = now === "—" ? "" : now;
  }
  draw();
  if (state.own) $("ownRate").focus();
});
setInterval(() => { if (!document.hidden && !state.loading) load(); }, REFRESH);
document.addEventListener("visibilitychange", () => { if (!document.hidden && Date.now() - state.received > REFRESH) load(); });
load();
