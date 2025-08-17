
import csv
import random
import datetime

def generate_quarterly_report(quarter, year):
    revenue = random.randint(500000, 2000000)
    profit_margin = round(random.uniform(0.15, 0.40), 2)
    expenses = revenue * (1 - profit_margin)
    profit = revenue - expenses
    growth = round(random.uniform(-0.05, 0.15), 2)
    
    report = f"""
    **Quarterly Business Report: Q{quarter} {year}**

    **Executive Summary:**
    This quarter has been a period of steady growth and consolidation. We achieved a revenue of ${revenue:,.2f}, 
    representing a {growth:.1%} increase over the previous quarter. Our profit margin stands at {profit_margin:.1%}.
    Key initiatives included the launch of Project Alpha and significant inroads in the APAC region.

    **Financial Highlights:**
    - Total Revenue: ${revenue:,.2f}
    - Operating Expenses: ${expenses:,.2f}
    - Net Profit: ${profit:,.2f}
    - Profit Margin: {profit_margin:.1%}
    - Quarter-over-Quarter Growth: {growth:.1%}

    **Outlook:**
    We are optimistic about the next quarter, forecasting a 5-10% growth in revenue. Key focus areas will be 
    customer retention and expansion into the European market.
    """
    return report.strip()

def generate_meeting_notes():
    attendees = ["Alice", "Bob", "Charlie", "Diana"]
    random.shuffle(attendees)
    project_name = random.choice(["Phoenix", "Odyssey", "Helios"])
    completion_rate = random.randint(40, 90)
    
    notes = f"""
    **Project {project_name} - Weekly Sync**

    **Date:** {datetime.date.today().strftime('%Y-%m-%d')}
    **Attendees:** {', '.join(attendees)}
    **Project Status:** On Track ({completion_rate}% complete)

    **Discussion Points:**
    - Reviewed the Q3 roadmap. Bob confirmed that the development team is on schedule for the beta release.
    - Diana raised a concern about the marketing budget for the upcoming campaign.
    - Charlie presented the latest user feedback, which was overwhelmingly positive.

    **Action Items:**
    1. Alice to finalize the marketing budget by next Friday, {(datetime.date.today() + datetime.timedelta(days=10)).strftime('%Y-%m-%d')}.
    2. Bob to provide a detailed technical spec for the new API gateway by EOD Wednesday.
    3. Diana to schedule a follow-up meeting with the sales team.
    """
    return notes.strip()

def generate_customer_feedback():
    customer_name = random.choice(["John Doe", "Jane Smith", "Sam Wilson"])
    product = random.choice(["DataAnalyzer Pro", "ConnectFlow CRM", "Insightify BI"])
    sentiment = random.choice(["positive", "negative", "mixed"])
    
    if sentiment == "positive":
        feedback = f"I just wanted to say that I absolutely love {product}! It has streamlined our workflow tremendously. The new dashboard feature is a game-changer. Keep up the great work!"
    elif sentiment == "negative":
        feedback = f"I am writing to express my disappointment with {product}. The system frequently crashes, especially when importing large datasets. The user interface is not intuitive. I am considering switching to a competitor if these issues are not addressed promptly."
    else:
        feedback = f"I have been using {product} for a few months now. While I appreciate the powerful analytics capabilities, I find the reporting module to be very rigid. It would be great if you could add more customization options for exporting reports."

    email = f"""
    **From:** {customer_name}
    **Subject:** Feedback on {product}

    Hi Team,

    {feedback}

    Best,
    {customer_name}
    """
    return email.strip()

def generate_project_update():
    project_name = random.choice(["QuantumLeap", "Stargate", "Apollo"])
    status = random.choice(["On Track", "Slightly Delayed", "At Risk"])
    budget_spent = random.randint(100000, 500000)
    
    update = f"""
    **Project Status Update: {project_name}**

    **Reporting Period:** Week ending {datetime.date.today().strftime('%Y-%m-%d')}
    **Overall Status:** {status}

    **Key Accomplishments this Week:**
    - Deployed version 2.1 to the staging environment.
    - Completed user acceptance testing with a 95% pass rate.
    - Onboarded two new engineers to the team.

    **Blockers & Challenges:**
    - We are facing an unexpected integration issue with a third-party API.
    - The design team is behind schedule on the mobile UI mockups.

    **Budget:**
    - Total Budget: $750,000
    - Budget Spent to Date: ${budget_spent:,.2f}
    """
    return update.strip()

def main():
    """Generates a CSV file with sample business documents."""
    documents = []
    doc_id_counter = 1
    
    for i in range(4): # Generate 4 of each type
        documents.append([f"doc_{doc_id_counter:03}", "Quarterly Report", generate_quarterly_report(i+1, 2025)])
        doc_id_counter += 1
        documents.append([f"doc_{doc_id_counter:03}", "Meeting Notes", generate_meeting_notes()])
        doc_id_counter += 1
        documents.append([f"doc_{doc_id_counter:03}", "Customer Feedback", generate_customer_feedback()])
        doc_id_counter += 1
        documents.append([f"doc_{doc_id_counter:03}", "Project Update", generate_project_update()])
        doc_id_counter += 1

    file_path = r'C:\Users\Raman\PycharmProjects\Business Intelligence Assistant\sample_business_documents.csv'
    
    with open(file_path, 'w', newline='', encoding='utf-8') as f:
        writer = csv.writer(f)
        writer.writerow(["doc_id", "doc_type", "doc_content"])
        writer.writerows(documents)
        
    print(f"Successfully generated {len(documents)} sample documents in '{file_path}'")

if __name__ == "__main__":
    main()
