# LibraryHub Pro 3.0
Java 17 library management web application with a responsive HTML/CSS/JavaScript dashboard. No npm or Maven needed.

## Run on Windows
Install JDK 17 or newer, extract the ZIP, open the extracted project folder in VS Code, then run `java -version`, `javac -version`, and ` .\run.bat` (without the leading space). Visit http://localhost:8080. Local demo login: admin / admin123. For another port run `.\run.bat 8081`. Stop with Ctrl+C.

## Deploy on Render
1. Create a new GitHub repository and push this folder (including Dockerfile and render.yaml).
2. In Render select New > Web Service, connect the repository, choose Docker runtime, branch main, Dockerfile path ./Dockerfile, and a suitable instance plan. Alternatively use New > Blueprint with render.yaml.
3. Set ADMIN_PASSWORD to a unique strong password of at least 12 characters; never commit it. ADMIN_USERNAME defaults to admin. Docker defaults HOST=0.0.0.0, PORT=10000, SECURE_COOKIE=true, LIBRARY_DATA_FILE=/tmp/libraryhub/library.bin. Health check path: /health.
4. Deploy and open the generated HTTPS URL. Sign in using your configured credentials. If startup fails, inspect runtime logs.

## Features
Book and student CRUD, category/search filters, availability, circulation, 14-day loans, maximum three active loans per student, one seven-day renewal, overdue fines at INR 5/day, manual fine settlement, CSV export, reports, dark mode and dashboard. The Java server serves the frontend and API together.

## Data and limitations
This is a new implementation, not a byte-for-byte copy of the previous website. Do not copy the old serialized library.bin into this version; the format differs. Local data is saved in data/library.bin. Render free instances have ephemeral storage; records and sessions can disappear on restart or redeploy. Use only fictional data for demos. For durable data use a persistent disk on a compatible plan with LIBRARY_DATA_FILE set to a path on that disk, or migrate to a database. This is a college demonstration, not a production security-audited system. Fine settlement records payment manually; no payment gateway is integrated.
