# PostgreSQL Data Quality Investigation

Investigation and resolution of inconsistent SQL aggregation results
caused by non-standardized country names.

This project demonstrates a practical database troubleshooting workflow,
from reproducing a reported issue and identifying its root cause to
implementing a solution, validating results and documenting the resolution
through GitHub Issues.

## 1. Project Overview

| Category | Details |
|---|---|
| Database | PostgreSQL |
| Domain | Data Quality and Database Troubleshooting |
| Language | SQL |
| Issue Tracking | GitHub Issues |
| Resolution Status | Resolved and Tested |
| Implementation | [country_normalization.sql](./country_normalization.sql) |

## 2. Problem Statement

During data aggregation, logically identical country names were
being treated as separate categories due to inconsistent capitalization
and surrounding whitespace.

This resulted in inaccurate country-level summaries and reduced the
reliability of analytical reports.

### Example of inconsistent records

| Original Value | Expected Category |
|---|---|
| `Germany` | Germany |
| `GERMANY` | Germany |
| `germany` | Germany |
| ` Germany ` | Germany |

*The values above are illustrative examples.*

## 3. Investigation and Root Cause Analysis

The investigation focused on identifying why equivalent country
names produced separate aggregation groups.

The following steps were performed:

- Reproduced the inconsistent aggregation behaviour.
- Examined variations in country names.
- Investigated capitalization and surrounding whitespace.
- Compared raw and normalized aggregation results.
- Verified that equivalent values were grouped consistently.

The root cause was the absence of standardized text formatting before
performing SQL aggregation.

## 4. Solution Implementation

Applied PostgreSQL string functions to normalize country names
before aggregation.

| Function | Purpose |
|---|---|
| `LOWER()` | Standardizes capitalization |
| `TRIM()` | Removes surrounding spaces |
| `GROUP BY` | Groups equivalent normalized values |
| `COUNT()` | Calculates the number of records per group |

### Example SQL logic

```sql
SELECT
    LOWER(TRIM(country)) AS normalized_country,
    COUNT(*) AS total_records
FROM source_table
GROUP BY LOWER(TRIM(country))
ORDER BY total_records DESC;
```

*This example illustrates the normalization logic. Refer to the
implementation file for the actual SQL script.*

The solution preserves the original source data by applying
normalization during query execution.

**[View complete SQL implementation](./country_normalization.sql)**

## 5. Testing and Validation

The solution was tested by comparing aggregation results before
and after normalization.

| Validation Criteria | Result |
|---|---|
| Inconsistent aggregation reproduced | Passed |
| Capitalization differences handled | Passed |
| Surrounding spaces handled | Passed |
| Equivalent country names grouped correctly | Passed |
| Original source data preserved | Passed |
| Resolution documented | Completed |

## 6. Issue Resolution Workflow

```mermaid
flowchart TD
    A[Identify Data Inconsistency] --> B[Reproduce SQL Issue]
    B --> C[Investigate Root Cause]
    C --> D[Implement Data Normalization]
    D --> E[Execute Validation Queries]
    E --> F{Results Correct?}
    F -->|No| C
    F -->|Yes| G[Document Resolution]
    G --> H[Close GitHub Issue]
```

The investigation and resolution were documented using GitHub Issues,
including the identified problem, root cause, implemented solution
and validation results.

[View Closed GitHub Issues](https://github.com/MdAbdulMuktadir/Data-Analysis-SQL/issues?q=is%3Aissue%20is%3Aclosed)

## 7. Technical Skills Demonstrated

- PostgreSQL
- SQL Query Development
- Data Quality Assessment
- Database Troubleshooting
- Root Cause Analysis (RCA)
- Data Cleaning and Normalization
- Aggregate Functions
- Issue Reproduction and Resolution
- SQL Testing and Result Validation
- GitHub Issue Management
- Technical Documentation

## 8. Practical Applications

Similar data quality issues can affect:

- Customer and geographical reporting
- Telecommunications and billing data
- Business intelligence dashboards
- Transaction reconciliation
- Data integration and migration
- Application-generated database records

Consistent data normalization helps improve reporting accuracy
and prevents misleading aggregation results.

## 9. Limitations and Future Improvements

The current implementation addresses capitalization and surrounding
spaces. Further improvements could include:

- Handling NULL and empty values.
- Detecting spelling variations and abbreviations.
- Mapping country names to standardized ISO country codes.
- Introducing automated data quality checks.
- Developing reusable SQL validation functions.
- Adding regression tests for recurring data inconsistencies.

### Query Execution Results

The screenshot below demonstrates the PostgreSQL aggregation
results before and after applying TRIM() and LOWER().

![PostgreSQL country normalization results](./country_normalization_result.png)

| Validation Metric | Before | After |
|---|---:|---:|
| Distinct country groups | 8 | 2 |
| Total records | 8 | 8 |
| Bangladesh records after normalization | — | 4 |
| Germany records after normalization | — | 4 |

The solution successfully consolidates inconsistent country
names while preserving all original records.

## Author

**Md Abdul Muktadir**

- [GitHub](https://github.com/MdAbdulMuktadir)
- [LinkedIn](https://www.linkedin.com/in/muktadir-1208002)
- [Back to SQL Portfolio](../README.md)
