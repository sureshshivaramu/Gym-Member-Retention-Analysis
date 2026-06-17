# Gym Member Retention & Renewal Analysis

## Project Overview

This project analyzes gym member retention patterns to identify members at risk of leaving, estimate potential revenue loss, and provide actionable retention recommendations.

Using SQL Server and Power BI, the analysis focuses on membership behavior, attendance trends, renewal patterns, and retention strategies.

---

## Business Problem

Gym management needs to answer the following questions:

* Which members are most likely to leave?
* How much revenue is at risk?
* Does attendance affect membership renewal?
* Which member segments should be prioritized for retention efforts?

This dashboard was developed to help management make data-driven retention decisions.

---

## Tools Used

* SQL Server Management Studio (SSMS)
* Microsoft Power BI
* GitHub

---

## Dataset Information

The dataset contains 1,000 gym member records with information such as:

* Member ID
* Age
* Gender
* Goal
* Membership Type
* Attendance Percentage
* Trainer Assigned
* Monthly Fee
* Consecutive Missed Days
* Renewal Status
* Risk Level

---

## SQL Analysis

The following analyses were performed using SQL:

* Total Member Count
* Membership Distribution
* Renewal Rate Analysis
* Risk Level Distribution
* Members Needing Follow-Up
* Potential Revenue Loss
* Attendance vs Renewal Analysis
* Trainer Impact Analysis
* Goal vs Renewal Analysis
* Revenue at Risk by Membership Type

---

## Dashboard Pages

### 1. Executive Overview

Provides a high-level summary of gym retention performance.

Key Metrics:

* Total Members: 1,000
* Members Needing Follow-Up: 204
* Potential Monthly Revenue Loss: ₹309K

Key Findings:

* 34.1% of members fall into High or Critical Risk categories.
* Monthly memberships account for the largest share of gym members (62.8%).
* 204 monthly members require immediate follow-up.

---

### 2. Attendance vs Membership Renewal

Analyzes the relationship between attendance and membership renewal.

Key Findings:

* Members with attendance above 60% show significantly higher renewal rates.
* Members with attendance below 40% are much more likely to leave the gym.
* Attendance can be used as an early indicator of churn risk.

Business Insight:

Higher attendance is strongly associated with higher membership renewal rates.

---

### 3. Retention Action Plan

Identifies the membership segments requiring immediate retention efforts.

Key Findings:

* Monthly members represent the largest at-risk segment.
* Monthly memberships should be the primary focus of retention campaigns.
* Members with attendance below 40% require immediate intervention.

Business Recommendation:

Prioritize retention campaigns for monthly members and proactively engage members showing declining attendance.

---

## Dashboard Screenshots

### Executive Overview

![Executive Overview](Screenshots/Executive_Overview.png)

### Attendance vs Membership Renewal

![Attendance vs Renewal](Screenshots/Attendance_vs_Renewal.png)

### Retention Action Plan

![Retention Action Plan](Screenshots/Retention_Action_Plan.png)

---

## Key Business Insights

* 204 members require immediate follow-up.
* Potential monthly revenue loss is approximately ₹309K.
* Attendance is a strong predictor of membership renewal.
* Monthly members represent the largest concentration of at-risk members.
* Early intervention can improve retention and reduce revenue loss.

---

## Project Structure

```text
Gym-Member-Retention-Analysis

├── Dataset
│   └── Gym_Member_Retention_Dataset.csv
│
├── SQL
│   └── Analysis_Queries.sql
│
├── Dashboard
│   └── Gym_Member_Retention.pbix
│
├── Screenshots
│   ├── Executive_Overview.png
│   ├── Attendance_vs_Renewal.png
│   └── Retention_Action_Plan.png
│
└── README.md
```

---

## Conclusion

This project demonstrates how SQL and Power BI can be used together to identify retention risks, estimate revenue impact, and provide actionable business recommendations. The findings can help gym management improve member retention and reduce potential revenue loss.
