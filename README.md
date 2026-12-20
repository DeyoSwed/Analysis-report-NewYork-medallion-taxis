# Analysis of New York's medallion (yellow) taxis

Statistical data analysis of the 10.9 million NYC yellow-taxi trips recorded in January 2016 (Noroff, 2023; revised December 2026). [Read the 2023 report (PDF)](https://www.kristoferdeyoung.com/portfolio/Kristofer_DeYoung_Analysis_of_NYC_taxi_service.pdf).

- **Demand:** Saturday is the busiest day (331,127 trips on an average Saturday, 10.5% more than Monday), and the evening is the busiest time of day.
- **Revenue:** an average weekday brought in $3.70M, 16.9% more than an average weekend day ($3.16M).
- **Prediction:** a linear regression on fare amount and trip duration, trained on IQR-cleaned data, predicts the total amount paid with R² = 0.937 on the held-out test set and R² = 0.982 on a separate sample of 40 trips. It beat polynomial regression and a random forest.

## Contents

| Path | What it is |
|---|---|
| `Ass_2.ipynb` | The 2023 analysis notebook: cleaning, the three business questions and the regression models. |
| `Dataset Attributes Description.pdf` | Description of the data set's attributes. |
| `*.png` | Figures exported from the notebook, as used in the report. |
| `sync-figures.sh` | Copies those figures into the report's private repo; see below. |

The data is the TLC's [January 2016 yellow taxi trip records](https://www.nyc.gov/site/tlc/about/tlc-trip-record-data.page). It is not included here because of its size.

## Correction (2026)

The 2023 notebook and PDF report weekday revenue as $12.0M and weekend revenue as $6.9M per week. The notebook's Question 3 grouped trips by **day of the month** (`.dt.day`: 1–4 January against 5–6 January) instead of **day of the week**. A later cell in the same notebook computes revenue per day of the week correctly. The revised report uses those figures and explains the correction. The notebook and the 2023 report are kept unchanged as the record of what was submitted.

The revised report also corrects two other descriptions:
- The random forest was trained on the pick-up and drop-off coordinates only, not on fare and duration.
- The cleaning kept trips between 45 seconds and 200 minutes long.

## The report

The report's LaTeX source is kept in a separate private repository, linked to Overleaf. After re-running the notebook, `./sync-figures.sh` copies the figures into a clone of that repository and pushes them; then in Overleaf choose Menu → GitHub → **Pull changes**.
