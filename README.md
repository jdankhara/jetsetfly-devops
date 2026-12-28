# JetSetFly DevOps

A third-party PHP and MariaDB flight reservation application,
used as the base for my DevOps practice.

## My work
- Dockerfile and Docker Compose setup (web and database containers)
- Database password moved out of the code into a .env file
- Personal data removed; the SQL file contains table structure only

## Run
1. Create .env with: DB_PASSWORD=choose_a_password
2. docker compose up -d --build
3. Open http://localhost/gm_final/homepagewl.php
