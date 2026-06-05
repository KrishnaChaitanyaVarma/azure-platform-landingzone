import os
import pandas as pd
from openai import OpenAI

# ==========================================
# READ OPENAI API KEY
# ==========================================

api_key = os.getenv("OPENAI_API_KEY")

if not api_key:
    raise ValueError("OPENAI_API_KEY environment variable not found.")

client = OpenAI(api_key=api_key)

# ==========================================
# READ EXCEL FILE
# ==========================================

excel_file = "scripts/cost-report.xlsx"

df = pd.read_excel(excel_file)

print("\n===== COST REPORT =====\n")
print(df)

# ==========================================
# SUMMARIZE COSTS
# ==========================================

service_summary = (
    df.groupby("Service")["Cost"]
      .sum()
      .sort_values(ascending=False)
)

total_cost = service_summary.sum()

summary_text = ""

for service, cost in service_summary.items():
    summary_text += f"{service}: ₹{cost}\n"

summary_text += f"\nMonthly Total: ₹{total_cost}"

print("\n===== COST SUMMARY =====\n")
print(summary_text)

# ==========================================
# PROMPT
# ==========================================

prompt = f"""
You are a FinOps consultant.

Analyze the following Azure cost report.

Provide:

1. Top cost drivers
2. Cost optimization recommendations
3. Potential savings
4. Risk level (Low/Medium/High)
5. Monthly forecast

Cost Data:

{summary_text}

Keep the response concise and practical.
"""

# ==========================================
# OPENAI CALL
# ==========================================

response = client.chat.completions.create(
    model="gpt-4.1-mini",
    messages=[
        {
            "role": "user",
            "content": prompt
        }
    ],
    temperature=0.3
)

report = response.choices[0].message.content

# ==========================================
# OUTPUT
# ==========================================

print("\n")
print("======================================")
print("      AI FINOPS ADVISOR REPORT")
print("======================================")
print(report)
print("======================================")

# ==========================================
# SAVE REPORT
# ==========================================

with open("scripts/ai-finops-report.txt", "w", encoding="utf-8") as f:
    f.write(report)

print("\nReport saved to scripts/ai-finops-report.txt")