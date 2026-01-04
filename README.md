# Municipality Facilities and Activities Database

This project is an Oracle SQL database that models provinces, municipalities,
facilities, rooms, and activities. It demonstrates relational database design,
data population using sequences, analytical queries, and a stored procedure
for reporting capacity utilization per province.

## Database Technology
- Oracle SQL / PL/SQL

## Entities
- Provinces
- Municipalities
- Facilities
- Rooms
- Activities
- Room usage dates

## Features
- Normalized relational schema with foreign key constraints
- Oracle sequences for primary key generation
- Sample data for testing
- Analytical SQL queries using joins and subqueries
- Stored procedure to calculate province capacity utilization

## File Structure
- schema.sql - Table definitions and sequences
- seed.sql - Sample data inserts
- queries.sql - Analytical SELECT queries
- procedures.sql - Stored procedure definitions
- run.sql - Executes stored procedures


## Execution Order
Run the files in the following order:

1. `schema.sql`
2. `seed.sql`
3. `procedures.sql`
4. `run.sql`

## Stored Procedure
**Province_Capacity_Utilization_procedure**

Calculates, per province:
- Total number of facilities
- Total facility capacity
- Total number of activities
- Capacity utilization percentage

Results are displayed using `DBMS_OUTPUT`.

## Notes
- All data used in this project is sample data.
- The project is intended for academic and learning purposes.

