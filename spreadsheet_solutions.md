# Spreadsheet Proficiency Solutions

## Question 1: Populate 'ticket_created_at' column in feedbacks table

### Solution Approach:
Use **VLOOKUP** or **INDEX-MATCH** to lookup the corresponding created_at value from the ticket table.

### Steps:

1. **In Excel/Google Sheets:**
   - Assume `ticket` data is in Sheet1 (columns: ticket_id, created_at, closed_at, outlet_id, cms_id)
   - Assume `feedbacks` data is in Sheet2 (columns: cms_id, feedback_at, feedback_rating, ticket_created_at)

2. **In Sheet2, cell D2 (ticket_created_at column):**
   ```
   =VLOOKUP(A2, Sheet1!E:B, 2, FALSE)
   ```
   
   **OR using INDEX-MATCH (more flexible):**
   ```
   =INDEX(Sheet1!B:B, MATCH(A2, Sheet1!E:E, 0))
   ```

3. **Drag the formula down** for all rows in the feedbacks table

### Explanation:
- `VLOOKUP(A2, Sheet1!E:B, 2, FALSE)`: 
  - Looks up value in A2 (cms_id)
  - Searches in Sheet1 columns E to B (cms_id and created_at)
  - Returns value from 2nd column (created_at)
  - FALSE ensures exact match

---

## Question 2a: Outlet-wise count of tickets created AND closed in the same day

### Formula Approach:

1. **Create a helper column in ticket sheet** (Column F) to check if same day:
   ```
   =IF(INT(B2)=INT(C2), 1, 0)
   ```
   This checks if the date part of created_at equals closed_at

2. **Create a summary table** with outlet_ids and use SUMIFS:
   ```
   =SUMIFS(Sheet1!F:F, Sheet1!D:D, A2, Sheet1!F:F, 1)
   ```

### Alternative using COUNTIFS:
```
=COUNTIFS(Sheet1!D:D, A2, Sheet1!B:B, ">0", Sheet1!C:C, ">0") - SUMPRODUCT((Sheet1!D:D=A2)*(INT(Sheet1!B:B)<>INT(Sheet1!C:C)))
```

### Better approach using SUMPRODUCT:
```
=SUMPRODUCT((Sheet1!D:D=A2)*(INT(Sheet1!B:B)=INT(Sheet1!C:C))*(Sheet1!C:C<>""))
```

---

## Question 2b: Outlet-wise count of tickets created AND closed in same hour of the same day

### Formula:

1. **Create helper column** to extract date+hour:
   ```
   =TEXT(B2, "YYYY-MM-DD HH")
   ```

2. **Or use direct SUMPRODUCT:**
   ```
   =SUMPRODUCT((Sheet1!D:D=A2)*(INT(Sheet1!B:B)=INT(Sheet1!C:C))*(HOUR(Sheet1!B:B)=HOUR(Sheet1!C:C))*(Sheet1!C:C<>""))
   ```

### Explanation:
- `INT(Sheet1!B:B)=INT(Sheet1!C:C)` - Checks same day
- `HOUR(Sheet1!B:B)=HOUR(Sheet1!C:C)` - Checks same hour
- `Sheet1!C:C<>""` - Ensures ticket is closed (has closed_at value)
- `Sheet1!D:D=A2` - Filters by outlet_id

---

## Summary Table Example:

| Outlet ID | Same Day Count | Same Hour Count |
|-----------|----------------|-----------------|
| wrqy-juv-978 | (formula) | (formula) |
| 8woh-k3u-23b | (formula) | (formula) |

---

## Notes:
- Ensure date-time values are properly formatted
- Handle blank/null values in closed_at column
- Test formulas with sample data first
- For large datasets, consider using Pivot Tables with calculated fields