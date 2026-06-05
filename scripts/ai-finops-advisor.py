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

excel_file = "scripts/input/cost-report.xlsx"
df = pd.read_excel(excel_file, sheet_name="Data", header=0)
df.columns = df.columns.str.strip()

print("\n===== COST REPORT =====\n")
print(df)

# ==========================================
# VALIDATE REQUIRED COLUMNS
# ==========================================

required_cols = {"Service", "Cost"}
missing = required_cols - set(df.columns)
if missing:
    raise ValueError(f"Missing columns in Excel file: {missing}")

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

# Use UTF‑8 encoding for print output
print("\n===== COST SUMMARY =====\n")
print(summary_text.encode("utf-8", errors="ignore").decode("utf-8"))

# ==========================================
# AI PROMPT
# ==========================================

prompt = f"""
You are a senior Azure FinOps consultant.

Analyze the following Azure cost report.

Provide:
1. Top cost drivers
2. Cost optimization recommendations
3. Potential savings
4. Risk level (Low/Medium/High)
5. Monthly forecast

Cost Data:

{summary_text}

Keep the response practical and concise.
"""

# ==========================================
# OPENAI REQUEST
# ==========================================

response = client.chat.completions.create(
    model="gpt-4.1-mini",
    messages=[{"role": "user", "content": prompt}],
    temperature=0.3
)

report = response.choices[0].message.content

# ==========================================
# SAVE REPORT
# ==========================================

os.makedirs("scripts/output", exist_ok=True)
report_file = "scripts/output/ai-finops-report.txt"

# Save with UTF‑8 encoding to handle ₹ and other symbols
with open(report_file, "w", encoding="utf-8") as f:
    f.write(report)

print("\n===================================")
print("AI FINOPS ADVISOR REPORT")
print("===================================")
print(report.encode("utf-8", errors="ignore").decode("utf-8"))
print("===================================")
print(f"\nReport saved to {report_file}")
