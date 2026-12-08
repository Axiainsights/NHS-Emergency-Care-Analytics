# DAX Measures and Calculations

**Project:** NHS Emergency Care Analytics | AxiaInsights  
**Source:** Power BI DAX Query View export, 8 December 2026  
**Measure table:** `KPI_Measures`  
**Baseline export:** 48 measures; 11 subsequent definitions documented below (final model count not independently verified).

This reference groups the existing measure definitions by analytical purpose. Expressions are reproduced from the model export; no formulas have been changed. Field parameters, model relationships, formatting and visual-level filters are not included in this export.

## Review notes

- National measures use organisation code `ENG`; provider measures rely on organisation filter context. National benchmark measures explicitly remove organisation filters.
- Attendance and reattendance measures use ratios of summed counts rather than averaging rates. Provider-level counts should be used in a provider-only filter context; verify exclusion of national and other aggregate records where applicable.
- National medians and P95 measures use the published single-month values instead of averaging provider percentiles.
- Year-on-year patient experience differences are expressed in percentage points.
- The selected provider trend is blank unless one non-ENG organisation is selected. Missing values should not be interpreted as zero.
- Check completeness of numerator and denominator over time before interpreting aggregated rates; verify measure definitions and suppression treatment against source metadata.
- The export is a static reference, not proof that all measures have been validated against the original data.

## 1. National attendance, reporting period and coverage

### Total ECDS Attendances

```dax
Total ECDS Attendances =
CALCULATE(
    SUM(Fact_EmergencyCare[Clean_Measure_Value]),
    Dim_Measures[MEASURE_ID] = "AEQI011",
    Dim_Organisations[ORG_CODE] = "ENG"
)
```

### Reporting Period

```dax
Reporting Period =
VAR StartDate = MIN(Fact_EmergencyCare[ATTENDANCE_MONTH])
VAR EndDate = MAX(Fact_EmergencyCare[ATTENDANCE_MONTH])
RETURN
FORMAT(StartDate, "MMM yyyy") & " - " &
FORMAT(EndDate, "MMM yyyy")
```

### Total MSitAE Attendances

```dax
Total MSitAE Attendances =
CALCULATE(
    SUM(Fact_EmergencyCare[Clean_Measure_Value]),
    Dim_Measures[MEASURE_ID] = "AEQI012",
    Dim_Organisations[ORG_CODE] = "ENG"
)
```

### ECDS Coverage Rate

```dax
ECDS Coverage Rate =
DIVIDE(
    [Total ECDS Attendances],
    [Total MSitAE Attendances]
)
```

### Average Daily ECDS Attendances

```dax
Average Daily ECDS Attendances =
VAR ReportingDays =
    SUMX(
        FILTER(
            VALUES(Dim_Date[Year_Month]),
            NOT ISBLANK([Total ECDS Attendances])
        ),
        DAY(EOMONTH(CALCULATE(MAX(Dim_Date[Date])), 0))
    )
RETURN
    DIVIDE([Total ECDS Attendances], ReportingDays)
```

### Peak Monthly ECDS Attendances

```dax
Peak Monthly ECDS Attendances =
MAXX(
    VALUES(Dim_Date[Year_Month]),
    [Total ECDS Attendances]
)
```

### Lowest Monthly ECDS Attendances

```dax
Lowest Monthly ECDS Attendances =
MINX(
    FILTER(
        VALUES(Dim_Date[Year_Month]),
        NOT ISBLANK([Total ECDS Attendances])
    ),
    [Total ECDS Attendances]
)
```

## 2. National waiting times and patient flow

### Median Initial Assessment Time

```dax
Median Initial Assessment Time =
IF(
    HASONEVALUE(Dim_Date[Year_Month]),
    CALCULATE(
        SELECTEDVALUE(Fact_EmergencyCare[Clean_Measure_Value]),
        Dim_Measures[MEASURE_ID] = "AEQI031",
        Dim_Organisations[ORG_CODE] = "ENG"
    )
)
```

### Median Treatment Time

```dax
Median Treatment Time =
IF(
    HASONEVALUE(Dim_Date[Year_Month]),
    CALCULATE(
        SELECTEDVALUE(Fact_EmergencyCare[Clean_Measure_Value]),
        Dim_Measures[MEASURE_ID] = "AEQI041",
        Dim_Organisations[ORG_CODE] = "ENG"
    )
)
```

