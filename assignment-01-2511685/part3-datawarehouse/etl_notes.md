## ETL Decisions

### Decision 1 : Standardizing Category Casing
Problem: The category column in the raw data had inconsistent casing such as "electronics", "Electronics", and "ELECTRONICS". This would lead to incorrect grouping and duplicate categories in analysis.
Resolution: All category values were transformed into a consistent format (proper case, e.g., "Electronics") before loading into the dim_product table.

### Decision 2 : Handling Missing Store City Values
Problem: Some records had NULL or blank values in the store_city column, which could cause issues in grouping and reporting by location.
Resolution: Missing store_city values were replaced with "Unknown" to ensure completeness and avoid NULL-related issues in analysis.

### Decision 3 : Deriving Sales Amount
Problem: The raw dataset did not contain a total sales value, only units_sold and unit_price were available.
Resolution: A new column sales_amount was created by calculating units_sold * unit_price during the transformation step, ensuring efficient aggregation in the fact table.