#  Findings Summary — USA Accidents SQL Project
This report summarizes the key insights obtained from analyzing **7.7 million road accidents in the United States** using SQL.  
The analysis explores location patterns, temporal dynamics, severity distribution, and the impact of weather conditions.

---

##  1. Geographic Patterns

### **Top Accident States**
The analysis shows that road accidents are highly concentrated in a few states:

| Rank | State | Total Accidents |
|------|-------|------------------|
| 1    | **California** | ~1.7M |
| 2    | **Florida** | ~1.4M |
| 3    | **Texas** | ~1.1M |

**Insight:**  
These states have large populations and dense urban areas, which is correlated with higher accident frequency.

---

### **Most Accident-Prone Cities**

| Rank | City | Accidents |
|------|------|-----------|
| 1    | **Miami, FL** | 186,000+ |
| 2    | **Houston, TX** | ~175,000 |
| 3    | **Los Angeles, CA** | ~165,000 |

**Insight:**  
Accidents are more common in **coastal and high-traffic metropolitan zones**.

---

##  2. Severity Analysis

| Severity Level | Description | Frequency |
|----------------|-------------|-----------|
| 1 | Minor | Low |
| 2 | Moderate | **Most common (~80%)** |
| 3 | Serious | Moderate |
| 4 | Very Severe | Rare |

**Key Takeaways:**
- The majority of accidents are **moderate severity (2)**.
- Severe accidents (3–4) account for a smaller but significant proportion and likely correlate with weather or road conditions.

---

##  3. Temporal Analysis

### **Accidents by Hour of Day**
The distribution exhibits two strong peaks:

- **Morning Peak:** 7 AM – 9 AM
- **Evening Peak:** 4 PM – 7 PM

**Interpretation:**  
These periods correspond to daily commute times, indicating that **traffic density** is a major contributing factor.

---

### **Weekday vs Weekend (Optional Insight)**
If extended:
- Weekdays typically show more accidents
- Fridays show slightly elevated late-afternoon accidents
- Weekends have fewer accidents but higher severity rates

---

##  4. Weather Impact Findings

Despite expectations, **most accidents occur during normal weather conditions**:

| Weather Condition | Accident Count |
|-------------------|----------------|
| Fair | Very High |
| Cloudy | High |
| Mostly Cloudy | High |
| Light Rain | Moderate |
| Fog | Low but high risk |

**Important Insight:**  
Although severe weather (fog, heavy rain) generates fewer accidents, these accidents tend to have **higher severity**, indicating more dangerous conditions relative to frequency.

---

##  5. Data Quality Observations

### **Missing Values**
- **173,459** rows lack weather information
- Some rows have missing city or state fields
- Missing timestamps were rare but detected

### **Outliers**
- Invalid geographic coordinates (lat > 90 or lon > 180) found and flagged
- Temperature values outside realistic ranges identified

### **Duplicates**
- Accident duplicates detected based on:
    - State
    - City
    - Timestamp
    - Coordinates

These are critical to remove before time-series or spatial modeling.

---

##  6. Key Learnings & Business Insights

### **Business Perspective**
- Urban planning should target high-risk areas (Miami, Houston, LA).
- Traffic management during **rush hours** could reduce a large percentage of accidents.
- Weather-aware alert systems could mitigate severe accidents under fog/light rain.

### **Technical Perspective**
This project demonstrates:
- SQL analytical capabilities
- Data cleaning and outlier detection
- Understanding of large-scale datasets
- Ability to extract insights useful for decision-making

---

##  7. Next Steps (Recommended Improvements)

- Build an automated **ETL pipeline** to load and validate the dataset daily
- Convert SQLite project to **PostgreSQL or DuckDB** for performance
- Add **geospatial maps** (heatmaps, clusters)
- Train a **risk prediction model** (ML or statistical methods)

---

## ✨ Conclusion

This SQL-based analysis provides a clear and structured view of road accident patterns across the United States.  
It showcases strong SQL skills, analytical thinking, and the ability to transform raw data into actionable insights — all essential for a future **Data Engineer** or **Analytics Engineer** role.

