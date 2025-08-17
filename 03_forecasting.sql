
-- Phase 3: Forecasting with BigQuery ML
-- This script uses the structured data from `extracted_insights` to create a forecasting model and predict future revenue.

-- IMPORTANT: 
-- 1. Replace `your-project-id` and `your-dataset` with your actual BigQuery project and dataset names.

-- Step 1: Create the Forecasting Model
-- We use CREATE MODEL with the ARIMA_PLUS type, which is well-suited for business time-series data.
-- A crucial step here is converting the `time_period` string (e.g., 'Q1 2025') into a proper DATE for the model.

CREATE OR REPLACE MODEL `your-project-id.your-dataset.revenue_forecasting_model`
OPTIONS(
  MODEL_TYPE='ARIMA_PLUS',
  TIME_SERIES_TIMESTAMP_COL='period_start_date',
  TIME_SERIES_DATA_COL='metric_value',
  TIME_SERIES_ID_COL='metric_name',
  HORIZON=4 -- We want to forecast 4 steps into the future (4 quarters)
)
AS
SELECT
  -- Convert the time_period string into the first day of the quarter.
  PARSE_DATE('%Y-%m-%d',
    CONCAT(
      REGEXP_EXTRACT(time_period, r'(\d{4})'), -- Extract year
      '-',
      CASE REGEXP_EXTRACT(time_period, r'Q(\d)') -- Extract quarter number and map to month
        WHEN '1' THEN '01'
        WHEN '2' THEN '04'
        WHEN '3' THEN '07'
        WHEN '4' THEN '10'
      END,
      '-01'
    )
  ) AS period_start_date,
  metric_name,
  value_numeric AS metric_value
FROM
  `your-project-id.your-dataset.extracted_insights`
WHERE
  -- We train the model specifically on the 'Total Revenue' KPI.
  category = 'Financial KPI' AND metric_name = 'Total Revenue';


-- Step 2: Use the Model to Generate Forecasts
-- Now we call ML.FORECAST to get the predictions for the next 4 quarters.
-- The output includes the predicted value (forecast_value) and confidence interval bounds.

SELECT
  *
FROM
  ML.FORECAST(MODEL `your-project-id.your-dataset.revenue_forecasting_model`,
              STRUCT(4 AS horizon, 0.9 AS confidence_level));

