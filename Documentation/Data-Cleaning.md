# Data Cleaning and Transformation

## 1. Data Quality Assessment

The NHS Emergency Care dataset was imported into Power Query and profiled across the entire dataset to assess completeness, validity, consistency and uniqueness.

### Initial Observations

- 7 original columns
- 25 monthly reporting periods
- 192 distinct organisation codes
- 23 healthcare performance indicators
- Approximately 1% missing organisation names
- Less than 1% of records flagged for suppression
- No detected data type errors during profiling

### Initial Data Profiling

![Initial Data Profiling](Cleaning-Screenshots/01-Initial-Data-Profiling.png)

## 2. Metadata Transformation

### Issue

The metadata column headings were imported as the first row of data.

### Action

- Promoted the first row to column headers.
- Reviewed indicator descriptions and calculation specifications.
- Retained methodological caveats.
- Assigned appropriate data types.
- Renamed the metadata query to Dim_Measures.

### Result

The metadata table was reduced from 24 to 23 rows, representing the 23 healthcare performance indicators.

## 3. Handling Suppressed Values

### Issue

Records flagged with Y in the SUPPRESSION column contained zero values in the observed sample. Interpreting suppressed figures as genuine zeros could produce misleading healthcare statistics.

### Action

Created a custom analytical column named Clean_Measure_Value using Power Query M.

```powerquery
if [SUPPRESSION] = "Y"
then null
else [MEASURE_VALUE]
```

### Result

- Suppressed values are represented as null.
- Genuine zero values are preserved.
- Original values and suppression flags are retained.
- No transformation errors were detected.

![Suppressed Values Cleaning](Cleaning-Screenshots/02-Suppressed-Values-Cleaning.png)

## 4. Organisation Data Quality Investigation

### Issue

Approximately 1% of organisation names were missing despite having populated organisation codes.

### Action

- Created a reference query from Fact_EmergencyCare.
- Renamed the query to Dim_Organisations.
- Retained ORG_CODE and ORG_NAME.
- Removed duplicate code-name combinations.
- Investigated repeated organisation identifiers.

### Initial Results

| Quality Indicator | Result |
|---|---:|
| Code-name combinations | 197 |
| Distinct organisation codes | 192 |
| Codes appearing only once | 187 |
| Codes appearing twice | 5 |
| Missing organisation names | Approximately 4% |

![Organisation Data Quality](Cleaning-Screenshots/03-Organisation-Data-Quality.png)

## 5. Grouping and Organisation Name Recovery

Organisation records were grouped by ORG_CODE using the Count Rows and All Rows operations.

This created a structure containing one record per organisation code while preserving the associated source names for investigation.

![Grouped Organisations](Cleaning-Screenshots/04-Grouped-Organisations.png)

### Power Query M Transformation

```powerquery
let
    Names = List.Distinct(
        List.Select(
            [OrganisationRows][ORG_NAME],
            each _ <> null and Text.Trim(_) <> ""
        )
    )
in
    if List.Count(Names) = 0 then "Unknown Organisation"
    else if List.Count(Names) = 1 then Names{0}
    else "Name Conflict - Review"
```

### Results

- 192 unique organisation codes retained.
- Five organisation codes with missing names recovered using available source records.
- No conflicting non-empty names detected.
- Three organisation names remained unresolved.

![Unresolved Organisation Codes](Cleaning-Screenshots/05-Unresolved-Organisation-Codes.png)

## 6. External Data Enrichment

The remaining organisation codes were investigated using the NHS Organisation Data Service.

### Reference Source

[NHS Organisation Data Search and Export](https://www.odsdatasearchandexport.nhs.uk/)

### Lookup Results

| Organisation Code | Organisation Name | Lookup Status |
|---|---|---|
| NR318 | SEATON HOUSE | Candidate match identified |
| NVE16 | FAVERSHAM MIU | Exact code match identified |
| R6H | Unknown Organisation - R6H | No exact match found |

### Power Query M Transformation

```powerquery
if [ORG_NAME] <> "Unknown Organisation" then [ORG_NAME]
else if [ORG_CODE] = "NR318" then "SEATON HOUSE"
else if [ORG_CODE] = "NVE16" then "FAVERSHAM MIU"
else "Unknown Organisation - " & [ORG_CODE]
```

The unresolved organisation code was retained to prevent unnecessary data loss and avoid assigning an unsupported organisation name.

The NR318 lookup returned Seaton House, although the full result code requires final verification.

![External Data Enrichment](Cleaning-Screenshots/06-External-Data-Enrichment.png)

## 7. Final Organisation Dimension

Following the cleaning and enrichment process, temporary investigation columns were removed and column naming conventions were standardised.

The final organisation dimension contains:

- ORG_CODE
- ORG_NAME

### Final Quality Assessment

| Quality Indicator | Before | After |
|---|---:|---:|
| Organisation lookup rows | 197 | 192 |
| Distinct organisation codes | 192 | 192 |
| Repeated organisation codes | 5 | 0 |
| Empty organisation names | 4% | 0% |
| Transformation errors | 0% | 0% |

All 192 organisation codes were preserved. One organisation remains unidentified and one external name match requires final confirmation.

![Final Organisation Dimension](Cleaning-Screenshots/07-Final-Organisation-Dimension.png)

## 8. Technical Implementation

The complete Power Query M script for the organisation dimension is available below.

[View Organisation Dimension M Code](../Power-Query-M-Code/Dim_Organisations.m)

## 9. Data Cleaning Skills Demonstrated

- Data profiling and quality assessment
- Data type validation
- Missing value investigation
- Healthcare data suppression handling
- Conditional column development
- Duplicate identifier investigation
- Reference queries
- Advanced Group By operations
- Power Query M programming
- External reference data enrichment
- Column standardisation
- Dimension table development
- Data quality validation
- Technical documentation

## 10. Data Limitations

- Suppressed values cannot be interpreted as genuine zeros.
- Suppression may affect aggregated healthcare statistics.
- Organisation R6H could not be identified through an exact external lookup.
- The Seaton House code match requires final confirmation.
- Healthcare counts, percentages and waiting times require different aggregation methods.
- Identical organisation names do not necessarily represent identical organisations.
- National aggregate records must be distinguished from individual provider records to prevent double counting.

## Project Status

Organisation dimension cleaning and documentation completed, subject to the stated verification limitations.

Fact table validation and data modelling remain in progress.
