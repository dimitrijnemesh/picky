// All arithmetic of the page. Money is kept in whole kopiykas, so that the lines add up exactly.
export const PIT = 18, LEVY = 5, SIGNATURE_SOL = 0.000005, MAX_AMOUNT = 1_000_000;
const MIN_WAGE = { 2026: 8647, 2027: 9546 };
const kop = (x) => Math.round(x * 100 + Math.sign(x) * 1e-7);

// date is YYYY-MM-DD in Ukraine. A year without a checked minimum wage has no small limit.
export const smallLimit = (date) => MIN_WAGE[date.slice(0, 4)] ?? null;

export function parseNumber(text, { thousands = false } = {}) {
  let s = text.replace(/[\s\u00a0\u202f]/g, "").replace(/^(-?)\$/, "$1");
  if (thousands && /^-?[1-9]\d{0,2}(\.\d{3})+,\d*$/.test(s)) s = s.replace(/\./g, "");
  if (thousands && /^-?[1-9]\d{0,2}(\.\d{3}){2,}$/.test(s)) s = s.replace(/\./g, "");
  if (thousands && /^-?[1-9]\d{0,2}(,\d{3})+(\.\d*)?$/.test(s)) s = s.replace(/,/g, "");
  return /^-?(\d+([.,]\d*)?|[.,]\d+)$/.test(s) ? Number(s.replace(",", ".")) : NaN;
}

export function amountError(text) {
  if (!text.trim()) return "empty";
  // "1.000" is a thousand for some people and one for others: ask.
  if (/^\$?[1-9]\d{0,2}\.\d{3}$/.test(text.replace(/\s/g, ""))) return "unclear";
  const a = parseNumber(text, { thousands: true });
  return Number.isNaN(a) ? "number" : a <= 0 ? "positive" : a > MAX_AMOUNT ? "max" : null;
}

export function median(list) {
  const s = [...list].sort((a, b) => a - b), m = s.length >> 1;
  return s.length % 2 ? s[m] : (s[m - 1] + s[m]) / 2;
}

// ads: [price, min, max] in UAH. An advert fits if the value of the sale is within its limits.
export function pickAdverts(ads, usdt) {
  const best = [...ads].sort((a, b) => b[0] - a[0]);
  const fitting = best.filter(([price, min, max]) => usdt * price >= min && usdt * price <= max);
  const used = (fitting.length ? fitting : best).slice(0, 5);
  return used.length ? { rate: median(used.map((a) => a[0])), used, fits: fitting.length > 0 } : null;
}

export function calculate({ amount, coin, p2p, nbu, swap, sol, date }) {
  const gross = kop(amount * p2p);
  const network = kop(SIGNATURE_SOL * sol * p2p);
  const swapGain = coin === "USDC" ? kop(amount * (swap - 1) * p2p) : 0;
  const card = gross - network + swapGain;
  const base = kop(amount * nbu);
  const tax = kop((amount * nbu * (PIT + LEVY)) / 100);
  const limit = smallLimit(date);
  const small = limit !== null && amount * nbu <= limit;
  const uah = (k) => k / 100;
  return {
    small, limit, usdt: coin === "USDC" ? amount * swap : amount,
    gross: uah(gross), network: uah(network), swapGain: uah(swapGain), card: uah(card),
    base: uah(base), tax: uah(tax), afterTax: uah(card - tax), keep: uah(small ? card : card - tax),
  };
}
