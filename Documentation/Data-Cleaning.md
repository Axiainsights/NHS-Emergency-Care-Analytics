# Data Cleaning and Transformation

## 1. Data Quality Assessment

The NHS Emergency Care dataset was imported into Power Query and profiled across the entire dataset to assess completeness, validity, consistency and uniqueness.

### Initial Observations

- 7 original columns
- 25 monthly reporting periods
- 192 distinct organisation codes
- 23 distinct healthcare performance indicators
- Approximately 1% missing organisation names
- Less than 1% of records flagged for suppression
- No detected data type errors during profiling

## 2. Metadata Transformation

### Issue
The metadata column headings were imported as the first row of data.

### Action
Promoted the first row to column headers.

### Result
The metadata table was reduced from 24 to 23 rows, representing the 23 healthcare indicators.

## 3. Handling Suppressed Values

### Issue
Records flagged as suppressed contained zero values in the observed sample. Treating these as genuine zeros could produce misleading healthcare insights.

### Action
Created a conditional analytical column called Clean_Measure_Value while retaining the original values and suppression flags.

### Power Query M Code

```powerquery
if [SUPPRESSION] = "Y"
then null
else [MEASURE_VALUE]
```

### Result
- Suppressed values are represented as null.
- Genuine zeros are preserved.
- Original source values are retained for traceability.
- No transformation errors were detected.

## 4. Missing Organisation Names

### Issue
Approximately 1% of organisation names were missing despite having populated organisation codes.

### Investigation
Sorted and filtered the organisation name column to identify affected records.

### Action
- Created a reference query from Fact_EmergencyCare.
- Retained organisation codes and organisation names.
- Removed duplicate code-name combinations.
- Identified 197 distinct code-name combinations across 192 organisation codes.
- Grouped records by organisation code using Count Rows and All Rows.

### Result
The organisation dimension now contains 192 unique organisation codes.

Recovery and validation of missing organisation names are currently in progress.

## 5. Data Modelling Preparation

Established the following queries:

- Fact_EmergencyCare
- Dim_Measures
- Dim_Organisations

These tables will support the development of a relational star schema.

## Data Cleaning Principles

- Preserve original source values.
- Avoid arbitrary replacement of missing data.
- Distinguish suppressed values from genuine zeros.
- Investigate duplicates before removal.
- Maintain data integrity and transformation traceability.
- Apply healthcare-specific data quality rules.

## Status

Data cleaning and validation in progress.
