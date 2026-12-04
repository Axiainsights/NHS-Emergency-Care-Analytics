# DAX Measures and Calculations

## Overview

DAX measures were developed in Power BI to evaluate
emergency care demand, service efficiency, waiting
times and patient experience.

The measures are organised within the KPI_Measures
table to maintain a structured analytical model.

## 1. Attendance and Demand Analysis

### ECDS Coverage Rate

```dax
ECDS Coverage Rate =
DIVIDE(
    [Total ECDS Attendances],
    [Total MSitAE Attendances]
)
```

Purpose: Compares reported ECDS attendance volumes
with MSitAE attendance volumes.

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

Purpose: Calculates average daily emergency care
attendance while accounting for differences in
the number of days within reporting months.
## 2. Waiting Times and Patient Flow

The following measures were developed to evaluate
patient waiting times and operational performance:

- Median initial assessment time
- 95th percentile initial assessment time
- Median treatment time
- 95th percentile treatment time
- Median total time in A&E
- Admitted and non-admitted patient stay
- Admission stay gap

Numeric measures in minutes were used for trend
analysis, while formatted measures were used for
KPI cards to improve readability.

## 3. Interactive Field Parameter

A field parameter was created to allow users to
dynamically select and compare waiting-time metrics
within a single line chart.

```dax
Waiting Time Metric = {
    ("Median Assessment (Minutes)",
    NAMEOF('KPI_Measures'[Median Assessment (Minutes)]), 0),

    ("P95 Assessment (Minutes)",
    NAMEOF('KPI_Measures'[P95 Assessment (Minutes)]), 1),

    ("Median Treatment (Minutes)",
    NAMEOF('KPI_Measures'[Median Treatment (Minutes)]), 2),

    ("P95 Treatment (Minutes)",
    NAMEOF('KPI_Measures'[P95 Treatment (Minutes)]), 3)
}
```

A multi-select button slicer was implemented to
allow users to compare multiple metrics without
creating separate charts.

## 4. Dynamic Operational Insight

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

This measure generates a dynamic narrative based
on the selected reporting month, translating
numerical results into meaningful operational insights.

### Validation: September 2026

| Metric | Result |
|---|---:|
| Median initial assessment time | 8 minutes |
| P95 initial assessment time | 56 minutes |
| Median treatment time | 66 minutes |
| P95 treatment time | 363 minutes |
| Treatment time gap | 297 minutes |
| Median admitted stay | 240 minutes |
| Median non-admitted stay | 155 minutes |
| Admission stay gap | 85 minutes |

## 5. Visual Interactions

Visual interactions were configured to allow
monthly KPI reporting while retaining the full
historical period within the waiting-time trend chart.

This supports both monthly performance monitoring
and historical trend analysis.
## Technical Features

- Explicit DAX measures
- Filter context management
- Safe division using DIVIDE
- Time intelligence calculations
- Dynamic operational insights
- Interactive field parameters
- Year-on-year and month-on-month comparisons

## Documentation Status

In progress. Additional measures and validation
evidence will be documented as development continues.
