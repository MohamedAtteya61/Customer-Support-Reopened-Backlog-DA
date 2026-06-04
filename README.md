# Customer Support Backlog & Data Audit Case Study

**Project Status:** ⏸️ *Halted due to Data Quality Constraints*

## 📌 Project Overview
The original goal of this project was to analyze 200,000 customer support records using Google BigQuery to track operational backlogs and calculate a "Reopened Ticket Rate" across different product categories for business performance reporting.

---

## 🔍 Data Quality Audit & Synthetic Anomalies (Why This Project is Paused)
During the Exploratory Data Analysis (EDA) phase, I performed a data integrity check on the baseline distributions and uncovered a critical issue that prevented standard operational modeling:

* **The Discovery:** A statistical profile of the `previous_tickets` column revealed an unnatural, unrealistic uniform distribution. Mathematically
