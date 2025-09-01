# Healthcare 360 – MDM Match & Merge Simulation

## Project Overview
This project simulates a **Master Data Management (MDM) Match & Merge process** in a healthcare context.  
The dataset contained patient records with intentional duplicates. The goal was to create a single source of truth by removing duplicate records and generating **Golden Patient Records**.  

The project demonstrates how to perform **data profiling, standardization, match rules, and merge logic** using SQL.

---

## Steps Performed
1. **Data Profiling**  
   - Counted total records in the dataset.  
   - Identified duplicate patients using Name + Age and Name + Age + Hospital.  

2. **Standardization**  
   - Cleaned and normalized key fields (Name, Hospital, Doctor) using SQL functions (`LOWER`, `TRIM`).  
   - Created a standardized view for consistent matching.  

3. **Match Rules**  
   - Applied match rules to detect duplicates based on `Name + Age + Hospital`.  

4. **Merge / Golden Records**  
   - Implemented `ROW_NUMBER()` logic to keep only the **most recent admission record** for each patient group.  
   - Generated a final deduplicated dataset representing the **Golden Patient Records**.  

---

## Files Included
- `healthcare_raw_with_dupes.csv` → Raw dataset with intentional duplicates  
- `healthcare_golden.csv` → Final deduplicated dataset (Golden Records)  
- `profiling_report.csv` → Duplicate profiling report  
- `match_merge.sql` → SQL scripts for profiling, standardization, matching, and merging  
- `workflow.png` → Flowchart showing the MDM Match & Merge process  
- `README.md` → Project documentation  

---

## Skills Demonstrated
- SQL (data profiling, window functions, deduplication logic)  
- Master Data Management concepts (Match, Merge, Golden Record)  
- Data standardization and normalization techniques  
- Data Governance practices in healthcare context  

---

## Workflow
![Workflow Diagram](workflow.png)

---

## Insights Gained
- Duplicate patient records can exist across multiple hospitals.  
- Standardization (lowercasing, trimming, normalization) is critical before applying match rules.  
- Using `ROW_NUMBER()` allows keeping the most recent admission record as the **Golden Record**.  

---

## Next Steps / Improvements
- Implement fuzzy matching for patient names (e.g., Levenshtein distance).  
- Add business rules such as prioritizing certain hospitals or insurance providers in the merge.  
- Automate the pipeline for continuous deduplication.  

---

This project is part of my BI/MDM portfolio to demonstrate **data governance, SQL proficiency, and MDM concepts**.
