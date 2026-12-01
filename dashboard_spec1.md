# Part D — Dashboard Specification

**Project:** Blinkit Delivery SLA Diagnostic (simulated exercise data)  
**Audience:** Regional Operations Director and Mumbai/Bengaluru operations leads  
**Review timeline:** Proposed review on **4 December 2026**; weekly follow-up thereafter  
**KPI:** Sub-10-Minute Compliance = delivered orders with `delivery_minutes <= 10` ÷ all delivered orders × 100. Exactly 10 minutes counts as compliant. Target: **80%**.

## Data sources
All paths are relative to the project root:
- `daily_compliance.csv` — daily date, delivered-order count and compliance.
- `cluster_band_cells.csv` — 24 cluster × hour-band cells, including city, `cell_label`, `compliance_pct`, delivered orders, within-SLA orders and average minutes.
- `category_compliance.csv` — five categories and compliance.
- `kpi_summary.csv` — overall, first-seven-days and last-seven-days compliance.

## Worksheet specifications

### W1 — Daily Trend
- **Data source:** `daily_compliance.csv`
- **Columns shelf:** `order_date` (continuous DAY, ascending).
- **Rows shelf:** `compliance_pct` (continuous measure).
- **Marks:** Line; Color = single neutral blue; Detail = `order_date`; Tooltip = `order_date`, `compliance_pct`, `delivered_orders`; show circle markers if available; no mark labels to avoid crowding.
- **Filters/sort:** No data filter; sort `order_date` ascending; date range is 5 Oct–1 Nov 2026.
- **Reference:** Horizontal reference line at 80%, labelled “80% target”.
- **Point annotation:** Attach to the minimum point, 31 Oct 2026 (72.86%). Exact text: **“Lowest daily compliance: 72.86% on 31 Oct 2026 (199 delivered orders).”**
- **Area annotation:** Shade/annotate the final seven dates, 26 Oct–1 Nov 2026. Exact text: **“Final 7 days: 76.14% compliance, below the first 7 days (80.97%) and the 80% target.”**
- **Displayed values:** First day, 5 Oct 2026 = **76.50%**; last day, 1 Nov 2026 = **73.91%**; lowest day, 31 Oct 2026 = **72.86%**. First-seven-day aggregate = 80.97%; last-seven-day aggregate = 76.14%.

### W2 — Cluster-Band Cells
- **Data source:** `cluster_band_cells.csv`
- **Columns shelf:** `compliance_pct` (continuous measure).
- **Rows shelf:** `cell_label` (dimension).
- **Marks:** Bar; Color = calculated highlight group: “Bottleneck” for Whitefield - Lunch, Andheri - Evening and Koramangala - Evening; “Other cells” for all remaining labels. Set Bottleneck to one highlight color (orange) and Other cells to grey. Label = `compliance_pct`, displayed as percentage with two decimals. Tooltip = `city`, `cluster`, `band`, `delivered_orders`, `within_sla_orders`, `avg_minutes`, `compliance_pct`.
- **Filters/sort:** City quick filter visible on dashboard and applied to W2 only. Sort `cell_label` by `compliance_pct` ascending. Do not apply any other filter by default.
- **Annotation:** Add a text annotation to the three highlighted bars or a nearby dashboard text note. Exact text: **“Three lowest cells: Whitefield - Lunch 42.63%; Andheri - Evening 48.49%; Koramangala - Evening 59.54%.”**
- **Displayed highlighted values:** Whitefield - Lunch **42.63%** (251 delivered); Andheri - Evening **48.49%** (332 delivered); Koramangala - Evening **59.54%** (304 delivered).

### W3 — Worst N
- **Data source:** `cluster_band_cells.csv` (same source as W2).
- **Parameter:** `N` named **Worst N**; data type Integer; current value **3**; allowable values Range; minimum **3**, maximum **7**, step size **1**.
- **Columns shelf:** `compliance_pct` (continuous measure).
- **Rows shelf:** `cell_label` (dimension).
- **Marks:** Bar; Color = one consistent highlight color; Label = `compliance_pct` formatted as percentage with two decimals; Tooltip = `cell_label`, `city`, `delivered_orders`, `compliance_pct`.
- **Filter:** Use a Top-and-Bottom filter on `cell_label`, Bottom **[Worst N]** by `MIN(compliance_pct)` (each cell has one row). Show the parameter control. Do not add the dashboard City filter to W3.
- **Sort:** `compliance_pct` ascending.
- **Annotation:** Exact text: **“Worst N ranks the lowest-compliance cluster × hour-band cells across the full dataset; the city quick filter does not apply to this view.”**
- **Displayed values:** At N=3: Whitefield - Lunch **42.63%**, Andheri - Evening **48.49%**, Koramangala - Evening **59.54%**. At N=5, add Powai - Evening **74.26%** and Powai - Lunch **77.87%**.
- **Click interaction result:** A dashboard Filter Action from W2 to W3 uses `cell_label` as the selected field. Clicking the Whitefield - Lunch bar in W2 filters W3 to the single matching cell: **Whitefield - Lunch, 42.63%**. Clearing the selection restores the Worst N parameter view.

