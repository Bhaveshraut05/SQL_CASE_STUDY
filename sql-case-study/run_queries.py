"""
run_queries.py
Loads the SQL files, creates the DB, and runs all 18 queries.
Saves output to outputs/query_results.txt
"""
import sqlite3, re, os, textwrap

BASE = os.path.dirname(os.path.abspath(__file__))
DB   = os.path.join(BASE, "sales_case_study.db")
OUT  = os.path.join(BASE, "outputs", "query_results.txt")
os.makedirs(os.path.join(BASE, "outputs"), exist_ok=True)

con = sqlite3.connect(DB)
cur = con.cursor()

# Load and run schema + data
for fname in ["01_schema.sql", "02_sample_data.sql"]:
    with open(os.path.join(BASE, fname)) as f:
        con.executescript(f.read())
con.commit()
print("Database created.")

# Read queries file and split on -- Q<n>. pattern
with open(os.path.join(BASE, "03_analysis_queries.sql")) as f:
    raw = f.read()

# Split into individual queries
blocks = re.split(r'(?=-- Q\d+\.)', raw)
queries = [b.strip() for b in blocks if re.match(r'-- Q\d+\.', b.strip())]

lines = []
lines.append("=" * 65)
lines.append("  SQL DATA ANALYSIS CASE STUDY — QUERY RESULTS")
lines.append("  Bhavesh Raut | SQLite 3.45")
lines.append("=" * 65)

for block in queries:
    # Extract header comment line
    header = block.split('\n')[0].strip()
    # Extract the SQL (everything after comments)
    sql_match = re.search(r'(?m)^SELECT', block)
    if not sql_match:
        continue
    sql = block[sql_match.start():]
    # Remove trailing semicolon if any
    sql = sql.rstrip().rstrip(';')

    lines.append(f"\n{header}")
    lines.append("-" * 65)

    try:
        cur.execute(sql)
        rows    = cur.fetchall()
        headers = [d[0] for d in cur.description]

        # Calculate column widths
        widths = [len(h) for h in headers]
        for row in rows:
            for i, val in enumerate(row):
                widths[i] = max(widths[i], len(str(val) if val is not None else "NULL"))

        # Header row
        header_row = "  " + "  ".join(h.ljust(widths[i]) for i, h in enumerate(headers))
        sep_row    = "  " + "  ".join("-" * widths[i] for i in range(len(headers)))
        lines.append(header_row)
        lines.append(sep_row)
        for row in rows:
            r = "  " + "  ".join(
                (str(v) if v is not None else "NULL").ljust(widths[i])
                for i, v in enumerate(row)
            )
            lines.append(r)
        lines.append(f"  ({len(rows)} row{'s' if len(rows)!=1 else ''})")
    except Exception as e:
        lines.append(f"  ERROR: {e}")

lines.append("\n" + "=" * 65)
lines.append("  END OF RESULTS")
lines.append("=" * 65)

output = "\n".join(lines)
print(output)

with open(OUT, "w") as f:
    f.write(output)
print(f"\nSaved -> {OUT}")
con.close()
