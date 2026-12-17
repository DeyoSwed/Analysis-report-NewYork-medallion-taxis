# Analysis of New York's medallion (yellow) taxis

Statistical data analysis of the 10.9 million NYC yellow-taxi trips recorded in January 2016 (Noroff, 2023; revised December 2026).

- **Demand:** Saturday is the busiest day (331,127 trips on an average Saturday, 10.5% more than Monday), and the evening is the busiest time of day.
- **Revenue:** an average weekday brought in $3.70M, 16.9% more than an average weekend day ($3.16M).
- **Prediction:** a linear regression on fare amount and trip duration, trained on IQR-cleaned data, predicts the total amount paid with R² = 0.937 on the held-out test set and R² = 0.982 on a separate sample of 40 trips. It beat polynomial regression and a random forest.

## Contents

| Path | What it is |
|---|---|
| `paper/` | LaTeX source of the report (revised 2026). Synced with Overleaf, see below. |
| `Ass_2.ipynb` | The 2023 analysis notebook: cleaning, the three business questions and the regression models. |
| `Kristofer_DeYoung_Analysis_of_NYC_taxi_service.pdf` | The report as submitted in 2023. |
| `Dataset Attributes Description.pdf` | Description of the data set's attributes. |
| `*.png` | Figures exported from the notebook. |

The data is the TLC's [January 2016 yellow taxi trip records](https://www.nyc.gov/site/tlc/about/tlc-trip-record-data.page). It is not included here because of its size.

## Correction (2026)

The 2023 notebook and PDF report weekday revenue as $12.0M and weekend revenue as $6.9M per week. The notebook's Question 3 grouped trips by **day of the month** (`.dt.day`: 1–4 January against 5–6 January) instead of **day of the week**. A later cell in the same notebook computes revenue per day of the week correctly. The revised paper in `paper/` uses those figures and explains the correction. The notebook and the 2023 PDF are kept unchanged as the record of what was submitted.

The revised paper also corrects two other descriptions:
- The random forest was trained on the pick-up and drop-off coordinates only, not on fare and duration.
- The cleaning kept trips between 45 seconds and 200 minutes long.

## Keeping the paper in sync with Overleaf

`paper/` is a [git subtree](https://www.atlassian.com/git/tutorials/git-subtree) of [DeyoSwed/Analysis-of-New-York-s-medallion-yellow-taxis](https://github.com/DeyoSwed/Analysis-of-New-York-s-medallion-yellow-taxis), the repo the Overleaf project is linked to.

```bash
./sync-paper.sh pull   # after Overleaf > Menu > GitHub > Push changes
./sync-paper.sh push   # then Overleaf > Menu > GitHub > Pull changes
```

Never force-push the paper repo; rewriting its history breaks the Overleaf sync.
