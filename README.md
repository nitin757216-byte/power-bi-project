# Power BI Project — Hostel Mess Live Dashboard

An interactive, GitHub Pages-ready dashboard for the hostel mess sample data. It reads the CSV files in `data/` every time the page loads or the **Refresh data** button is pressed, so replacing the CSVs updates the view without rebuilding the page.

## Live dashboard

Open `index.html` through a local web server (for example, VS Code Live Server) or enable GitHub Pages for the repository root. A web server is needed because browsers block `fetch()` from local `file://` pages.

## Included views

- Total servings, unique students, attendance scans, and active roster KPIs
- Meal-type and course charts
- Date, meal, and course filters
- Student meal usage table

## Power BI model

Import the four CSV files into Power BI Desktop:

1. **Get data → Text/CSV** for each file in `data/`.
2. Set `attendance[service_date]` to Date and `attendance[scanned_at]` to Date/Time.
3. Create relationships: `students[student_id]` → `attendance[student_id]`; `students[student_id]` → `student_meal_summary[student_id]`.
4. Use `daily_meal_summary` for daily serving totals and `attendance` for interactive scan-level filtering.
5. Publish the report to Power BI Service when a signed-in workspace is available.

The live web dashboard is included because Power BI Desktop was not installed in the build environment; the CSV layout is intentionally kept Power BI-compatible.

## SQL version

The `sql/` folder contains a SQL Server schema and the queries used by the dashboard. In SQL Server Management Studio, run `sql/schema.sql`, load the CSV rows into the four tables, then run `sql/dashboard_queries.sql`. In Power BI, choose **Get data → SQL Server**, select the database, and use these tables or queries for the report.
