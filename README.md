
# Intelligent Business Intelligence Assistant for BigQuery AI

**Hackathon:** [BigQuery AI Hackathon](https://www.kaggle.com/competitions/bigquery-ai-hackathon/overview)

## 1. Project Overview

This project is an Intelligent Business Intelligence (BI) Assistant that transforms unstructured business documents into structured, actionable intelligence. Using BigQuery's native AI capabilities, specifically `ML.GENERATE_TABLE` and `ML.FORECAST`, this solution automates the entire pipeline from raw text to predictive insights, unlocking the value trapped in 'dark data'.

## 2. Business Value Proposition & ROI

Judges will be looking for a clear return on investment (ROI). Here’s how to frame the business value:

*   **Unlock Dark Data**: An estimated 80% of business data is unstructured (emails, reports, notes). This tool makes that data queryable and valuable, turning a liability into an asset.
*   **Automate Manual Analysis**: Business analysts spend countless hours manually reading documents to extract key metrics. This solution automates that work, freeing up analysts to focus on high-impact strategic thinking.
*   **Accelerate Speed-to-Insight**: Critical business information is available in near real-time. Instead of waiting days for a manual report, decision-makers can get insights in minutes.
*   **Enable Proactive Strategy**: By integrating `ML.FORECAST`, we move beyond traditional BI (analyzing the past) to predictive analytics (forecasting the future). This allows the business to anticipate trends and act proactively.

**Demonstrating ROI:**

> "This solution saves an estimated **10 hours per analyst per week** by automating document processing. For a team of 5 analysts, that's over **200 hours of manual work saved per month**. More importantly, by providing real-time insights and forecasts, it enables the business to make faster, more informed decisions, directly impacting revenue and strategic agility."

---

## 3. End-to-End Demo Workflow

This is the narrative for your presentation.

**Step 1: The Problem (The Messy Data)**
*   **Show:** The `unstructured_documents` table or the `sample_business_documents.csv` file.
*   **Say:** "Every business runs on a mountain of unstructured data like this: meeting notes, quarterly reports, customer emails. It's full of valuable information, but it's messy, inconsistent, and impossible to analyze at scale. How can we turn this chaos into clarity?"

**Step 2: The Brain (AI-Powered Extraction)**
*   **Show:** The `02_extract_insights.sql` script, highlighting the `ML.GENERATE_TABLE` function and the detailed prompt.
*   **Say:** "The core of our solution is this query. We are not just running code; we are instructing a powerful AI model to act as an expert business analyst. This prompt is the 'brain' of our operation, telling the AI exactly what to look for and how to structure it."

**Step 3: The Result (Clean, Structured Data)**
*   **Show:** The `extracted_insights` table. Run a `SELECT * FROM ...` query.
*   **Say:** "With a single query, BigQuery AI has transformed those messy documents into this perfectly structured table. Every key metric, KPI, and action item is now a clean, queryable row. We've turned unstructured text into actionable data."

**Step 4: The Payoff (Actionable Insights)**
*   **Show:** A query on the `extracted_insights` table, like `SELECT * WHERE category = 'Action Item'`.
*   **Say:** "Now that our data is structured, we can instantly derive value. For example, we can pull a complete list of all action items from every meeting, along with their owners and deadlines. This data is now ready for any BI dashboard, like Looker Studio, to track accountability and progress."

**Step 5: The Future (Predictive Analytics)**
*   **Show:** The `03_forecasting.sql` script and the final forecast output.
*   **Say:** "We take it one step further. Using the structured financial data we just extracted, we can use `ML.FORECAST` to predict future revenue. We have completed the entire journey from raw, unstructured documents to a data-driven, predictive forecast, all within BigQuery."

---

## 4. Technical Deep Dive & Strategic Questions

This section answers the key questions about the methodology.

#### Q: What's the most effective prompt engineering strategy?
**A:** Our strategy is based on three pillars:
1.  **Role-Playing**: The prompt begins with "You are an expert business intelligence analyst." This sets the context and puts the model in the correct domain.
2.  **Clear Task Definition**: We clearly state the overall goal (`extract all meaningful metrics...`) and the expected output format (a new row for each insight).
3.  **Field-by-Field Instructions**: We provide explicit, detailed instructions for each column in the output schema, including data types and classification constraints (e.g., `category` must be one of a specific list). This drastically improves the reliability and consistency of the output.

#### Q: How should I structure the output schema for maximum flexibility?
**A:** We use a **long (or tidy) data format**. Instead of creating columns named `Revenue`, `Profit`, etc., we have a generic `metric_name` column and corresponding `value` columns. This is incredibly flexible because you can add hundreds of new metrics from new document types **without ever changing the table schema**. We also separate values by data type (`value_numeric`, `value_text`, `value_date`) to maintain data integrity.

#### Q: What are the best practices for handling different document formats?
**A:** While this project uses clean text, a production-ready system would involve a pre-processing step, likely using Google Cloud Functions. A Cloud Function could be triggered on file upload to a Cloud Storage bucket, use a library like `PyPDF2` or `python-docx` to convert the file to plain text, and then load it into the `unstructured_documents` table. The `doc_type` column is crucial for providing context to the model about the source.

#### Q: What edge cases should I prepare for?
**A:**
*   **Ambiguous Language**: The model can misinterpret sarcasm or highly technical jargon. The prompt can be refined with domain-specific examples (few-shot learning) to improve accuracy.
*   **Schema Violations**: Occasionally, the model might struggle to perfectly adhere to the schema. `ML.GENERATE_TABLE` is robust, but for critical applications, you could add a validation step to check the output against expected rules.
*   **No Insights Found**: Some documents may not contain any information relevant to the prompt. The query will simply (and correctly) return no rows for that document. This is expected behavior, not an error.

---

## 5. How to Run This Project

1.  **Setup BigQuery**: Create a new dataset in your BigQuery project.
2.  **Create Tables**: Execute the `01_setup_schema.sql` script to create the `unstructured_documents` and `extracted_insights` tables.
3.  **Load Data**: Use the BigQuery console to upload the `sample_business_documents.csv` file into the `unstructured_documents` table.
4.  **Create AI Model**: Create a remote model connection and then create the `llm` model itself by running the `CREATE OR REPLACE MODEL` query commented in `02_extract_insights.sql`.
5.  **Extract Insights**: Execute `02_extract_insights.sql` to run the AI extraction.
6.  **Generate Forecasts**: Execute `03_forecasting.sql` to create the forecasting model and get the predictions.
7.  **Visualize**: Connect a BI tool like Looker Studio to your `extracted_insights` table and the forecast results to build your dashboard.