### Median Total Time in AE

```dax
Median Total Time in AE =
IF(
    HASONEVALUE(Dim_Date[Year_Month]),
    CALCULATE(
        SELECTEDVALUE(Fact_EmergencyCare[Clean_Measure_Value]),
        Dim_Measures[MEASURE_ID] = "AEQI051",
        Dim_Organisations[ORG_CODE] = "ENG"
    )
)
```

### Median AE Time Admitted

```dax
Median AE Time Admitted =
IF(
    HASONEVALUE(Dim_Date[Year_Month]),
    CALCULATE(
        SELECTEDVALUE(Fact_EmergencyCare[Clean_Measure_Value]),
        Dim_Measures[MEASURE_ID] = "AEQI053",
        Dim_Organisations[ORG_CODE] = "ENG"
    )
)
```

### Median AE Time Non Admitted

```dax
Median AE Time Non Admitted =
IF(
    HASONEVALUE(Dim_Date[Year_Month]),
    CALCULATE(
        SELECTEDVALUE(Fact_EmergencyCare[Clean_Measure_Value]),
        Dim_Measures[MEASURE_ID] = "AEQI055",
        Dim_Organisations[ORG_CODE] = "ENG"
    )
)
```

### Patient Flow Time Difference

```dax
Patient Flow Time Difference =
VAR Admitted = [Median AE Time Admitted]
VAR NonAdmitted = [Median AE Time Non Admitted]
RETURN
IF(
    NOT ISBLANK(Admitted) &&
    NOT ISBLANK(NonAdmitted),
    Admitted - NonAdmitted
)
```

### P95 Initial Assessment Time

```dax
P95 Initial Assessment Time =
IF(
    HASONEVALUE(Dim_Date[Year_Month]),
    CALCULATE(
        SELECTEDVALUE(Fact_EmergencyCare[Clean_Measure_Value]),
        Dim_Measures[MEASURE_ID] = "AEQI032",
        Dim_Organisations[ORG_CODE] = "ENG"
    )
)
```

### P95 Treatment Time

```dax
P95 Treatment Time =
IF(
    HASONEVALUE(Dim_Date[Year_Month]),
    CALCULATE(
        SELECTEDVALUE(Fact_EmergencyCare[Clean_Measure_Value]),
        Dim_Measures[MEASURE_ID] = "AEQI042",
        Dim_Organisations[ORG_CODE] = "ENG"
    )
)
```

### P95 Total Time in AE

```dax
P95 Total Time in AE =
IF(
    HASONEVALUE(Dim_Date[Year_Month]),
    CALCULATE(
        SELECTEDVALUE(Fact_EmergencyCare[Clean_Measure_Value]),
        Dim_Measures[MEASURE_ID] = "AEQI052",
        Dim_Organisations[ORG_CODE] = "ENG"
    )
)
```

### AE Prolonged Stay Gap

```dax
AE Prolonged Stay Gap =
VAR P95Time = [P95 Total Time in AE]
VAR MedianTime = [Median Total Time in AE]
RETURN
IF(
    NOT ISBLANK(P95Time) &&
    NOT ISBLANK(MedianTime),
    P95Time - MedianTime
)
```

### Median Stay (Minutes)

```dax
Median Stay (Minutes) =
[Median Total Time in AE]
```

### P95 Stay (Minutes)

```dax
P95 Stay (Minutes) =
[P95 Total Time in AE]
```

### Admitted Stay (Minutes)

```dax
Admitted Stay (Minutes) =
[Median AE Time Admitted]
```

### Non-Admitted Stay (Minutes)

```dax
Non-Admitted Stay (Minutes) =
[Median AE Time Non Admitted]
```

### Median Assessment (Minutes)

```dax
Median Assessment (Minutes) =
[Median Initial Assessment Time]
```

### P95 Assessment (Minutes)

```dax
P95 Assessment (Minutes) =
[P95 Initial Assessment Time]
```

### Median Treatment (Minutes)

```dax
Median Treatment (Minutes) =
[Median Treatment Time]
```

### P95 Treatment (Minutes)

