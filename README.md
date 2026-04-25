# Freedom Financial — Fraud Detection EDA & Modeling

Exploratory data analysis and Random Forest fraud detection model built on a synthetic personal finance dataset.

> **Note:** This project was completed as an analytics case study exercise. The dataset is synthetic — it does not contain real customer data.

---

## What This Project Does

**`Load.R` — EDA & Report Generation**
- Loads and cleans a personal finance application dataset (loan amounts, credit bureau features, FICO scores, bank account verification, fraud indicators)
- Generates two automated EDA reports using `DataExplorer`:
  - `Fraud EDA.html` — full dataset profile (distributions, missingness, correlations)
  - `Fraud EDA by Target.html` — same profile stratified by `Confirmed_Fraud` (0/1)
- One-hot encodes features and prepares train/test split (75/25) for modeling

**`Model.R` — Classification Model**
- Trains a Random Forest classifier on `Confirmed_Fraud` as the binary target
- 5-fold cross-validation via `caret` `trainControl`
- Evaluates on held-out test set with confusion matrix

---

## Dataset Features

Financial application data including:

| Category | Examples |
|----------|---------|
| Credit bureau | Open trades, derogatory marks, balances (installment, revolving, real estate), months since last inquiry |
| Application | Requested amount, final loan amount, total inquiries |
| Bank verification | GIACT bank account status (confirmed/not confirmed) |
| Fraud signals | Fraud Score V1, linked applications in past 30/90 days |
| Credit health | FICO score, retirement balances, checking/savings balances |
| Target | `Confirmed Fraud (0/1)` |

---

## Rendered Reports

Pre-rendered HTML EDA reports are included in the repo:

- [`Fraud EDA.html`](Fraud%20EDA.html) — Full dataset profile
- [`Fraud EDA by Target.html`](Fraud%20EDA%20by%20Target.html) — Profiled by fraud outcome

---

## Setup

```r
install.packages(c("tidyverse", "DataExplorer", "randomForest",
                   "e1071", "caret", "janitor", "readxl"))
```

---

## Skills Demonstrated

- Automated EDA reporting with `DataExplorer` in R
- Feature type coercion and data cleaning in `tidyverse`
- Binary classification with Random Forest via `caret`
- Cross-validation setup and confusion matrix evaluation
- Fraud domain familiarity — credit bureau features, fraud scoring, bank verification signals
