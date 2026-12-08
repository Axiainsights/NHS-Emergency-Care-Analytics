# NHS Emergency Care Analytics

### Patient Flow, Service Efficiency and Quality of Care

**Analyst:** Folakemi Rachael Oyedele  
**Portfolio:** AxiaInsights  
**Tools:** Power BI, Power Query (M), DAX and GitHub  
**Reporting period:** September 2024 – September 2026  
**Project status:** Dashboard development and portfolio documentation completed

## Project overview

This independent healthcare analytics project explores NHS England Accident and Emergency (A&E) performance data to evaluate patient demand, waiting times, service efficiency and patient experience across healthcare providers in England.

The project combines my professional healthcare experience with data analytics skills to demonstrate how healthcare data can support operational improvement and evidence-based decision-making.

![Executive overview](Documentation/Dashboard-Screenshots/Executive%20-Overview%20-%20Dashboard.png)

## Business problem and objectives

Emergency care services face challenges in managing demand, reducing waiting times and maintaining quality standards. The report helps healthcare stakeholders explore demand patterns, evaluate waiting-time variation, compare reporting providers, monitor patient experience and identify areas for further operational investigation.

## Data and scope

| Metric | Value |
|---|---:|
| Fact records | 95,445 |
| Organisation codes (including England aggregate) | 192 |
| Performance indicators | 23 |
| Reporting months | 25 |
| Suppressed observations | 905 (0.95%) |
| Duplicate composite keys | 0 |

**Source:** Official NHS England provisional Accident and Emergency Quality Indicators.

- `aeqi_open_data_2026_09.csv`
- `aeqi_metadata.csv`

[Official NHS England dataset](https://digital.nhs.uk/data-and-information/publications/statistical/provisional-accident-and-emergency-quality-indicators-for-england/september-2026-by-provider)

## Methodology

1. Profile and clean the source data in Power Query, retaining suppression flags and genuine zero values.
2. Resolve organisation names where supported and document unresolved identifiers.
3. Build a star schema with an emergency care fact table and organisation, measure and date dimensions.
4. Perform duplicate, suppression, referential integrity and date coverage checks.
5. Develop explicit DAX measures, time intelligence, field parameters, dynamic narratives and national benchmarks.
6. Build interactive report pages, provider comparisons and drill-through analysis.
7. Interpret results and document recommendations and limitations.

## Report walkthrough

The Power BI report comprises seven pages, including an internal KPI validation page and six analytical pages. The detailed provider page is designed to be accessed through drill-through.

| Page | Purpose | Preview |
|---|---|---|
| KPI Validation | Internal calculation checks | — |
| Executive Overview | National demand, stays and patient experience | [Screenshot](Documentation/Dashboard-Screenshots/Executive%20-Overview%20-%20Dashboard.png) |
| Demand and Attendance Analysis | Monthly trends, daily demand and coverage | [Screenshot](Documentation/Dashboard-Screenshots/Demand%20and%20Attendance.png) |
| Waiting Times & Patient Flow | Assessment, treatment, stay distribution and admission gap | [Screenshot](Documentation/Dashboard-Screenshots/Waiting%20Time%20and%20Patient%20Flow.png) |
| Patient Experience & Reattendance | Provider benchmarking and dynamic insights | [Screenshot](Documentation/Dashboard-Screenshots/Patient%20Experience%20and%20Reattendance.png) |
| Emergency Care Provider Performance | Demand versus median stay and P95 provider ranking | [Screenshot](Documentation/Dashboard-Screenshots/Provider%20Performance.png) |
| Provider Detailed Analysis | Monthly matrix and historical provider benchmarks | [Screenshot](Documentation/Dashboard-Screenshots/Provider%20Detailed%20Analysis.png) |

## Selected findings

September 2026 national results:

| KPI | Result | YoY change |
|---|---:|---:|
| ECDS attendances | 2.35M | +6.91% |
| Median A&E stay | 167 min | +3 min |
| P95 A&E stay | 891 min | -6 min |
| Left before being seen | 5.76% | +0.91 pp |
| Unplanned reattendance | 10.12% | +0.74 pp |

Across the reporting period, 55.67 million ECDS attendances were recorded. In September 2026, median admitted stay exceeded non-admitted stay by 85 minutes. P95 treatment time exceeded the median by 297 minutes. Provider-level analysis highlighted variation in upper-tail stays and reattendance, supporting targeted investigation rather than causal conclusions.

![Provider detailed analysis](Documentation/Dashboard-Screenshots/Provider%20Detailed%20Analysis.png)

## Recommendations

Use demand trends to inform capacity planning, investigate prolonged stays and admission-related delays, review leaving-before-being-seen and reattendance patterns, and monitor data completeness and suppression. Provider comparisons require consideration of case mix, denominator size, service type and reporting practices.

## Technical documentation

- [Data cleaning and transformation](Documentation/Data-Cleaning.md)
- [Data modelling and star schema](Documentation/Data-Modelling.md)
- [Data quality assurance](Documentation/Data-Quality-Validation.md)
- [DAX measures and calculations](Documentation/DAX-Measures.md)
- [Business questions, findings and recommendations](Documentation/Business-Questions-and-Findings.md)
- [Power Query M code](Power-Query-M-Code/)
- [Dashboard screenshots](Documentation/Dashboard-Screenshots/)

## Limitations and responsible interpretation

Published national figures are kept distinct from provider-level records. National medians and percentiles are not calculated by averaging provider statistics. Suppression and missing observations are not treated as zero. Provider comparisons are descriptive and not risk-adjusted. Two organisation identification issues are documented in the cleaning notes. The final model has not been independently re-exported and fully reconciled as part of this documentation update.

## Disclaimer

This is an independent healthcare analytics portfolio project using publicly available NHS England data. It is not commissioned or endorsed by NHS England. The findings are descriptive and are not clinical advice or an official assessment of provider quality.