```dax
P95 Treatment (Minutes) =
[P95 Treatment Time]
```

## 3. National patient experience

### Left Before Being Seen Rate

```dax
Left Before Being Seen Rate =
VAR LeftBeforeSeen =
    CALCULATE(
        SUM(Fact_EmergencyCare[Clean_Measure_Value]),
        Dim_Measures[MEASURE_ID] = "AEQI021",
        Dim_Organisations[ORG_CODE] = "ENG"
    )
RETURN
    DIVIDE(LeftBeforeSeen, [Total ECDS Attendances])
```

### Unplanned Reattendance Rate

```dax
Unplanned Reattendance Rate =
VAR Reattendances =
    CALCULATE(
        SUM(Fact_EmergencyCare[Clean_Measure_Value]),
        Dim_Measures[MEASURE_ID] = "AEQI061",
        Dim_Organisations[ORG_CODE] = "ENG"
    )
VAR EligibleAttendances =
    CALCULATE(
        SUM(Fact_EmergencyCare[Clean_Measure_Value]),
        Dim_Measures[MEASURE_ID] = "AEQI063",
        Dim_Organisations[ORG_CODE] = "ENG"
    )
RETURN
    DIVIDE(Reattendances, EligibleAttendances)
```

## 4. Time intelligence

### ECDS Attendance MoM Change

```dax
ECDS Attendance MoM Change =
VAR CurrentAttendance =
    [Total ECDS Attendances]
VAR PriorMonthAttendance =
    CALCULATE(
        [Total ECDS Attendances],
        DATEADD(Dim_Date[Date], -1, MONTH)
    )
RETURN
IF(
    HASONEVALUE(Dim_Date[Year_Month]) &&
    NOT ISBLANK(CurrentAttendance),
    DIVIDE(
        CurrentAttendance - PriorMonthAttendance,
        PriorMonthAttendance
    )
)
```

### ECDS Attendance YoY Change

```dax
ECDS Attendance YoY Change =
VAR CurrentAttendance =
    [Total ECDS Attendances]
VAR PriorYearAttendance =
    CALCULATE(
        [Total ECDS Attendances],
        DATEADD(Dim_Date[Date], -1, YEAR)
    )
RETURN
IF(
    HASONEVALUE(Dim_Date[Year_Month]) &&
    NOT ISBLANK(CurrentAttendance),
    DIVIDE(
        CurrentAttendance - PriorYearAttendance,
        PriorYearAttendance
    )
)
```

### Median Stay YoY Change

```dax
Median Stay YoY Change =
VAR CurrentTime =
    [Median Total Time in AE]
VAR PriorYearTime =
    CALCULATE(
        [Median Total Time in AE],
        DATEADD(Dim_Date[Date], -1, YEAR)
    )
RETURN
IF(
    NOT ISBLANK(CurrentTime) &&
    NOT ISBLANK(PriorYearTime),
    CurrentTime - PriorYearTime
)
```

### P95 Stay YoY Change

```dax
P95 Stay YoY Change =
VAR CurrentTime =
    [P95 Total Time in AE]
VAR PriorYearTime =
    CALCULATE(
        [P95 Total Time in AE],
        DATEADD(Dim_Date[Date], -1, YEAR)
    )
RETURN
IF(
    NOT ISBLANK(CurrentTime) &&
    NOT ISBLANK(PriorYearTime),
    CurrentTime - PriorYearTime
)
```

### Left Before Seen YoY Change

```dax
Left Before Seen YoY Change =
VAR CurrentRate =
    [Left Before Being Seen Rate]
VAR PriorYearRate =
    CALCULATE(
        [Left Before Being Seen Rate],
        DATEADD(Dim_Date[Date], -1, YEAR)
    )
RETURN
IF(
    NOT ISBLANK(CurrentRate) &&
    NOT ISBLANK(PriorYearRate),
    (CurrentRate - PriorYearRate) * 100
)
```

### Reattendance YoY Change

```dax
Reattendance YoY Change =
VAR CurrentRate =
    [Unplanned Reattendance Rate]
VAR PriorYearRate =
    CALCULATE(
        [Unplanned Reattendance Rate],
        DATEADD(Dim_Date[Date], -1, YEAR)
    )
RETURN
IF(
    NOT ISBLANK(CurrentRate) &&
    NOT ISBLANK(PriorYearRate),
    (CurrentRate - PriorYearRate) * 100
)
```

