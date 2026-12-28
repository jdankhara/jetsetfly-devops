# Docker setup

## Containers
- web: PHP 8.2 with Apache, built from the Dockerfile
- db: MariaDB 10.11, with data kept in the dbdata volume

## How they connect
The web container reaches the database by the service name "db".
The password comes from a .env file that is not uploaded.

## Problems solved
- "Headers already sent" error: enabled PHP output buffering
- Table name case differences: set lower-case-table-names=1

## Demo data
jetsetfly.sql loads only when the database volume is new.
The demo-*.sql files are imported manually, once, in this order:
demo-data.sql, demo-seats.sql, demo-more.sql
