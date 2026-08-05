# Fitness Center Management System — Database Project

A relational database system designed to automate operational workflows for a sports facility network. It handles client memberships, trainer assignments, workout scheduling, room booking, and feedback collection.

---

## Schema & Architecture

### Conceptual Schema (ERD)

![Conceptual Schema](docs/conceptual_schema.png)

### Core Domain Entities:
* **Fitcentrum & Mistnost:** Physical locations, room allocation, and facility management.
* **Trener & Klient:** User roles, trainer specializations, and active membership tiers (`Clenstvi`).
* **Trenink & Rezervace:** Workout scheduling, capacity tracking, and client reservations.
* **Recenze & Oznameni:** Client feedback loops and internal system announcements.

---

## Key Technical Features

* **Advanced Relational Design:** Built an normalized schema with 8+ entities, resolving complex circular dependencies (loops) to avoid redundancy.
* **Complex SQL Engineering:** Implemented 25 real-world queries utilizing multi-table joins, subqueries, set operations (`EXCEPT`, `INTERSECT`), and grouping functions (`HAVING`).
* **Formal Verification (Relational Algebra):** Cross-validated complex business logic using Relational Algebra (RA) equations to guarantee query accuracy.
* **Robust Data Integrity:** Enforced strict relational integrity using Foreign Keys, primary constraints, and cascading actions (`ON DELETE CASCADE`).

### Schema & Test Validation

![Evaluation](docs/evaluation.png)

---

## 🔍 Featured Query Example

### Query D23: Finding Fitcenters Associated with Specific Trainers

**Natural Query:** *Select fitcenters that have trainer 'Ivan Hrozný'*

**SQL Implementation:**
```sql
SELECT DISTINCT nazev
FROM FITCENTRUM
NATURAL JOIN (
    SELECT DISTINCT *
    FROM TRENER
    EXCEPT
    SELECT DISTINCT *
    FROM TRENER TRENER1
    WHERE jmeno = 'Ivan Hrozný'
) R1;
```

**Relational Algebra (RA):**

`{fitcentrum * trener(jmeno = 'Ivan Hrozný')}[nazev]`

## Repository Structure

```text
├── docs/
│   ├── conceptual_schema.png    # Conceptual Schema (ERD diagram)
│   └── validation_summary.png   # Verification score card from DBS Portal
├── scripts/
│   ├── 01_create_tables.sql     # DDL: Table creation & foreign key constraints
│   ├── 02_insert_data.sql       # DML: Mock dataset insertion
│   └── 03_queries.sql           # All 25 SQL queries with natural descriptions
└── README.md                    # Project documentation
```

## How To Run

**1. Clone the repository:**
```bash
git clone https://github.com/elaygg/fitness-center-db.git
cd fitness-center-db
```

**2. Execute DDL (Create Tables):**

Run ```scripts/01_create_tables.sql``` in your SQL environment (e.g., PostgreSQL / Oracle).

**3. Execute DML (Insert Data):**

Run ```scripts/02_insert_data.sql``` to populate test records.

**4. Run Queries:**

Execute scripts from ```scripts/03_queries.sql``` to test business logic scenarios.

## License

This repository is published for educational and portfolio presentation purposes.