## 5. Dynamic labels and operational narrative

### Daily Demand Label

```dax
Daily Demand Label =
"Daily demand"
```

### Peak Demand Label

```dax
Peak Demand Label =
VAR PeakValue = [Peak Monthly ECDS Attendances]
RETURN
    IF(
        NOT ISBLANK(PeakValue),
        "Peak: " &
        CONCATENATEX(
            FILTER(
                VALUES(Dim_Date[Year_Month]),
                [Total ECDS Attendances] = PeakValue
            ),
            Dim_Date[Year_Month],
            ", "
        )
    )
```

### Lowest Demand Label

```dax
Lowest Demand Label =
VAR LowestValue = [Lowest Monthly ECDS Attendances]
RETURN
    IF(
        NOT ISBLANK(LowestValue),
        "Lowest: " &
        CONCATENATEX(
            FILTER(
                VALUES(Dim_Date[Year_Month]),
                [Total ECDS Attendances] = LowestValue
            ),
            Dim_Date[Year_Month],
            ", "
        )
    )
```

### Coverage Label

```dax
Coverage Label =
"Compared with MSitAE"
```

### Admission Gap Label

```dax
Admission Gap Label =
"Additional median stay for admitted patients"
```

### Operational Insight

```dax
Operational Insight =
VAR MedianTime = [Median Treatment (Minutes)]
VAR P95Time = [P95 Treatment (Minutes)]
VAR TimeGap = P95Time - MedianTime
RETURN
IF(
    ISBLANK(MedianTime) || ISBLANK(P95Time),
    "Select a reporting month with available data.",
    "The 95th percentile treatment time is "
    & FORMAT(INT(TimeGap / 60), "0")
    & " hrs "
    & FORMAT(MOD(TimeGap, 60), "0")
    & " min longer than the median, highlighting variation in patient waiting times."
)
```

## 6. Provider analysis and national benchmarking

### Provider ECDS Attendances

```dax
Provider ECDS Attendances =
CALCULATE(
    SUM(Fact_EmergencyCare[Clean_Measure_Value]),
    Dim_Measures[MEASURE_ID] = "AEQI011"
)
```

### Provider Left Before Being Seen Rate

```dax
Provider Left Before Being Seen Rate =
VAR LeftBeforeSeen =
    CALCULATE(
        SUM(Fact_EmergencyCare[Clean_Measure_Value]),
        Dim_Measures[MEASURE_ID] = "AEQI021"
    )
RETURN
    DIVIDE(
        LeftBeforeSeen,
        [Provider ECDS Attendances]
    )
```

### Provider Unplanned Reattendance Rate

```dax
Provider Unplanned Reattendance Rate =
VAR Reattendances =
    CALCULATE(
        SUM(Fact_EmergencyCare[Clean_Measure_Value]),
        Dim_Measures[MEASURE_ID] = "AEQI061"
    )
VAR EligibleAttendances =
    CALCULATE(
        SUM(Fact_EmergencyCare[Clean_Measure_Value]),
        Dim_Measures[MEASURE_ID] = "AEQI063"
    )
RETURN
    DIVIDE(Reattendances, EligibleAttendances)
```

### National Leaving Rate Benchmark

```dax
National Leaving Rate Benchmark =
CALCULATE(
    [Left Before Being Seen Rate],
    REMOVEFILTERS(Dim_Organisations)
)
```

### National Reattendance Benchmark

```dax
National Reattendance Benchmark =
CALCULATE(
    [Unplanned Reattendance Rate],
    REMOVEFILTERS(Dim_Organisations)
)
```

### Provider Unplanned Reattendances

```dax
Provider Unplanned Reattendances =
CALCULATE(
    SUM(Fact_EmergencyCare[Clean_Measure_Value]),
    Dim_Measures[MEASURE_ID] = "AEQI061"
)
```

### Provider Eligible Attendances

```dax
Provider Eligible Attendances =
CALCULATE(
    SUM(Fact_EmergencyCare[Clean_Measure_Value]),
    Dim_Measures[MEASURE_ID] = "AEQI063"
)
```

### Selected Provider Reattendance Trend

