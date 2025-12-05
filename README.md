#  USA Accidents — SQL Data Engineering Project

This project analyzes **7.7 million road accidents in the United States** using SQL and a structured **Data Engineering** workflow.  
The goal is to explore the data, detect patterns, evaluate weather impact, understand severity distribution, and ensure data quality using robust validation rules.

This project demonstrates skills in:  
✔ SQL Analytics  
✔ Data Cleaning & Quality Checks  
✔ Data Modeling  
✔ Query Optimization  
✔ Exploratory Data Analysis (EDA)  
✔ Reporting & Documentation

---

##  Project Structure

accidents_usa_sql_project/
│
├── data/
│ └── accidents_usa_sample.csv
│
├── sql/
│ ├── 01_schema.sql
│ ├── 02_top_states.sql
│ ├── 03_top_cities.sql
│ ├── 04_severity_analysis.sql
│ ├── 05_time_analysis.sql
│ ├── 06_weather_analysis.sql
│ ├── 07_quality_checks.sql
│ └── 08_bonus_queries.sql
│
├── notebooks/
│ └── exploration.ipynb
│
└── diagrams/
└── accidents_usa.png


---

##  Dataset Overview

The dataset contains **7,728,394 accident records** across the US from multiple years.  
It includes:

-  **Location**: State, City, Latitude/Longitude
-  **Time**: Start/End timestamps
-  **Weather Conditions**
-  Temperature, Humidity, Visibility
-  **Severity Level** (1–4)

This dataset is widely used for real-world analytics and machine learning studies.

---

##  Key Insights & SQL Analyses

###  Top 10 States with the Most Accidents**
(See `sql/02_top_states.sql`)  
→ **California** leads with over **1.7M accidents**, followed by Florida and Texas.

---

###  Most Accident-Prone Cities
(See `sql/03_top_cities.sql`)  
→ **Miami** ranks #1 with 186k+ accidents, followed by Houston and Los Angeles.

---

###  Severity Level Distribution
(See `sql/04_severity_analysis.sql`)
- Severity **2** dominates → ~80% of all cases
- Severe accidents (3–4) represent a smaller but critical share

---

###  Accidents by Time of Day
(See `sql/05_time_analysis.sql`)  
Peak hours:
- **7–9 AM**
- **4–7 PM**  
  Typical rush-hour patterns.

---

###  Weather Impact Analysis
(See `sql/06_weather_analysis.sql`)

Most frequent weather conditions:
- Fair
- Cloudy
- Mostly Cloudy

Risk-enhancing conditions:
-  Light Rain
-  Fog

##  Database Schema (ER Diagram)

This project uses a single, denormalized `accidents` table containing weather, location, and time information for over 7.7M accident records.

The schema below illustrates all fields used in the SQL exploration and analytical queries:

![Accidents Schema](./diagrams/accidents_usa.png)

### Key Points
- `id` is the unique identifier for each record
- Coordinates (`latitude`, `longitude`) allow geospatial grouping
- Weather attributes support severity correlation analysis
- Timestamps are stored as text in SQLite but convertible to DATETIME


---

##  Data Quality Validation

All checks are implemented in `sql/07_quality_checks.sql`.

### ✔ Missing Data Detection
Checks NULL or empty values in:
- state
- city
- start_time / end_time
- weather_condition

### ✔ Weather Missingness
→ **173,459 rows** have no weather information.

### ✔ Outlier Identification
- Invalid latitude/longitude
- Temperature outside realistic ranges

### ✔ Duplicate Detection
Accidents with same:
- state
- city
- timestamp
- coordinates

### ✔ Timestamp Validation
Detects invalid hour formats such as 24:xx or malformed strings.

---

##  Technologies Used

- **SQLite** (database engine)
- **JetBrains DataGrip** (SQL IDE)
- **SQL**: Aggregations, joins, window functions, cleaning rules
- **Python (optional)**: Pandas/Matplotlib for extended visualization
- **Markdown & Diagrams** for documentation

---

##  How to Reproduce the Project

1. Create a new SQLite database.
2. Run `01_schema.sql` to create the table structure.
3. Import the dataset into the `accidents` table.
4. Execute the SQL scripts inside the `sql/` folder in order.
5. (Optional) Use the notebook for deeper analysis and charts.

---

##  Possible Future Improvements

- Build an automated **ETL pipeline** to validate data on ingestion
- Convert the project to **PostgreSQL** or **DuckDB** for performance
- Create **dashboards** using Power BI or Metabase
- Add **spatial analysis** (clustering by coordinates)

---

##  Author

**Iliass Gzouli**  
 [Email](mailto:iliassgzouli@gmail.com)  
 [LinkedIn](https://www.linkedin.com/in/iliass-gzouli-b0615a324/)  
 [GitHub](https://github.com/IliassGzouli)

---
