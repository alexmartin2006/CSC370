# Car Maintenance Tracker

A relational database project for **CSC 370: Database Systems** at the University of Victoria.

Tracks vehicle owners, vehicles, work orders, service jobs, parts, technicians, service appointments, inventory, and recommended maintenance schedules.

## Repository Structure

```text
CSC370/
├── diagrams/       # ER diagrams
├── docs/           # Schema and BCNF documentation
├── sql/            # Database creation, sample data and queries
├── tests/          # Integrity tests
├── sprints/
│   ├── sprint3/    # SQL scripts and evidence for the four completed goals
│   └── sprint4/    # Hypothetical planning
└── README.md
```

## Files

- **[`sprint3_goals.md`](sprints/sprint3/sprint3_goals.md)** – Sprint 3 goals.
- **[`sprint4_goals.md`](sprints/sprint4/sprint4_goals.md)** – Hypothetical Sprint 4 plan.
- **`conceptual_erd.png`** – Conceptual ER diagram.
- **`erd.png`** – Relational ER diagram.
- **`schema.md`** – Tables, keys, attributes, and examples.
- **`bcnf_verification.md`** – Functional dependencies, candidate keys, and BCNF review.
- **`database.sql`** – Creates the tables and constraints.
- **`example-data.sql`** – Inserts sample records.
- **`queries.sql`** – Service appointment and inventory queries.
- **`advanced_queries.sql`** – Maintenance cost analysis and maintenance evaluation.
- **`integrity_tests.sql`** – Sprint 2 constraint and functionality tests.

## Running the Project

1. Run `database.sql` in MySQL Workbench.
2. Run `example-data.sql` to populate the tables.
3. Run `queries.sql` to test service appointment and inventory queries.
4. Run `advanced_queries.sql` to evaluate maintenance costs and service intervals.
5. Run the numbered tests in `integrity_tests.sql` individually:
   - Tests 1–5 should fail because they violate database constraints.
   - Test 6 updates inventory, checks the low-stock results, and restores the original quantity.
   - Test 7 adds a technician, verifies the service job cost, and rolls back the change.

**Note:** `database.sql` deletes and recreates the database, removing existing data.

### Sprint 3 Testing

After setting up the sample database, use the SQL scripts in `sprints/sprint3/`:

1. **Goal 1:** Run the original query plans using `EXPLAIN`, create the proposed indexes, and compare the new plans. Use a fresh database if the indexes already exist.
2. **Goal 2:** Run `01_commit.sql`, `02_rollback.sql`, and `03_consistency.sql` in order against the sample data. The negative-stock test is expected to fail; manually execute `ROLLBACK` if the transaction remains open. Reset the sample data before repeating the sequence.
3. **Goal 3:** Create the restricted receptionist test account using an administrative connection, then connect as the receptionist to test permissions. Run the grant/revoke statements as an administrator and the permission tests as the restricted user. Use a local test password rather than committing credentials to GitHub.
4. **Goal 4:** Run `maintenance_status.sql` against the sample data. The query uses a fixed evaluation date of December 4, 2026, to reproduce the four test scenarios.

Use a local test database for these demonstrations. The Sprint 3 evidence files show the results obtained during testing.

## Sprint 1 Feedback and Improvements

Following Sprint 1, I reviewed the TA's feedback and made several improvements to the database.

- **Manufacturer uniqueness:** Added `UNIQUE` to `Make.make_name` to prevent duplicate manufacturers.
- **Model uniqueness:** Added `UNIQUE (make_id, model_name)` to prevent duplicate model names under the same manufacturer while allowing different manufacturers to use the same model name.
- **Part identification:** Added `UNIQUE (manufacturer, part_number)` to prevent duplicate parts from the same manufacturer while allowing different manufacturers to use identical part numbers.
- **Deletion behaviour:** Reviewed the foreign-key relationships and initially retained MySQL's default restrictive deletion behaviour. Following Sprint 2 feedback, explicit `ON DELETE RESTRICT` clauses were added to the foreign keys.

One suggestion remains a documented limitation:

- **Odometer validation:** The database does not enforce that a work order's odometer reading is less than or equal to the vehicle's current odometer. Enforcing this would require validation across tables, such as a trigger.

It was also confirmed that the existing `ServiceJob` structure, ERD implementation, monetary data types, and integrity constraints were appropriate. These were retained and extended during Sprint 2.

## Sprint 2 Updates

- Added `ServiceAppointment` to manage scheduled, completed, and cancelled appointments.
- Added `Inventory` to track stock quantities and reorder levels.
- Created queries to retrieve appointment information and identify low-stock parts.
- Added Advanced SQL queries to calculate maintenance costs and evaluate recommended service intervals.
- Expanded integrity testing to verify new constraints, inventory updates, and maintenance cost calculations.
- Documented the adjustment to Goal 4, where maintenance status is evaluated manually rather than automatically calculated.

## Sprint 2 Feedback and Improvements

Following the Sprint 2 feedback, I made the following changes during Sprint 3:

- **Foreign-key deletion behaviour:** Added explicit `ON DELETE RESTRICT` clauses to all foreign keys in `sql/database.sql`. This preserves the existing restrictive behaviour and prevents deletion of referenced records, protecting maintenance history. The updated DDL still needs to be tested in MySQL.
- **ERD consistency:** Renamed the conceptual ERD relationships `Uses`, `PerformedBy`, and `Recommends` to `JobPart`, `JobTechnician`, and `ScheduleService`, respectively, to match the relational schema and DDL.
- **Automated maintenance evaluation:** Addressed the previous limitation by using `TIMESTAMPDIFF` and `CASE` to calculate elapsed months and determine maintenance status. All four planned scenarios were verified during Sprint 3.

