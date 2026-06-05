# Customer Support Backlog & Data Audit Case Study

**Project Status:** ✅ Completed (Data Quality Investigation Included)

## 📌 Project Overview
The original goal of this project was to analyze 200,000 customer support records using Google BigQuery to track operational backlogs and calculate a "Reopened Ticket Rate" across different product categories for business performance reporting.

Methods used:

-Aggregation Functions

-Conditional Aggregation 

-Grouping & Segmentation 

-Sorting & Ranking

-Distinct Value Analysis

-Business KPI Calculations

-Filtering Logic 

-Exploratory Data Analysis (EDA) 

-Business-Oriented Analysis 

The project focuses not only on query execution, but also on interpreting results, validating data reliability, and communicating findings through a business lens.
---

## 🔍 Data Quality Audit & Synthetic Anomalies (Why This Project is Paused)
During the Exploratory Data Analysis (EDA) phase, I performed a data integrity check on the baseline distributions and uncovered a critical issue that prevented standard operational modeling:

* **The Discovery:** A statistical profile of the `previous_tickets` column revealed an unnatural, unrealistic uniform distribution. 
