# JetSetFly DevOps documentation

By Jaydip Dankhara. The application is third-party PHP code. My work is the containerization and deployment.

## Architecture
Browser -> AWS EC2 (Ubuntu 24.04, t3.micro, us-east-1) -> web container (PHP 8.2, Apache) -> db container (MariaDB 10.11, dbdata volume)

## Files
| File | Purpose |
|---|---|
| Dockerfile | Builds the web image with mysqli and pdo_mysql, sets PHP options |
| docker-compose.yml | Runs the web and database containers |
| .env (not uploaded) | Database password |
| terraform/main.tf | EC2 instance and security group |
| jetsetfly.sql | Table structure, loaded when the database volume is new |
| demo-data.sql | Demo airlines, flights, seats and prices |

## Run locally
1. Create `.env` containing `DB_PASSWORD=your_password`
2. `docker compose up -d --build`
3. Wait about 30 seconds, then load the demo data once:
   `docker compose exec -T db sh -c 'mariadb -uroot -p"$MARIADB_ROOT_PASSWORD" jetsetfly' < demo-data.sql`
4. Open http://localhost/gm_final/homepagewl.php

## Deploy on AWS
Needs AWS CLI, Terraform, an IAM user with EC2 access and an EC2 key pair named `jetsetfly`.
1. `export TF_VAR_my_ip="$(curl -4 -s https://checkip.amazonaws.com)/32"`
2. `cd terraform && terraform init && terraform apply`
3. From the repo root: `git archive HEAD | ssh -i ~/.ssh/jetsetfly ubuntu@SERVER_IP 'mkdir -p app && tar -x -C app'`
4. On the server, follow "Run locally" inside `app`
5. When finished: `terraform destroy`

## Security choices
- Ports 22 and 80 opened only to my own IP address
- SSH key login; password and Terraform state kept out of Git
- Server, access key and IAM user removed after testing

## Problems I solved
| Problem | Cause | Fix |
|---|---|---|
| "Headers already sent" | PHP printed output before redirecting | output_buffering=On in the Dockerfile |
| SSH and website timed out | My public IP changed | Re-ran terraform apply with the new IP |
| Flight search found nothing | Code searches airport codes (BOM), data held city names | Stored airport codes |
| No classes matched | Code expects "Economy Class", data held "Economy" | Corrected class names |
| Departure and arrival reversed | The app reads the two time columns the other way round | Corrected the demo data |

## What was tested
- AWS: containers running, website, registration and login
- Local Docker: flight search, preview, test-card payment page and e-ticket

## Limitations
No HTTPS, no automated CI/CD, and the app passes the username in the URL.
