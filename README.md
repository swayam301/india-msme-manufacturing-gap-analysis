# India Industrial & Supply-Chain Gap Analysis

A district-level look at India's MSME manufacturing base — where manufacturing is actually concentrated, which districts are over/underperforming relative to their own state, and whether "bigger MSME base" and "more manufacturing-focused" are the same thing (they're not).

**[Live dashboard on Tableau Public](https://public.tableau.com/app/profile/swayam.surve/viz/IndiaMSMEManufacturingGapAnalysis/District-LevelManufacturingGapIndiaMSMEAnalysis)**

## Why I built this

I wanted a project that went beyond a single clean dataset and a groupby-and-plot — something with a real join problem, a benchmark that had to be computed carefully instead of just averaged, and a dashboard at the end instead of a static notebook. MSME data at the district level fit that: two separate raw files that don't join cleanly out of the box, and a natural question (is manufacturing scale the same thing as manufacturing intensity?) that isn't obvious until you actually check.

## The data

Two raw datasets — total MSMEs and manufacturing MSMEs — at the district level, 788 rows each. They don't share a clean, consistent district code (some districts have been split/renamed over time), so I built a custom `district_key` from state ID + a normalized district name to join them reliably.

Final cleaned dataset: `datasets/processed/district_msmes_final.csv`

Sources (data.gov.in):
- [District-wise total MSME registered enterprises under Udyam](https://www.data.gov.in/resource/district-wise-total-msme-registered-enterprises-under-udyam-registration-till-last-date)
- [District-level manufacturing MSME registered enterprises under Udyam](https://www.data.gov.in/resource/district-level-manufacturing-msme-registered-enterprises-under-udyam-registration-till)

## How I approached it

1. **Cleaned and joined the data in Pandas**, then built out the metrics I needed: `manufacturing_share` per district, a state-level benchmark (summed totals, not an average of percentages — averaging percentages would let tiny districts skew things as much as huge ones), the relative gap between a district and its own state, and a simple scale × gap segmentation.
2. **Rebuilt the key logic independently in PostgreSQL** using CTEs, mainly to catch myself if I'd made a mistake in Pandas — checked it against a few known cases like Tiruppur and it matched.
3. **Ran a set of EDA questions in Python** — scale rankings, concentration rankings, the relative gap outliers, whether scale and concentration actually correlate, and state-level rollups. Full writeup with the actual numbers is in `FINDINGS.md`.
4. **Built the dashboard in Tableau Public** — three charts plus an interactive segment filter. I cross-checked the Tableau outputs against my Python numbers as I went (e.g. the trend line's R² in the scatter plot matches the r = 0.134 I got in the notebook).

## What I found

A few of the things that stood out:

- Scale and manufacturing concentration are basically uncorrelated (r = 0.134) — a district having a lot of MSMEs overall doesn't mean manufacturing is what it's known for.
- Big metros like Pune and Thane have moderate manufacturing shares (~20%) despite huge absolute numbers — they're diversified economies, not manufacturing hubs. Tiruppur is one of the few districts that's genuinely both large *and* concentrated.
- Manipur has the highest manufacturing share of any state (48.85%) — but also contains the single biggest underperforming district nationally (Jiribam, 22 points below the state's own average), which was the most interesting single finding to me since it means the gap isn't a low-baseline thing, it's happening inside the strongest state.

More detail (and the numbers behind these) in [`FINDINGS.md`](FINDINGS.md).

## Built with

- **Python (Pandas)** — cleaning, joins, feature engineering, EDA
- **PostgreSQL** — independent validation of the derived metrics
- **Tableau Public** — the dashboard

## Repo layout

```
india-msme-manufacturing-gap-analysis/
├── README.md
├── FINDINGS.md
├── datasets/
│   ├── raw/
│   └── processed/
├── sql/
├── notebooks/
├── visualizations/
├── tableau/
├── requirements.txt
└── .gitignore
```

## Running it yourself

1. `pip install -r requirements.txt`
2. Run the notebooks in `notebooks/` in order — this regenerates `datasets/processed/district_msmes_final.csv`
3. (Optional) The scripts in `sql/` reproduce the validation queries if you've got a local Postgres instance
4. Open `tableau/msme_gap_analysis.twbx` directly, or just view the [published dashboard](https://public.tableau.com/app/profile/swayam.surve/viz/IndiaMSMEManufacturingGapAnalysis/District-LevelManufacturingGapIndiaMSMEAnalysis)
