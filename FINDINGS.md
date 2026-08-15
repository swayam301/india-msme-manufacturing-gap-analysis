# Findings — India Industrial & Supply-Chain Gap Analysis

Dataset: 788 districts, combining total MSME counts with manufacturing MSME counts.

Before the concentration-based rankings, I filtered out districts with `manufacturing_total < 20` — with numbers that small, the share % swings wildly for no real reason. Bichom in Arunachal Pradesh, for example, has 2 manufacturing MSMEs out of 24 total, which comes out to 8.3% — technically a real number, but not one that means anything at that sample size, so it would've skewed the concentration rankings if left in.

---

### 1. Scale and concentration don't actually correlate (r = 0.134)

I expected districts with a bigger MSME base to also lean more manufacturing-heavy, but the correlation between `manufacturing_total` and `manufacturing_share` is basically zero — 0.134. The scatter plot backs this up too: even with the scale axis log-transformed, the points are just a scattered cloud, no trend line worth drawing.

So a district's absolute manufacturing footprint and how manufacturing-oriented it *is* turned out to be two separate things, not two views of the same thing like I assumed going in.

### 2. The big metro districts are diversified, not manufacturing-heavy

Surat, Pune, Jaipur, and Ahmedabad top the list by raw manufacturing MSME count, but a few of them have surprisingly average manufacturing shares — Pune sits at ~20%, Thane ~20%, Mumbai Suburban ~20.6%, Bengaluru Urban ~22.6%. These are just large, broad MSME economies where manufacturing is one piece among many, not the dominant activity.

### 3. Tiruppur is the one district that's genuinely good at both

Tiruppur (Tamil Nadu) is the only district that shows up in both the top 15 by scale *and* top 15 by share — ~100k manufacturing MSMEs at a 49.6% share. Given it's a known textile/garment cluster, this tracks. Surat (46.6%) and Rajkot (41.7%) in Gujarat are similar — big and genuinely manufacturing-specialized, not just diversified metros with a lot of everything.

### 4. Manipur has the highest manufacturing share of any state — 48.85%

I recomputed this from summed district totals rather than averaging each district's percentage, since averaging percentages would let small districts skew the state number just as much as huge ones. After Manipur it's Tripura (32.35%), Gujarat (31.44%), Nagaland (31.37%), and Assam (30.53%).

Interesting pattern: 7 of the top 15 districts nationally by share are in Manipur alone. And none of the top 3 states by concentration are anywhere near the top 3 by raw volume (that's Maharashtra, UP, Tamil Nadu instead) — so the scale/concentration split I found at the district level holds up at the state level too.

### 5. Biggest overperformers vs. their own state's benchmark

Comparing each district's share against its *own state's* average (not the national one) surfaces a different set of standouts:

- Shamator, Nagaland — 64.03% vs a 31.37% state benchmark (+32.66 pp)
- Pherzawl, Manipur — 78.91% vs 48.85% (+30.05 pp)
- Niuland, Nagaland — 60.60% vs 31.37% (+29.23 pp)

These all clear the `manufacturing_total >= 20` cutoff, so it's not a small-numbers artifact — but I'd still flag that their absolute manufacturing base is small next to somewhere like Surat, so I'm not overselling this as "these are the real industrial powerhouses," more that they punch well above their state's weight.

### 6. Biggest underperformer: Jiribam, Manipur

Jiribam sits at 26.91% manufacturing share, 21.94 points below Manipur's own 48.85% state average — the largest gap in the dataset. What makes this one actually interesting rather than just a low number: it's happening *inside* the most manufacturing-concentrated state in the country, so it's not "low baseline, nothing to see" — there's clearly upside within reach given what the rest of the state is doing.

### 7. The scale × gap segmentation is a filter, not a real pattern

I built a 4-quadrant grouping (scale high/low crossed with gap high/low) mainly for the dashboard filter. To check whether it was actually meaningful or just a nice way to slice the data, I compared average manufacturing share within each quadrant:

High-scale/high-gap averages 28.3% share, low-scale/high-gap averages 29.6% — almost identical, despite one group having ~8x the average scale of the other. Same story on the low-gap side (22.5% vs 20.7%). Since share doesn't shift meaningfully with scale inside the same gap category, this confirms (matches the r = 0.134 from finding #1) that there's no real interaction between scale and gap — I'm using this segmentation as a descriptive filter in the dashboard, not claiming it's some discovered clustering.

### Limitations

- No population, income, or infrastructure data, so I can't actually test *why* certain districts (especially in the Northeast) show high share relative to their scale — I can describe the pattern, not explain it.
- Single snapshot, no time dimension — can't say anything about growth or trends, only current-state comparisons.
- No lat/long at the district level, so I dropped the map view from the dashboard rather than force a shaky geocode match.

---

All numbers here come from `combined_df` (788 districts), and I cross-checked the state benchmark + relative gap logic independently in SQL (`sql/03_manufacturing_gap.sql`) — Pandas and Postgres agree, including on the Tiruppur numbers.
