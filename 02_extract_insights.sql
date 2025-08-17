-- Phase 2: Extract Insights using BigQuery AI
-- This script uses ML.GENERATE_TABLE to transform unstructured text into structured insights.

-- IMPORTANT: 
-- 1. Replace `your-project-id` and `your-dataset` with your actual BigQuery project and dataset names.
-- 2. This query assumes you have created a remote model in your BigQuery dataset named `llm` that points to a suitable Gemini model (e.g., 'gemini-1.0-pro').
--    You can create it with a query like:
--    CREATE OR REPLACE MODEL `your-dataset.llm`
--    REMOTE WITH CONNECTION `your-connection`
--    OPTIONS (endpoint = 'gemini-1.0-pro');

INSERT INTO `your-project-id.your-dataset.extracted_insights` (
    insight_id,
    doc_id,
    extraction_timestamp,
    category,
    metric_name,
    value_numeric,
    value_text,
    value_date,
    time_period,
    assigned_to,
    details,
    source_snippet
)
SELECT
    GENERATE_UUID() AS insight_id,
    source_data.doc_id,
    CURRENT_TIMESTAMP() AS extraction_timestamp,
    model_output.category,
    model_output.metric_name,
    model_output.value_numeric,
    model_output.value_text,
    model_output.value_date,
    model_output.time_period,
    model_output.assigned_to,
    model_output.details,
    source_data.doc_content AS source_snippet
FROM
  ML.GENERATE_TABLE(
    MODEL `your-project-id.your-dataset.llm`,
    (
      SELECT doc_id, doc_content
      FROM `your-project-id.your-dataset.unstructured_documents`
      -- LIMIT 1 -- For testing, it's wise to start by processing a single document.
    ),
    STRUCT(
      -- This is the prompt engineering strategy. It gives the model a role, a clear task, and specific instructions for each field.
      'You are an expert business intelligence analyst. Your task is to meticulously read the provided business document (`doc_content`) and extract all meaningful metrics, key performance indicators (KPIs), action items, and strategic insights into a structured format. 

For each distinct piece of information you find, create a new row. For example, a single financial report will result in multiple rows for revenue, profit, expenses, etc. 

Follow these instructions for each field: 
- category: Classify the insight. Must be one of: \'Financial KPI\', \'Operational Metric\', \'Action Item\', \'Strategic Insight\', \'Risk\', \'General Comment\'. 
- metric_name: The specific name of the metric (e.g., \'Total Revenue\', \'Project Completion Rate\', \'Finalize Marketing Budget\'). 
- value_numeric: The numeric value, if applicable. Extract only the number, no symbols or text. 
- value_text: The text value, for qualitative data or when a numeric value is not present. 
- value_date: The deadline for an action item, in YYYY-MM-DD format. 
- time_period: The quarter or period the data refers to (e.g., \'Q1 2025\', \'Week ending 2025-08-18\'). 
- assigned_to: The person or team responsible for an action item. 
- details: A brief summary or context of the insight. For action items, this should be the full description of the task.' AS prompt,
      
      -- This defines the output schema that the model must adhere to. It matches our `extracted_insights` table.
      [
        STRUCT('category' AS name, 'STRING' AS type, 'The category of the insight' as description),
        STRUCT('metric_name' AS name, 'STRING' AS type, 'The name of the metric or action item' as description),
        STRUCT('value_numeric' AS name, 'FLOAT64' AS type, 'The numeric value of the metric' as description),
        STRUCT('value_text' AS name, 'STRING' AS type, 'The qualitative value of the insight' as description),
        STRUCT('value_date' AS name, 'DATE' AS type, 'The deadline for an action item' as description),
        STRUCT('time_period' AS name, 'STRING' AS type, 'The relevant time period' as description),
        STRUCT('assigned_to' AS name, 'STRING' AS type, 'The owner of an action item' as description),
        STRUCT('details' AS name, 'STRING' AS type, 'Additional context or description' as description)
      ] AS output_schema
    )
  ) AS model_output
-- Join back to the source table to retain the original doc_id and content for context.
JOIN
  `your-project-id.your-dataset.unstructured_documents` AS source_data
ON
  model_output.doc_id = source_data.doc_id;
