# Data Quality Assurance and Validation

## 1. Overview

Following the data cleaning and transformation process, quality assurance tests were conducted using Power Query and M programming to assess the accuracy, completeness, consistency and structural integrity of the NHS Emergency Care dataset.

Separate reference queries were created to perform validation without modifying the main analytical dataset.

## 2. Dataset Summary

| Metric | Result |
|---|---:|
| Total fact records | 95,445 |
| Organisation codes | 192 |
| Healthcare performance indicators | 23 |
| Reporting months | 25 |
| Earliest reporting month | September 2024 |
| Latest reporting month | September 2026 |
| Suppressed records | 905 |
| Non-suppressed records | 94,540 |
| Suppression rate | 0.95% |

## 3. Fact Table Duplicate Validation

### Methodology

Records were grouped using a composite key consisting of ATTENDANCE_MONTH, ORG_CODE and MEASURE_ID.

### Power Query M Logic

```powerquery
let
    Source = Fact_EmergencyCare,
    GroupedRows = Table.Group(
        Source,
        {"ATTENDANCE_MONTH", "ORG_CODE", "MEASURE_ID"},
        {{"Record_Count", each Table.RowCount(_), Int64.Type}}
    ),
    Duplicates = Table.SelectRows(
        GroupedRows,
        each [Record_Count] > 1
    )
in
    Duplicates
```

### Results

- Duplicate combinations: 0
- Validation status: PASSED

