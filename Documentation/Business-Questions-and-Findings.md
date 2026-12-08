# Business Questions and Analytical Findings

## Project Objective

Analyse emergency care demand, waiting times, patient flow and patient experience using NHS England emergency care data to support evidence-based healthcare decision-making.

**Reporting period:** September 2024 to September 2026 (25 months).

## 1. Executive Overview

### Business questions

- What is the current level of emergency care demand?
- How has performance changed year-on-year?
- How long are patients spending in A&E?
- Are patient experience indicators improving?

### Key findings: September 2026 (England)

| Indicator | Result | Year-on-year change |
|---|---:|---:|
| ECDS attendances | 2.35 million | +6.91% |
| Median A&E stay | 167 minutes (2 hrs 47 min) | +3 min |
| P95 A&E stay | 891 minutes (14 hrs 51 min) | -6 min |
| Left before being seen | 5.76% | +0.91 pp |
| Unplanned reattendance | 10.12% | +0.74 pp |

Demand increased while patient experience indicators worsened. Median and P95 stay moved in different directions, highlighting why both typical and upper-tail performance should be monitored.

## 2. Demand and Attendance Analysis

### Business questions

- When is emergency care demand highest?
- Are there seasonal attendance patterns?
- How has attendance changed over time?
- How does ECDS reporting compare with MSitAE?

### Key findings

- 55.67 million ECDS attendances across the reporting period.
- Average daily attendance: 73,250.
- Highest monthly attendance: July 2026, approximately 2.39 million.
- Lowest monthly attendance: February 2025, approximately 1.97 million.
- June recorded the highest average daily attendance by calendar month, at 76,600.
- Overall ECDS coverage relative to MSitAE attendance: 95.29%.

### Operational implications

Use demand patterns to inform workforce planning, resource allocation and service capacity. Average daily attendance accounts for differences in calendar month length. Seasonal patterns should be interpreted cautiously given the short observation period.

## 3. Waiting Times and Patient Flow

### Business questions

- How quickly are patients initially assessed and treated?
- How much variation exists in waiting times?
- Do admitted patients spend longer in A&E?
- How have waiting times changed over time?

### Key findings: September 2026 (England)

| Indicator | Result |
|---|---:|
| Median initial assessment | 8 minutes |
| P95 initial assessment | 56 minutes |
| Median treatment | 66 minutes |
| P95 treatment | 363 minutes |
| Median admitted stay | 240 minutes |
| Median non-admitted stay | 155 minutes |

Median admitted stay exceeded non-admitted stay by 85 minutes. P95 treatment time exceeded the median by 297 minutes, indicating substantial variation.

### Operational implications

Investigate prolonged waits and admission-related delays alongside staffing, bed availability and local patient flow information. The data do not establish the causes of these differences.

## 4. Patient Experience and Reattendance

### Business questions

- How do leaving-before-being-seen and reattendance rates compare with England benchmarks?
- Which reporting providers have elevated reattendance rates?
- How has selected-provider performance changed over time?

### Key findings: September 2026

| Provider example | Eligible attendances | Unplanned returns | Rate | Gap above England |
|---|---:|---:|---:|---:|
| University College London Hospitals NHS Foundation Trust | 18,570 | 6,830 | 36.78% | 26.66 pp |
| Selly Oak Health Centre | 2,420 | 520 | 21.49% | 11.37 pp |

England reattendance was 10.12%. The example provider rates reconcile to the numerator divided by the eligible denominator, rounded to two decimal places. The dynamic insight and historical trend respond to provider selection while retaining the national benchmark. Selly Oak has missing earlier observations in the displayed history; these are not zero rates.

![Patient experience dashboard](Dashboard-Screenshots/Patient%20Experience%20and%20Reattendance.png)

### Operational implications

Investigate elevated rates in the context of reporting coverage, service type, case mix, coding and local pathways rather than treating a high rate as evidence of poor care. Monitor leaving-before-being-seen alongside waiting times and demand.

## 5. Emergency Care Provider Performance

### Business questions

- Does higher attendance necessarily correspond to longer median stays?
- Which reporting providers have the longest P95 A&E stays?
- How does a selected provider's performance change year-on-year?

### Key findings

The September 2026 scatter plot shows substantial variation in median A&E stay at similar attendance volumes. The chart is descriptive and does not establish a causal relationship.

Countess of Chester Hospital NHS Foundation Trust had the highest P95 stay among the displayed reporting providers (1,943 minutes rounded, about 32 hours 23 minutes). Blackpool Teaching Hospitals NHS Foundation Trust and East Cheshire NHS Trust were also among the highest displayed providers.

The default KPI cards display England results (see Section 1), and are designed to switch to individual provider results when one provider is selected. The two comparison charts are intended to retain the wider provider population.

![Provider performance dashboard](Dashboard-Screenshots/Provider%20Performance.png)

### Operational implications

Prioritise review of prolonged stays and patient flow with local operational teams. Use both median and P95 measures, and consider reporting coverage and service characteristics when comparing providers.

## 6. Provider Detailed Analysis: Drill-through

### Business questions

- How has a selected provider performed across the reporting period?
- How do typical and prolonged stays differ over time?
- How does the provider compare with the corresponding monthly England reattendance benchmark?

### Case study: Countess of Chester Hospital NHS Foundation Trust

| Indicator | September 2025 | September 2026 |
|---|---:|---:|
| ECDS attendances | 7,750 | 8,675 |
| Median A&E stay (minutes) | 218 | 221 |
| P95 A&E stay (minutes, rounded) | 1,662 | 1,943 |
| Left before being seen | 5.81% | 7.78% |
| Unplanned reattendance | 8.60% | 11.11% |

In September 2026, provider reattendance was 0.99 percentage points above England (10.12%). Provider P95 was approximately 1,052 minutes above England (891 minutes). These differences warrant local investigation rather than causal or quality-of-care conclusions.

The drill-through page provides a monthly performance matrix, historical stay trends and provider-versus-national reattendance trends. Navigation was demonstrated using the provider ranking chart.

![Provider detailed analysis](Dashboard-Screenshots/Provider%20Detailed%20Analysis.png)

## 7. Recommendations for Stakeholders

| Area | Proposed action | Monitoring indicators |
|---|---|---|
| Capacity planning | Review staffing and resources against monthly and daily demand | Attendances; average daily demand |
| Patient flow | Investigate admission delays and upper-tail stays | Median and P95 stay; admission gap |
| Patient experience | Review leaving-before-being-seen trends and local pathways | Leaving-before-being-seen rate |
| Reattendance | Investigate high or rising rates with local reporting and clinical teams | Eligible attendances; reattendance rate |
| Data governance | Monitor suppression, coverage and organisation identifiers | Suppression; coverage; unmatched codes |

## Analytical limitations

- Aggregate data cannot establish individual patient outcomes or causal relationships.
- Monthly totals are influenced by calendar month length.
- Provider comparisons are not risk-adjusted and require consideration of reporting coverage, service characteristics, denominator size and patient case mix.
- National medians and percentiles are taken from published England records, not averaged across providers. National counts must not be added to provider counts.
- Suppressed values are unavailable rather than genuine zeros. Missing months do not imply zero performance.
- ECDS/MSitAE coverage is a count comparison, not proof of complete reporting for every provider.
- Organisation code R6H remains unidentified and the NR318 name assignment requires verification, as documented in the cleaning notes.
- Findings are based on the project documentation and displayed report results. Full final-model reconciliation to the original datasets has not been independently repeated for this document.

## Documentation status

Dashboard findings and recommendations documented. Proposed operational actions require local investigation and validation before implementation.
