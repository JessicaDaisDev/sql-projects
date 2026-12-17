# SQL & MySQL Portfolio

## Overview

A hands-on relational database portfolio demonstrating SQL development,
database management, data validation, and technical troubleshooting.

This project builds upon skills I developed during an accelerated
Introduction to SQL course at Red Rocks Community College. I expanded
those skills through a fictional retail database, practical SQL exercises,
database testing, and defect investigation.

## Technical Skills

- SQL and MySQL
- Relational database design
- Primary and foreign keys
- CRUD operations
- INNER JOIN and LEFT JOIN
- Subqueries and aggregate functions
- Database schema management
- Views and indexes
- Stored procedures and triggers
- Transactions and rollbacks
- Data validation and defect investigation
- Git version control
- Docker container configuration

## Portfolio Structure

| Section | Focus |
|---|---|
| [Database Setup](00-setup/) | Database schema and sample data |
| [Query Fundamentals](01-query-fundamentals/) | Filtering, sorting, calculations, and aggregation |
| [Joins and Subqueries](02-joins-and-subqueries/) | Retrieving data across relational tables |
| [Database Management](03-database-management/) | CRUD operations, schema modification, and transactions |
| [Views and Indexes](04-views-and-indexes/) | Reusable queries and execution plans |
| [Procedures and Triggers](05-procedures-and-triggers/) | Database programming and automation |
| [Troubleshooting and QA](06-troubleshooting/) | Defect reproduction, validation, and data restoration |

## Database Design

The sample retail database contains four relational tables:

- Customers
- Products
- Orders
- Order Items

All sample records are fictional and were created for this portfolio.

## Development Environment

- MySQL Community Server 8.4.13
- Docker
- GitHub Codespaces
- Visual Studio Code
- Git

## Running the Project

The SQL scripts can be executed using the MySQL command-line client.
The setup script requires a fresh database.

### Docker Setup

From the repository root, create an isolated MySQL container:

```bash
read -rsp "Enter a temporary MySQL password: " MYSQL_ROOT_PASSWORD; echo
export MYSQL_ROOT_PASSWORD

docker run --name portfolio-mysql --env MYSQL_ROOT_PASSWORD --detach mysql:8.4

unset MYSQL_ROOT_PASSWORD
```

Wait for MySQL to initialize. Copy the SQL files into the container:

```bash
docker cp 00-setup/setup.sql portfolio-mysql:/tmp/setup.sql
docker cp 01-query-fundamentals portfolio-mysql:/tmp/
docker cp 02-joins-and-subqueries portfolio-mysql:/tmp/
docker cp 03-database-management portfolio-mysql:/tmp/
docker cp 04-views-and-indexes portfolio-mysql:/tmp/
docker cp 05-procedures-and-triggers portfolio-mysql:/tmp/
docker cp 06-troubleshooting portfolio-mysql:/tmp/
```

Connect to MySQL using the temporary password:

```bash
docker exec -it portfolio-mysql mysql -u root -p
```

Execute the following scripts in order from the MySQL client:

```sql
SOURCE /tmp/setup.sql
SOURCE /tmp/01-query-fundamentals/queries.sql
SOURCE /tmp/02-joins-and-subqueries/queries.sql
SOURCE /tmp/03-database-management/crud-and-transactions.sql
SOURCE /tmp/04-views-and-indexes/views-and-indexes.sql
SOURCE /tmp/05-procedures-and-triggers/procedures-and-triggers.sql
SOURCE /tmp/06-troubleshooting/reproduce-price-update.sql
```

The root account is used only for this isolated development environment.
No database ports are published to the host.

## Testing and Validation

All seven portfolio sections were manually executed and validated against
expected results using MySQL 8.4.13.

| Validation | Result |
|---|---|
| Database schema and seed record counts | Passed |
| Query filtering and aggregation | Passed |
| Joins and subqueries | Passed |
| CRUD operations and transaction rollback | Passed |
| Views and index cleanup | Passed |
| Stored procedures and trigger behavior | Passed |
| Defect reproduction and data restoration | Passed |

The troubleshooting script intentionally produces a FAIL result when
detecting a repeated price increase, followed by a PASS result after
restoration.

## Troubleshooting Highlights

During portfolio testing, I identified and corrected two issues:

- **Temporary table execution order:** Repositioned a price update
  and its verification query before temporary table cleanup.

- **Monetary precision:** Investigated MySQL truncation notes and
  explicitly applied ROUND() to calculated prices.

Both corrections were retested successfully.

Additional troubleshooting documentation:

- [Repeated Price Update Case Study](06-troubleshooting/repeated-price-update.md)
- [Reproducible SQL Test Case](06-troubleshooting/reproduce-price-update.sql)

## Project Limitations

The database uses a small fictional dataset for learning and validation.
The index demonstrations illustrate query execution plans rather than
large-scale performance benchmarks.

## Development Approach

I developed this portfolio through hands-on exercises, independent
SQL challenges, and AI-assisted learning and code review. I personally
executed, debugged, and validated the scripts to strengthen my
understanding of the underlying concepts.

## Connect With Me

- [LinkedIn](https://linkedin.com/in/jessica-dais-64ab1546/)
- [GitHub Profile](https://github.com/JessicaDaisDev)