# PromiseKept: Reducing Late Deliveries for an Online Marketplace

**Why do orders miss the promised date, where is the time lost, and what should change?**

A Business Analyst case study in the supply chain domain. It uses real, anonymised order data to find the cause of late deliveries, then turns the findings into requirements: BRD, FRD, user stories, RTM, UAT cases and a Jira backlog.

> **Data:** [Brazilian E-Commerce Public Dataset by Olist, Kaggle](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce), 2016 to 2018, CC BY-NC-SA 4.0. The orders are real. The stakeholders, requirements and targets are an assumed scenario. This project is not connected to Olist.

> **How this was built:** with AI assistance. AI tools (such as Claude, ChatGPT or Gemini) helped with the code, formulas, data and documentation. Author: Salil Gokhale.

## Key findings

| Question | Answer |
| --- | --- |
| How often is the promise broken? | **6.85%** of 95,082 delivered orders, by 10.6 days on average |
| Where is the time lost? | With the courier: **27.9 days** on late orders, against 8.0 on on-time orders |
| Is it the seller's fault? | Mostly no. In **72.1%** of late orders the seller handed over on time |
| Which place is the biggest problem? | Rio de Janeiro: 12.8% of orders, **22.9%** of late orders |
| When is it worst? | Nov 2017, Feb 2018 and Mar 2018 hold **48.5%** of late orders |
| What does it cost? | Average review of **2.27** for late orders, against 4.29 |

![Root cause](04_powerbi/screenshots/page2_root_cause.png)

## What I recommend

1. **At-risk order list:** operations chases the courier when 3 days or less remain.
2. **Route tracking:** start with São Paulo to Rio de Janeiro, where 14.25% of orders arrive late.
3. **Seller reminder:** start with the 347 of 2,951 sellers behind 80% of missed handover deadlines.

**Estimated impact:** late rate from 6.85% to about **5.27%**. This is a what-if estimate with stated assumptions, not a measured result. See [the calculation](05_ba_docs/11_impact_estimate.md).

![To-be process](05_ba_docs/to_be_process_map.png)

## What is in this repo

| Folder | Contents |
| --- | --- |
| [`01_data`](01_data) | Data source, file check script in Python |
| [`02_excel`](02_excel) | Reference workbook: checks, Pareto, 5 Whys, impact calculator |
| [`03_sql`](03_sql) | PostgreSQL scripts, 12 business questions, results |
| [`04_powerbi`](04_powerbi) | 3-page dashboard design, DAX measures, previews |
| [`05_ba_docs`](05_ba_docs) | Problem statement, RACI, process maps, BRD, FRD, user stories, RTM, UAT |
| [`06_jira`](06_jira) | 24-item backlog for Jira, 5-sprint plan |
| [`BUILD_GUIDE.md`](BUILD_GUIDE.md) | Steps to build it again |

## Status

| Part | State |
| --- | --- |
| SQL analysis and results | Reference version done |
| Excel workbook | Reference version done, 9 of 9 checks match SQL |
| BA documents and Jira backlog | Version 1.0 done |
| Hands-on build log (SQL, Excel, Jira screenshots) | In progress |
| Power BI report (`.pbix`) | To be built. The pictures here are design previews |
| Dashboard UAT | After the Power BI build |

## Limits

- The data shows where time is lost, not why the courier was slow. The courier is not named.
- Links are not proof of cause. The next step would be a pilot on one route.
- 1,396 delivered orders with missing or out-of-order dates are left out. With them, the late rate is 6.77%.

## Tools

PostgreSQL · Excel · Power BI (DAX) · Python (pandas, file check only) · Jira · draw.io · Word

## Author

Salil Gokhale · [LinkedIn](https://www.linkedin.com/in/salil-gokhale-analytics) · [GitHub](https://github.com/Salil360-cyber)
