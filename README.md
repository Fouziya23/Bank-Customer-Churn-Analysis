# Bank-Customer-Churn-Analysis

End-to-end analysis of 10,000 bank customers to identify churn patterns and predict customer attrition using SQL, Python and Power BI.

---

## Tools Used
- **SQL (MySQL)** — data loading, querying, churn pattern analysis
- **Python** — EDA using Pandas, Matplotlib, Seaborn + ML model
- **Power BI** — interactive churn dashboard
- **ML Model** — Random Forest Classifier (87% accuracy)

---

## Dataset
- 10,000 customer records
- Source: Kaggle — Bank Customer Churn Dataset
- Fields: Credit Score, Country, Gender, Age, Tenure, Balance, Products, Active Member, Estimated Salary, Churn

---

## Key Business Questions Answered

| Question | Finding |

| Overall churn rate | 20.37% |
| Highest churn country | Germany — 32.44% |
| Highest churn age group | 46-60 years — 51.12% |
| Churn by gender | Female — 25.07% vs Male — 16.46% |
| Most at-risk product users | 4 products — 100% churn |
| Inactive vs active churn | Inactive members churn 2x more |
| Churned customer avg balance | $91,108 — higher than non-churned |

---

## SQL Highlights
- Churn rate by country, gender, age group
- Active vs inactive member churn comparison
- High risk customer identification using WHERE + ORDER BY
- Customer risk ranking using RANK() window function

---

## Python EDA
- Churn distribution — pie chart
- Churn rate by country, gender, age group, products
- Balance distribution — churned vs not churned
- Active vs inactive member churn comparison

---

## ML Model — Churn Prediction
- Model: Random Forest Classifier
- Accuracy: **87%**
- Top feature: **Age** — strongest predictor of churn
- Train/Test split: 80/20

---

## Power BI Dashboard
- 3 KPI cards — Total Customers, Churn Rate, Average Balance
- Churn by Country, Age Group, Products, Gender
- Interactive Country slicer

![Dashboard](bank_churn_dashboard.png)

---

## Key Insights
1. **Germany has 2x higher churn** than France and Spain
2. **Customers aged 46-60 have 51% churn rate** — highest risk segment
3. **4-product customers churn 100%** — too many products overwhelms customers
4. **Churned customers have higher average balance ($91K)** — bank is losing high value customers
5. **Inactive members churn at 26.85%** vs 14.27% for active members

