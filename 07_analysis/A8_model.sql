CREATE OR REPLACE MODEL `PROJECT_ID.chicago_crime_analytics.arrest_logreg`
OPTIONS (model_type = "LOGISTIC_REG",
         input_label_cols = ["arrest_flag"],
         data_split_method = "NO_SPLIT",
         auto_class_weights = TRUE) AS
SELECT arrest_flag, primary_type, location_description,
       CAST(district AS STRING) AS district,
       waktu_hari, is_weekend, domestic_flag
FROM `PROJECT_ID.chicago_crime_analytics.crime_analytics`
WHERE date < TIMESTAMP("2023-01-01");

SELECT * FROM ML.EVALUATE(
  MODEL `PROJECT_ID.chicago_crime_analytics.arrest_logreg`, (
  SELECT arrest_flag, primary_type, location_description,
         CAST(district AS STRING) AS district,
         waktu_hari, is_weekend, domestic_flag
  FROM `PROJECT_ID.chicago_crime_analytics.crime_analytics`
  WHERE date >= TIMESTAMP("2023-01-01")));
