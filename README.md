# Kloud Kart SQL Engineering Lab

A PostgreSQL engineering assessment focused on diagnosing and improving the database operations of Kloud Kart Ltd., an e-commerce business.

## Business Requirements

The assessment addresses four operational requirements:

1. **Prevent overselling:** Ensure concurrent purchases cannot sell more stock than is available.
2. **Fast customer reporting:** Produce customer spending, order counts, monthly spending, running totals and top-100 rankings efficiently.
3. **Recursive category stock visibility:** Identify low-stock products and roll inventory information up through a dynamically growing category hierarchy.
4. **Inventory auditing:** Maintain an auditable record of stock movements, including sales, restocks and corrections.

## Technical Environment

- Database: PostgreSQL 18
- Database interface: `psql`
- Test language: Python
- Database driver: psycopg2
- Development environment: Ubuntu on WSL

The solution must run on the existing PostgreSQL server without introducing another database or additional infrastructure.

## Repository Structure

```text
kloud-kart-sql-lab/
├── docs/                  # Diagnosis, technical decisions and business memo
├── evidence/              # Baseline and final performance evidence
├── sql/
│   ├── source/            # Original schema and data-loading scripts
│   └──                  # Assessment SQL scripts
└── tests/                 # Supplied concurrency test
```

## Assessment Constraints

- Preserve the supplied `race_test.py` unchanged.
- Do not hard-code category hierarchy depth.
- Support approximately 400 concurrent purchase attempts within 10 seconds for a single product.
- Use the existing PostgreSQL server.
- Document schema changes and engineering decisions.
- Measure performance before and after implementation.

## Execution

The database must first be prepared using the original schema and supplied CSV extracts.

The SQL implementation scripts will be executed in sequence using the assessment execution script.

```bash
psql "$DATABASE_URL" -v ON_ERROR_STOP=1 -f sql/run_all.sql
```

Run the concurrency test from the repository root:

```bash
python tests/race_test.py
```

## Data and Security

Raw customer data, CSV extracts, database backups, credentials and environment files are intentionally excluded from version control.

## Project Status

Implementation and validation are in progress. Final performance results and assessment conclusions will be documented as evidence is collected.