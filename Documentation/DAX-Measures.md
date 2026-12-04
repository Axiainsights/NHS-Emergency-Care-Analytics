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