```dax
Selected Provider Reattendance Trend =
IF(
    HASONEVALUE(Dim_Organisations[ORG_CODE])
        && SELECTEDVALUE(Dim_Organisations[ORG_CODE]) <> "ENG",
    [Provider Unplanned Reattendance Rate],
    BLANK()
)
```

### Patient Experience Insight

```dax
Patient Experience Insight =
VAR ProviderName =
    SELECTEDVALUE(Dim_Organisations[ORG_NAME])
VAR ProviderRate =
    [Provider Unplanned Reattendance Rate]
VAR NationalRate =
    [National Reattendance Benchmark]
VAR Gap =
    (ProviderRate - NationalRate) * 100
RETURN
IF(
    NOT HASONEVALUE(Dim_Organisations[ORG_CODE])
        || SELECTEDVALUE(Dim_Organisations[ORG_CODE]) = "ENG",
    "Select a provider from the table to investigate its reattendance performance.",
    IF(
        ISBLANK(ProviderRate) || ISBLANK(NationalRate),
        "Insufficient data for comparison.",
        ProviderName & " recorded a reattendance rate of "
        & FORMAT(ProviderRate, "0.00%")
        & ", "
        & FORMAT(ABS(Gap), "0.00")
        & " percentage points "
        & SWITCH(
            TRUE(),
            Gap > 0, "above",
            Gap < 0, "below",
            "from"
        )
        & " the national benchmark."
    )
)
```

## 7. Provider performance and stakeholder KPI cards

The following definitions were supplied during dashboard development after the baseline export. The displayed national card results and drill-through example were checked against the report screenshots, but the final model expressions have not been re-exported.

### Provider Median AE Stay

```dax
Provider Median AE Stay =
IF(
    HASONEVALUE(Dim_Date[Year_Month]) &&
    HASONEVALUE(Dim_Organisations[ORG_CODE]),
    CALCULATE(
        SELECTEDVALUE(Fact_EmergencyCare[Clean_Measure_Value]),
        Dim_Measures[MEASURE_ID] = "AEQI051"
    )
)
```

### Provider P95 AE Stay

```dax
Provider P95 AE Stay =
IF(
    HASONEVALUE(Dim_Date[Year_Month]) &&
    HASONEVALUE(Dim_Organisations[ORG_CODE]),
    CALCULATE(
        SELECTEDVALUE(Fact_EmergencyCare[Clean_Measure_Value]),
        Dim_Measures[MEASURE_ID] = "AEQI052"
    )
)
```

### Display Attendances

```dax
Display Attendances =
IF(
    HASONEVALUE(Dim_Organisations[ORG_CODE]),
    [Provider ECDS Attendances],
    CALCULATE([Total ECDS Attendances], REMOVEFILTERS(Dim_Organisations))
)
```

### Display Median AE Stay

```dax
Display Median AE Stay =
IF(
    HASONEVALUE(Dim_Organisations[ORG_CODE]),
    [Provider Median AE Stay],
    CALCULATE([Median Total Time in AE], REMOVEFILTERS(Dim_Organisations))
)
```

### Display P95 AE Stay

```dax
Display P95 AE Stay =
IF(
    HASONEVALUE(Dim_Organisations[ORG_CODE]),
    [Provider P95 AE Stay],
    CALCULATE([P95 Total Time in AE], REMOVEFILTERS(Dim_Organisations))
)
```

### Display Reattendance Rate

```dax
Display Reattendance Rate =
IF(
    HASONEVALUE(Dim_Organisations[ORG_CODE]),
    [Provider Unplanned Reattendance Rate],
    [National Reattendance Benchmark]
)
```

### Provider Attendance YoY

```dax
Provider Attendance YoY =
VAR CurrentValue = [Display Attendances]
VAR PreviousValue =
    CALCULATE([Display Attendances], DATEADD(Dim_Date[Date], -1, YEAR))
RETURN
IF(
    NOT ISBLANK(CurrentValue) && NOT ISBLANK(PreviousValue),
    DIVIDE(CurrentValue - PreviousValue, PreviousValue)
)
```

### Provider Median Stay YoY

