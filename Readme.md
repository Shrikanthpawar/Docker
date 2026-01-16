# 🐳 Multi-Service Test Infrastructure with Docker on AWS EC2

This project creates a full testing environment using Docker containers:
- PostgreSQL
- MySQL
- MongoDB
- Fake SMTP (MailHog)
- SQLite file-based test DB

## Features
- Bulk fake data generation (10k+ records)
- One-click startup using Docker Compose
- Developer-friendly URIs
- Ideal for PII scanning / QA testing

## Run
- docker compose up -d




 ## Architecture Diagram (Clean & Resume-Friendly)

Here is a clean ASCII diagram you can include in GitHub or resume:

                      +-----------------------+
                      |        AWS EC2        |
                      |   (Ubuntu + Docker)   |
                      +----------+------------+
                                 |
              ------------------------------------------------
              |                |                 |           |
     +--------v-------+ +------v-------+ +-------v------+ +--v--------+
     | PostgreSQL     | | MySQL         | | MongoDB       | | MailHog   |
     | (port 5432)    | | (port 3306)   | | (port 27017)  | | SMTP:1025 |
     | Fake Relational| | Fake Relational| | NoSQL Fake DB| | UI: 8025  |
     +--------+-------+ +--------+------+ +--------+------+ +-----------+
              |                |                 |                |
              ------------------------------------------------------------------
                                            |
                                 +----------v----------+
                                 |  Developers/Scanners |
                                 |  Use URIs to Test    |
                                 |  PII/Infra scenarios |
                                 +-----------------------+




🐳 Docker Compose: One-Click All Servers



Stop all services:
- docker compose down

Connection Details:
- PostgreSQL
- postgresql://postgres:Root@123@<"HOST">:5432/scan_pg

MySQL:
- mysql://root:Root@123@<"HOST">:3306/scan_mysql

MongoDB:
- mongodb://<"HOST">:27017

MailHog (SMTP):
- smtp://<"HOST">:1025


Mail UI:
- http://<"HOST">:8025