The feedback also identified opportunities to replace the fixed date in the upcoming appointments query with `CURRENT_DATE()`, test a labour-only service job, and show the total cost before and after adding a technician. These improvements have not yet been verified. The cost queries already calculate parts, service job, work order and vehicle totals; further demonstration and manual verification against the current sample data would strengthen the evidence.

## Sprint 3 Updates

All four planned goals were completed without adding new tables to the existing database.

### Goal 1 — Query Performance

- Used `EXPLAIN` to compare two existing queries before and after adding indexes.
- Added a composite index on `JobPart(service_job_id, quantity, unit_cost)` to support maintenance cost calculations using a covering index.
- Added a composite index on `WorkOrder(vehicle_id, service_date)` to support retrieval of the latest service record without a separate filesort in the tested query plan.
- Compared execution plans rather than claiming a measurable runtime improvement on the small sample database.

### Goal 2 — ACID Transactions

- Used transactions to record part usage and decrease inventory quantities together.
- Verified that `COMMIT` saved both changes and that `ROLLBACK` restored both values.
- Tested the inventory constraint by attempting to reduce stock below zero. MySQL rejected the update, and the transaction was rolled back manually.

### Goal 3 — Basic Database Security

- Created a restricted receptionist account with read-only access for the tested inventory operations.
- Verified that a permitted `SELECT` succeeded and an unauthorized `UPDATE` was rejected.
- Used `GRANT` and `REVOKE` to demonstrate that update permissions could be added and removed.

### Goal 4 — Automated Maintenance Evaluation

- Extended the maintenance queries to retrieve the latest service record and calculate kilometres and months since maintenance.
- Used `CASE` and `TIMESTAMPDIFF` to automatically classify maintenance status.
- Verified all four planned scenarios: not due, due by kilometres, due by time, and no service history. Both due scenarios return `Due` in the query output.

## Sprint 4 Planning (Hypothetical)

If I were to continue the project for another semester, I would focus on three larger improvements:

- Develop a web-based application so users can interact with the database without writing SQL.
- Automate the maintenance process from appointment booking to completed work orders, inventory updates and invoicing.
- Predict upcoming maintenance and inventory requirements using historical data and driving patterns.

The full plan is available in [sprint4_goals.md](sprints/sprint4/sprint4_goals.md). These goals are hypothetical and have not been implemented.

## Known Limitations

- **Odometer validation:** The database does not enforce that a `WorkOrder` odometer reading is less than or equal to the `Vehicle` current odometer. This requires additional validation across tables.
- **Maintenance evaluation:** Automated classification was verified for four selected scenarios; all schedules and exact interval boundaries have not been tested.
- **Inventory updates:** Transaction-based updates have been demonstrated using SQL scripts, but are not automatically triggered by an application. Error handling and concurrent transactions have not been tested.
- **Query performance:** Index improvements were evaluated through execution plans on a small dataset, not large-scale runtime benchmarks.
- **Security and usability:** The restricted user tests demonstrate basic permissions, but the project does not yet have a complete role-based application or graphical interface.

## AI Usage During Sprint 3

During Sprint 3, I used ChatGPT to help translate the database concepts covered in lectures into practical MySQL code for my project. Topics such as ACID transactions, query execution and database security were introduced through their underlying concepts, but I needed additional guidance on how to apply them to my own database using SQL.

For example, I understood the purpose of atomicity and consistency, but used ChatGPT to help structure transactions that recorded part usage and updated inventory together using `START TRANSACTION`, `COMMIT` and `ROLLBACK`. ChatGPT also helped me understand `EXPLAIN` output, identify possible indexes, write permission statements using `GRANT` and `REVOKE`, and develop the maintenance evaluation query using date calculations and conditional logic.

ChatGPT assisted with generating and revising SQL scripts (including explicit foreign-key deletion clauses following TA feedback), suggesting test cases, troubleshooting errors, interpreting query results, and drafting the evidence documents, README and hypothetical Sprint 4 plan. I ran the SQL in MySQL Workbench, checked the actual results against the expected outcomes, and worked through the tests to understand how the code related to the concepts taught in CSC 370. For example, I verified that a rollback restored inventory and part usage, that unauthorized updates were rejected, and that the maintenance query correctly classified the four planned scenarios.

The main purpose of using AI was to bridge the gap between understanding the theory and applying it to a working database. The testing helped me see how the concepts behave in practice rather than relying solely on the generated code.

## References & Tools

- **CSC 370 course materials** – Database design and SQL concepts.
- **Lucidchart** – ER diagrams.
- **Canva** – Used to design and create the Sprint 3 evidence slides and presentation materials.
- **MySQL Workbench** – Database implementation and testing.
- **MySQL Reference Manual** – References for practical SQL implementation: [EXPLAIN](https://dev.mysql.com/doc/refman/8.4/en/explain.html), [multiple-column indexes](https://dev.mysql.com/doc/refman/8.4/en/multiple-column-indexes.html), [transaction statements](https://dev.mysql.com/doc/refman/8.4/en/commit.html), [GRANT](https://dev.mysql.com/doc/refman/8.4/en/grant.html), [REVOKE](https://dev.mysql.com/doc/refman/8.4/en/revoke.html), and [date and time functions](https://dev.mysql.com/doc/refman/8.4/en/date-and-time-functions.html), and [foreign-key constraints](https://dev.mysql.com/doc/refman/8.4/en/create-table-foreign-keys.html).
- **ChatGPT (OpenAI)** – Assisted with explaining database concepts, reviewing SQL and schema design, generating and revising SQL, suggesting tests, and drafting documentation. See the AI Usage During Sprint 3 section for details.

## Author

**Alex Martin**  
CSC 370 – Database Systems  
University of Victoria