### W4 — Category
- **Data source:** `category_compliance.csv`
- **Columns shelf:** `compliance_pct` (continuous measure).
- **Rows shelf:** `category` (dimension).
- **Marks:** Bar; Color = Fruits & Vegetables in orange, all other categories grey; Label = `compliance_pct` formatted as percentage with two decimals; Tooltip = `category`, `compliance_pct`, `delivered_orders`.
- **Filters/sort:** No city filter; sort ascending by `compliance_pct`.
- **Reference:** Horizontal reference line at 80%, labelled “80% target”.
- **Annotation:** Exact text: **“Fruits & Vegetables is the only category below the 80% target: 62.40%.”**
- **Displayed values:** Fruits & Vegetables **62.40%**; Household **81.63%**; Snacks & Beverages **83.56%**; Personal Care **84.57%**; Dairy & Bread **84.74%**.

### W5 — Big Numbers
- **Data source:** `kpi_summary.csv`
- **Worksheet/view:** One KPI strip with three text-mark tiles (or three separate text worksheets if the authoring layout requires separate sheets).
- **Columns shelf:** None.
- **Rows shelf:** None.
- **Marks:** Text; place the relevant KPI measure on Text; enlarge font (approximately 28–36 pt), bold; display percentage with two decimals; use distinct captions “Overall”, “First 7 days” and “Last 7 days”. Keep a consistent neutral color.
- **Filters/sort:** No filters; no sort.
- **Annotation:** No mark annotation. Tile captions are the labels.
- **Displayed values:** Overall **79.01%**; first 7 days **80.97%**; last 7 days **76.14%**. Overall is **0.99 percentage points below** the 80% target.

## Dashboard assembly and interactivity
- **Dashboard name/title:** “Blinkit Delivery SLA Diagnostic | 5 Oct–1 Nov 2026”.
- **Fixed size:** **1200 × 768 px**.
- **Title text box:** Use the dashboard title above, with subtitle: “Delivered-only orders; on-time means delivery_minutes <= 10; target = 80%.”
- **Layout order:** Top row — W5 Big Numbers (three KPI tiles). Middle — W1 Daily Trend (left, wider) and W4 Category (right). Bottom — W2 Cluster-Band Cells (left, wider) and W3 Worst N (right).
- **City filter:** Show a single-select or multi-select City filter on the dashboard; apply it to **W2 only**.
- **Explicit exclusions:** City filter cannot reach W1 (daily trend is not city-segmented in this specification), W3 (it must rank the lowest N across the full dataset and must still show N bars), W4 (category view is not city-segmented here), or W5 (the KPI summary is overall/time-window summary). W3 is deliberately excluded so the city filter does not reduce the pool before the lowest-N ranking.
- **Click-to-filter:** Add a dashboard Filter Action with source sheet W2 and target sheet W3; run action on Select; clearing selection = Show all values; selected field mapping = `cell_label` to `cell_label`. This makes a W2 bar click filter W3 to the selected cell.
- **Parameter control:** Show the Worst N parameter control beside W3.
- **Dashboard status:** This is the complete build specification and recorded values. The Tableau dashboard itself must still be authored and checked in Tableau Public; this document does not claim it has already been built or published.

## Five-point data story (text specification)
1. **Caption:** “79.01% overall compliance missed the 80% target.”  
   **View:** W5 Big Numbers. **Annotation:** “Overall compliance is 0.99 percentage points below target.”
2. **Caption:** “The final 7 days fell to 76.14%, from 80.97% in the first 7 days.”  
   **View:** W1 Daily Trend. **Annotation:** “Final 7 days: 76.14%; first 7 days: 80.97%.”
3. **Caption:** “Whitefield - Lunch recorded the lowest cell result at 42.63%.”  
   **View:** W2 Cluster-Band Cells. **Annotation:** “Whitefield - Lunch: 42.63% (251 delivered orders).”
4. **Caption:** “Three bottleneck cells ranged from 42.63% to 59.54%.”  
   **View:** W3 Worst N at N=3. **Annotation:** “The three lowest cells are Whitefield - Lunch, Andheri - Evening and Koramangala - Evening.”
5. **Caption:** “Fruits & Vegetables was 17.60 percentage points below the 80% target.”  
   **View:** W4 Category. **Annotation:** “Fruits & Vegetables: 62.40%; cause unknown from the supplied data.”
