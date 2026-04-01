# 🧑‍💼 HR People Analytics — Workforce Attrition Intelligence Platform

> **End-to-end people analytics project** combining SQL-based exploratory analysis, Python-driven predictive modeling, and an executive Power BI dashboard to diagnose and predict employee attrition across a 1,470-person workforce.

---

## 📌 Project Summary

Employee attrition costs organizations an estimated **50–200% of an employee's annual salary** per departure. This project builds a full analytics pipeline to:

1. **Diagnose** — Identify which departments, roles, and demographics are most at-risk
2. **Quantify** — Estimate organizational turnover cost by department
3. **Predict** — Classify employees at risk of leaving using ML models
4. **Visualize** — Deliver a 3-page executive Power BI dashboard for decision-makers

**Key Result:** XGBoost model achieved **85% AUC-ROC** on the attrition prediction task, with overtime, monthly income, and job satisfaction identified as the top 3 attrition drivers.

---

## 📊 Dataset

**Source:** [IBM HR Analytics Employee Attrition Dataset](https://www.kaggle.com/datasets/pavansubhasht/ibm-hr-analytics-attrition-dataset)

| Attribute | Detail |
|-----------|--------|
| Records | 1,470 employees |
| Features | 35 columns |
| Target | Attrition (Yes/No) |
| Class Imbalance | ~16% attrition rate |
| License | Public (Kaggle) |

**Key Features Used:**
`Age`, `Department`, `JobRole`, `MonthlyIncome`, `OverTime`, `JobSatisfaction`, `WorkLifeBalance`, `YearsAtCompany`, `YearsSinceLastPromotion`, `EnvironmentSatisfaction`, `Gender`, `MaritalStatus`, `BusinessTravel`

---

## 🛠️ Tech Stack

| Layer | Tools |
|-------|-------|
| **Data Processing** | Python, Pandas, NumPy |
| **Visualization** | Matplotlib, Seaborn |
| **SQL Analysis** | SQLite / DBeaver |
| **ML Modeling** | Scikit-learn, XGBoost |
| **BI Dashboard** | Power BI Desktop + Power BI Service |
| **Environment** | Jupyter Notebook, VS Code |

---

## 🔍 Analysis Highlights

### EDA Findings

| Insight | Finding |
|---------|---------|
| Overall attrition rate | 16.12% |
| Highest attrition department | Sales (20.63%) |
| Highest risk tenure | 0–2 years (29.82% attrition rate) |
| Overtime employees attrition | 30.53% vs 10.44% non-overtime |
| Low satisfaction attrition | 22.84% vs 11.33% high satisfaction |
| Lowest income quartile attrition | 29.35% |

### SQL Analysis Coverage (12 Queries)
- Overall KPI summary
- Attrition by Department & Job Role
- Tenure cohort analysis
- Age group segmentation
- Income band vs attrition
- Overtime impact
- Job satisfaction breakdown
- High-risk employee scoring
- Gender & diversity breakdown
- Promotion recency analysis
- Estimated turnover cost by department

---

## 🤖 Predictive Modeling Results

| Model | Accuracy | AUC-ROC |
|-------|----------|---------|
| Logistic Regression | 75% | 0.807 |
| Random Forest | 83% | 0.779 |
| **XGBoost** | **85%** | **0.800** |

**Top Attrition Drivers (by Feature Importance):**
1. Monthly Income
2. Overtime (Yes/No)
3. Job Satisfaction
4. Work-Life Balance
5. Years at Company

> 

---

## 📈 Power BI Dashboard Pages

### Page 1 — Executive Overview
KPI cards: Headcount, Attrition Rate, Avg Income, Estimated Turnover Cost  
Visuals: Donut chart (attrition split), bar chart (by department), stacked column (by tenure)

### Page 2 — Attrition Deep Dive
Visuals: Job role ranking, Dept × Age heatmap, Satisfaction impact, Overtime comparison, Tenure trend line

### Page 3 — Compensation & Risk Analysis
Visuals: Scatter (income vs satisfaction), income band attrition, turnover cost by dept, compensation risk heatmap

---


## 💡 Business Recommendations

Based on the analysis:

1. **Prioritize Sales department** — Highest attrition rate; review compensation benchmarks and workload distribution
2. **New hire retention program** — Employees in 0–2 year tenure band show 26% attrition; structured onboarding and 90-day check-ins are critical
3. **Overtime policy review** — Overtime employees are 3× more likely to leave; monitor and cap mandatory overtime
4. **Compensation audit** — Low-income band employees leave at 2.5× the rate of high-earners; benchmark against market rates
5. **Proactive intervention** — Deploy the risk-scoring model (Query 9) to flag employees with 3+ risk factors for HR check-ins

---

## 👩‍💻 Author

**Gahana Nagaraja**  
Data Science & Analytics | Power BI | Python | SQL | ML  
[LinkedIn](https://www.linkedin.com/in/gahana-nagaraja-18917021b/) | [GitHub](https://github.com/GahanaNagaraja)

---

## 📄 License
This project uses the publicly available IBM HR Analytics dataset from Kaggle for educational and portfolio purposes.