![Fact Table Duplicate Validation](https://raw.githubusercontent.com/Axiainsights/NHS-Emergency-Care-Analytics/main/Documentation/Cleaning-Screenshots/08-Fact-Table-Duplicate-Validation.png)

## 4. Organisation Referential Integrity

### Methodology

A Left Anti Join was performed to identify organisation codes in the fact table without corresponding dimension records.

### Power Query M Logic

```powerquery
let
    Source = Fact_EmergencyCare,
    OrganisationCodes = Table.Distinct(
        Table.SelectColumns(Source, {"ORG_CODE"})
    ),
    UnmatchedRecords = Table.NestedJoin(
        OrganisationCodes,
        {"ORG_CODE"},
        Dim_Organisations,
        {"ORG_CODE"},
        "OrganisationMatch",
        JoinKind.LeftAnti
    )
in
    UnmatchedRecords
```

### Results

- Distinct organisation codes: 192
- Unmatched organisation codes: 0
- Validation status: PASSED

![Organisation Referential Integrity](https://raw.githubusercontent.com/Axiainsights/NHS-Emergency-Care-Analytics/main/Documentation/Cleaning-Screenshots/09-Organisation-Referential-Integrity.png)

## 5. Measure Referential Integrity

### Methodology

A Left Anti Join was performed between the distinct measure IDs in the fact table and the metadata dimension.

### Power Query M Logic

```powerquery
let
    Source = Fact_EmergencyCare,
    MeasureIDs = Table.Distinct(
        Table.SelectColumns(Source, {"MEASURE_ID"})
    ),
    UnmatchedRecords = Table.NestedJoin(
        MeasureIDs,
        {"MEASURE_ID"},
        Dim_Measures,
        {"MEASURE_ID"},
        "MeasureMatch",
        JoinKind.LeftAnti
    )
in
    UnmatchedRecords
```

### Results

- Distinct measure IDs: 23
- Unmatched measure IDs: 0
- Validation status: PASSED

![Measure Referential Integrity](https://raw.githubusercontent.com/Axiainsights/NHS-Emergency-Care-Analytics/main/Documentation/Cleaning-Screenshots/10-Measure-Referential-Integrity.png)

## 6. Dimension Key Validation

Both dimension tables were assessed for key uniqueness, completeness and data type errors.

| Validation Check | Organisations | Measures |
|---|---:|---:|
| Total records | 192 | 23 |
| Distinct keys | 192 | 23 |
| Unique keys | 192 | 23 |
| Duplicate keys | 0 | 0 |
| Missing keys | 0 | 0 |
| Key errors | 0 | 0 |

Both dimension tables passed the structural requirements for one-to-many relationships.

## 7. Fact Table Row Count

The total number of analytical records was established using Power Query.

```powerquery
Table.RowCount(Fact_EmergencyCare)
```

### Result

Total records: 95,445

![Fact Table Row Count](https://raw.githubusercontent.com/Axiainsights/NHS-Emergency-Care-Analytics/main/Documentation/Cleaning-Screenshots/11-Fact-Table-Row-Count.png)

## 8. Suppression Analysis

Records flagged for suppression were isolated and counted.

### Power Query M Logic

```powerquery
let
    Source = Fact_EmergencyCare,
    SuppressedRecords = Table.SelectRows(
        Source,
        each [SUPPRESSION] = "Y"
    ),
    Count = Table.RowCount(SuppressedRecords)
in
    Count
```

### Results

| Metric | Value |
|---|---:|
| Total records | 95,445 |
| Suppressed records | 905 |
| Non-suppressed records | 94,540 |
| Suppression rate | 0.95% |

![Suppressed Records Count](https://raw.githubusercontent.com/Axiainsights/NHS-Emergency-Care-Analytics/main/Documentation/Cleaning-Screenshots/12-Suppressed-Records-Count.png)

## 9. Clean Value Reconciliation

The number of null values in Clean_Measure_Value was compared against the number of suppressed records.

### Power Query M Code

```powerquery
let
    Source = Fact_EmergencyCare,
    NullRecords = Table.SelectRows(
        Source,
        each [Clean_Measure_Value] = null
    ),
    Count = Table.RowCount(NullRecords)
in
    Count
```

### Results

- Suppressed records: 905
- Null analytical values: 905
- Preserved zero values: 2,798
- Difference: 0
- Validation status: PASSED

Genuine zero values were preserved rather than incorrectly treated as missing data.

![Clean Value Validation](https://raw.githubusercontent.com/Axiainsights/NHS-Emergency-Care-Analytics/main/Documentation/Cleaning-Screenshots/13-Clean-Value-Validation.png)

## 10. Row-Level Suppression Integrity

Matching aggregate counts alone does not establish transformation accuracy.

A row-level validation test was conducted to confirm that suppressed records were converted to null and non-suppressed values remained unchanged.

### Power Query M Code

```powerquery
let
    Source = Fact_EmergencyCare,
    IncorrectRecords = Table.SelectRows(
        Source,
        each
            if [SUPPRESSION] = "Y"
            then [Clean_Measure_Value] <> null
            else [Clean_Measure_Value] <> [MEASURE_VALUE]
    ),
    Count = Table.RowCount(IncorrectRecords)
in
    Count
```

### Results

- Incorrectly transformed records: 0
- Validation status: PASSED

![Suppression Integrity](https://raw.githubusercontent.com/Axiainsights/NHS-Emergency-Care-Analytics/main/Documentation/Cleaning-Screenshots/14-Suppression-Integrity.png)

## 11. Reporting Period Validation

The attendance month column was assessed to establish temporal coverage and date completeness.

### Power Query M Code

```powerquery
let
    Source = Fact_EmergencyCare,
    Dates = List.RemoveNulls(Source[ATTENDANCE_MONTH]),
    Summary = #table(
        {"Validation_Check", "Result"},
        {
            {"Earliest Reporting Month", List.Min(Dates)},
            {"Latest Reporting Month", List.Max(Dates)},
            {"Distinct Reporting Months", List.Count(List.Distinct(Dates))},
            {"Missing Dates", Table.RowCount(Source) - List.Count(Dates)}
        }
    )
in
    Summary
```

### Results

| Validation Check | Result |
|---|---|
| Earliest reporting month | 01/09/2024 |
| Latest reporting month | 01/09/2026 |
| Distinct reporting months | 25 |
| Missing dates | 0 |
| Validation status | PASSED |

![Reporting Period Validation](https://raw.githubusercontent.com/Axiainsights/NHS-Emergency-Care-Analytics/main/Documentation/Cleaning-Screenshots/15-Reporting-Period-Validation.png)

## 12. Final Quality Assurance Summary

| Validation Test | Result | Status |
|---|---|---|
| Composite key uniqueness | 0 duplicates | PASSED |
| Organisation referential integrity | 0 unmatched | PASSED |
| Measure referential integrity | 0 unmatched | PASSED |
| Organisation key uniqueness | 192 unique keys | PASSED |
| Measure key uniqueness | 23 unique keys | PASSED |
| Suppression reconciliation | 0 difference | PASSED |
| Row-level transformation integrity | 0 discrepancies | PASSED |
| Date completeness | 0 missing dates | PASSED |

## 13. Outstanding Data Limitations

- Organisation code R6H remains unidentified.
- The external organisation name assigned to NR318 requires final confirmation.
- Suppressed values represent unavailable information rather than genuine zeros.
- National aggregate records must be separated from provider-level records to avoid double counting.
- Counts, percentages, medians and percentiles require different aggregation methods.
- Date completeness does not establish complete reporting by every organisation for every month.

## 14. Technical Skills Demonstrated

- Data quality assurance
- Composite key validation
- Data granularity assessment
- Referential integrity testing
- Left Anti Joins
- Power Query M programming
- Data reconciliation
- Row-level transformation validation
- Temporal data validation
- Healthcare data governance
- Reproducible technical documentation

## 15. Conclusion

The NHS Emergency Care dataset passed the planned structural and transformation validation tests.

Quality assurance queries have been retained separately from the analytical model to support repeatable validation during future data refreshes.

The dataset is ready for data modelling, subject to the documented limitations.

## Related Documentation

[Data Cleaning and Transformation](Data-Cleaning.md)

[Organisation Dimension M Code](../Power-Query-M-Code/Dim_Organisations.m)
