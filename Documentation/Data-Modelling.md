# Data Modelling and Star Schema Development

## 1. Overview

A dimensional data model was developed in Power BI using a star schema architecture to support NHS emergency care performance analysis, time intelligence and interactive reporting.

## 2. Model Structure

| Table | Type | Records |
|---|---|---:|
| Fact_EmergencyCare | Fact | 95,445 |
| Dim_Organisations | Dimension | 192 |
| Dim_Measures | Dimension | 23 |
| Dim_Date | Dimension | 1,096 |

## 3. Fact Table Granularity

Each record represents a healthcare performance indicator for a specific organisation and monthly reporting period.

The composite business key consists of:

- ATTENDANCE_MONTH
- ORG_CODE
- MEASURE_ID

Duplicate validation returned zero duplicate combinations.

## 4. Date Dimension

A dedicated calendar table was created using DAX, covering January 2024 to December 2026.

The date table supports:

- Monthly performance analysis
- Quarterly reporting
- Year-on-year comparisons
- Seasonal trend analysis
- Chronological sorting

The actual reporting period covers September 2024 to September 2026.

The calendar was marked as a date table.

## 5. Model Relationships

| Dimension | Primary Key | Fact Table Foreign Key |
|---|---|---|
| Dim_Organisations | ORG_CODE | ORG_CODE |
| Dim_Measures | MEASURE_ID | MEASURE_ID |
| Dim_Date | Date | ATTENDANCE_MONTH |

All relationships use:

- One-to-many cardinality
- Single-direction cross-filtering
- Active relationships

## 6. Star Schema Architecture
![NHS Emergency Care Star Schema](https://raw.githubusercontent.com/Axiainsights/NHS-Emergency-Care-Analytics/main/Documentation/Cleaning-Screenshots/16-Star-Schema-Data-Model.png)

## 7. Data Quality and Model Integrity

- 19 out of 19 validation checks passed.
- Zero duplicate fact table combinations.
- Zero unmatched organisation codes.
- Zero unmatched measure identifiers.
- Zero suppression integrity errors.
- All 25 reporting months retained.

The consolidated QA validation query remains in Power Query with loading disabled.

## 8. Analytical Considerations

- National aggregate records must be distinguished from individual organisation records to prevent double counting.
- Percentages, counts and median values require appropriate aggregation methods.
- Suppressed values are retained as null to prevent misleading calculations.

## 9. Technical Skills Demonstrated

- Dimensional data modelling
- Star schema architecture
- DAX calendar development
- Relationship cardinality
- Cross-filter configuration
- Referential integrity
- Healthcare data governance

## 10. Next Phase

DAX measure development, healthcare KPI calculations and interactive dashboard development.