```dax
Provider Median Stay YoY =
VAR CurrentValue = [Display Median AE Stay]
VAR PreviousValue =
    CALCULATE([Display Median AE Stay], DATEADD(Dim_Date[Date], -1, YEAR))
RETURN
IF(
    NOT ISBLANK(CurrentValue) && NOT ISBLANK(PreviousValue),
    CurrentValue - PreviousValue
)
```

### Provider P95 Stay YoY

```dax
Provider P95 Stay YoY =
VAR CurrentValue = [Display P95 AE Stay]
VAR PreviousValue =
    CALCULATE([Display P95 AE Stay], DATEADD(Dim_Date[Date], -1, YEAR))
RETURN
IF(
    NOT ISBLANK(CurrentValue) && NOT ISBLANK(PreviousValue),
    CurrentValue - PreviousValue
)
```

### Provider Reattendance YoY

```dax
Provider Reattendance YoY =
VAR CurrentValue = [Display Reattendance Rate]
VAR PreviousValue =
    CALCULATE([Display Reattendance Rate], DATEADD(Dim_Date[Date], -1, YEAR))
RETURN
IF(
    NOT ISBLANK(CurrentValue) && NOT ISBLANK(PreviousValue),
    (CurrentValue - PreviousValue) * 100
)
```

### Selected Provider Name

```dax
Selected Provider Name =
SELECTEDVALUE(
    Dim_Organisations[ORG_NAME],
    "Select a healthcare provider"
)
```

### KPI display and scope

The provider selection is intended to be single-select. When no individual provider is selected, the display measures use published England results, not a sum or average of provider percentiles. With more than one organisation in context, they also return England results; multi-provider selections should therefore not be presented as selected-provider aggregates. The reporting month remains in context. The provider comparison page excludes `ENG` from provider charts. Provider-only measures depend on appropriate organisation filtering and should not be interpreted as national totals. Missing or suppressed provider results remain blank.

| KPI | Reference label unit | England, September 2026 | YoY |
|---|---|---:|---:|
| ECDS attendances | Percentage | 2.35M | +6.91% |
| Median A&E stay | Minutes | 167 | +3 |
| P95 A&E stay | Minutes | 891 | -6 |
| Unplanned reattendance | Percentage points | 10.12% | +0.74 |

## 8. Interactive field parameter and visual behaviour

The waiting-time chart uses this field parameter (separate from the measure export):

```dax
Waiting Time Metric = {
    ("Median Assessment (Minutes)", NAMEOF('KPI_Measures'[Median Assessment (Minutes)]), 0),
    ("P95 Assessment (Minutes)", NAMEOF('KPI_Measures'[P95 Assessment (Minutes)]), 1),
    ("Median Treatment (Minutes)", NAMEOF('KPI_Measures'[Median Treatment (Minutes)]), 2),
    ("P95 Treatment (Minutes)", NAMEOF('KPI_Measures'[P95 Treatment (Minutes)]), 3)
}
```

The waiting-time metric slicer supports multi-selection. Historical charts retain the full reporting period where configured. The patient experience table drives a dynamic narrative and selected-provider trend; national benchmarks remove organisation filters. The provider performance page is designed so the provider slicer filters KPI cards but does not filter the two comparison charts. Drill-through uses `Dim_Organisations[ORG_NAME]` with Keep all filters off, preserving historical months for the selected provider. The Countess of Chester example confirmed this navigation in the report screenshots. Organisation names may not always be unique, so a code-based drill-through is a potential future improvement.

### Validation examples: September 2026

| Indicator | Result |
|---|---:|
| Median initial assessment | 8 minutes |
| P95 initial assessment | 56 minutes |
| Median treatment | 66 minutes |
| P95 treatment | 363 minutes |
| Treatment gap | 297 minutes |
| Median admitted stay | 240 minutes |
| Median non-admitted stay | 155 minutes |
| Admission gap | 85 minutes |
| UCLH unplanned reattendance | 6,830 / 18,570 = 36.78% |
| Selly Oak unplanned reattendance | 520 / 2,420 = 21.49% |

## Documentation status

Baseline formulas and subsequent development definitions documented. A fresh final-model export, source reconciliation and full interaction testing are outside the evidence available for this document. See [data quality validation](Data-Quality-Validation.md) and [analytical findings](Business-Questions-and-Findings.md) for the wider evidence and limitations.
