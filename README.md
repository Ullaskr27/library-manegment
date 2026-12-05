# 📚 LibraryHub Pro 3.0

**An advanced Java-based Library Management System for managing books, students, loans and library operations from a responsive web dashboard.**

![Java 17](https://img.shields.io/badge/Java-17-orange) ![HTML5](https://img.shields.io/badge/HTML-5-E34F26) ![CSS3](https://img.shields.io/badge/CSS-3-1572B6) ![JavaScript](https://img.shields.io/badge/JavaScript-ES6-F7DF1E) ![Docker](https://img.shields.io/badge/Docker-Ready-2496ED) ![Render](https://img.shields.io/badge/Hosted%20on-Render-46E3B7)

**[Live Demo](https://library-manegment-system.onrender.com)** · **[GitHub Repository](https://github.com/Ullaskr27/library-manegment)**

> The live demo requires administrator credentials. Contact the project maintainer for an authorized demonstration. The free hosting instance may take some time to start after inactivity.

## Overview

LibraryHub Pro simplifies everyday library operations by providing a centralized interface for maintaining the book collection, registering students, tracking borrowed books, calculating overdue fines and exporting transaction records. It demonstrates Java object-oriented programming, HTTP API development, file persistence and cloud deployment without requiring npm, Maven or an external database.

## Key Features

| Module | Features |
| --- | --- |
| Dashboard | Library statistics, collection availability and reports |
| Book management | Add, edit, delete, search and filter books; manage categories, ISBNs and copies |
| Student management | Register, update and remove student records; maintain department and email details |
| Circulation | Issue, return and renew books; track due dates and available copies |
| Fine management | Automatically calculate overdue fines and manually record fine settlement |
| Transaction history | View borrowing history and export loan records to CSV |
| Authentication | Administrator login, server-side session management and secure cookies for HTTPS |
| User interface | Responsive layout with light and dark modes |
| Deployment | Java 17 Docker image and Render configuration; `/health` endpoint |

## Library Rules

- Standard borrowing period: **14 days**.
- Maximum active loans per student: **3**.
- Duplicate active loans for the same book are prevented.
- One renewal of **7 days** is allowed for active, non-overdue loans.
- Overdue fine: **₹5 per day**.
- Books and students referenced in loan history cannot be deleted.
- Fine settlement records payments manually; no online payment gateway is integrated.

## Technology Stack

| Layer | Technology |
| --- | --- |
| Frontend | HTML5, CSS3, vanilla JavaScript |
| Backend | Java 17, built-in `HttpServer` |
| API | HTTP endpoints returning JSON; form-encoded write requests |
| Data storage | Local serialized data file |
| Authentication | Administrator credentials supplied through environment variables; in-memory sessions |
| Deployment | Docker, Render |
| Version control | Git, GitHub |

## Architecture

```text
Browser (HTML / CSS / JavaScript)
              |
              | HTTP / JSON
              v
       Java HTTP Server
              |
   Authentication & Library Logic
              |
              v
      Local File Persistence
```

The frontend and API are served from the same Java application. The Java source contains the models, API handlers and library business rules.

## Repository Structure

```text
library-manegment/
└── LibraryHub-Advanced/
    ├── public/
    │   ├── index.html
    │   ├── style.css
    │   ├── app.js
    │   └── favicon.svg
    ├── src/
    │   └── Main.java
    ├── Dockerfile
    ├── render.yaml
    ├── run.bat
    ├── .dockerignore
    ├── .gitignore
    └── README.md
```

## Getting Started

### Prerequisites

- Java Development Kit (JDK) 17 or newer
- Git (for cloning)
- A browser and a terminal or VS Code

### Run locally on Windows

```powershell
git clone https://github.com/Ullaskr27/library-manegment.git
cd library-manegment/LibraryHub-Advanced
java -version
javac -version
.\run.bat
```

Open **http://localhost:8080** in your browser. Keep the terminal running while using the application. Press `Ctrl+C` to stop the server.

Local demo credentials (loopback only):

| Field | Value |
| --- | --- |
| Username | `admin` |
| Password | `admin123` |

For a different local port, run ` .\run.bat 8081` (without the leading space) and visit `http://localhost:8081`.

### Manual compilation (Windows PowerShell)

From `LibraryHub-Advanced`:

```powershell
New-Item -ItemType Directory -Force out | Out-Null
javac --release 17 -encoding UTF-8 -d out src/Main.java
java -cp out Main
```

### Run with Docker (optional)

From `LibraryHub-Advanced`, build the image:

```powershell
docker build -t libraryhub-pro .
```

For a local-only Docker test using an HTTP browser connection, supply a private password via an environment variable and disable secure cookies only for this test:

```powershell
$env:ADMIN_PASSWORD = Read-Host 'Enter a private password of at least 12 characters'
docker run --rm -p 127.0.0.1:10000:10000 -e ADMIN_PASSWORD -e SECURE_COOKIE=false libraryhub-pro
```

Visit `http://localhost:10000` and sign in using `admin` and your chosen password. Do not expose this local HTTP test publicly. Use HTTPS and secure cookies in cloud deployment.

## Deploy on Render

1. Sign in to [Render](https://dashboard.render.com/).
2. Create a **Web Service** and connect this GitHub repository.
3. Configure the service with the following settings.

| Setting | Value |
| --- | --- |
| Runtime | Docker |
| Branch | `main` |
| Root directory | `LibraryHub-Advanced` |
| Dockerfile path | `./Dockerfile` |
| Docker build context | `.` |
| Region | Singapore (or your preferred region) |
| Instance plan | Free for demonstration, if available |
| Health check path | `/health` |
| Docker command | Leave empty |

### Environment Variables

| Key | Value |
| --- | --- |
| `ADMIN_USERNAME` | `admin` |
| `ADMIN_PASSWORD` | **Your unique strong password (at least 12 characters)** |
| `HOST` | `0.0.0.0` |
| `PORT` | `10000` |
| `SECURE_COOKIE` | `true` |
| `LIBRARY_DATA_FILE` | `/tmp/libraryhub/library.bin` |

4. Save the environment variables and deploy the web service.
5. Open the HTTPS URL provided by Render and log in using the configured administrator credentials.

**Security:** Never commit real passwords or secret values to GitHub. The server deliberately refuses to start publicly if the administrator password is missing, is the default, or is shorter than 12 characters. No external API keys are needed.

## API Reference

Except for login and the public health endpoint, the API requires an authenticated session. Write requests use URL-encoded form fields.

| Method | Endpoint | Purpose |
| --- | --- | --- |
| GET | `/health` | Health check |
| POST | `/api/login` | Administrator authentication |
| POST | `/api/logout` | End the current session |
| GET | `/api/state` | Retrieve library dashboard and records |
| POST | `/api/book/save` | Create or update a book |
| POST | `/api/book/delete` | Delete a book without loan history |
| POST | `/api/student/save` | Create or update a student |
| POST | `/api/student/delete` | Delete a student without loan history |
| POST | `/api/loan/issue` | Issue a book |
| POST | `/api/loan/return` | Return a book |
| POST | `/api/loan/renew` | Renew a loan |
| POST | `/api/loan/pay` | Record settlement of a finalized fine |
| GET | `/api/export` | Download loan history as CSV |

## Troubleshooting

| Problem | Solution |
| --- | --- |
| `ERR_CONNECTION_REFUSED` locally | Start `run.bat` and open the port printed in the terminal. |
| `run.bat` not found | Enter the `LibraryHub-Advanced` directory before running it. |
| `ADMIN_PASSWORD` startup error | Add a separate `ADMIN_PASSWORD` environment variable with a unique password of at least 12 characters, save and redeploy. |
| Dockerfile not found | Set the Render root directory to `LibraryHub-Advanced`. |
| HEAD request / stream closed warning | A known HTTP response handling issue in the deployed version; handle HEAD without writing a response body in `Main.send()`. |

## Data Storage and Limitations

- Local records are saved in `data/library.bin`. Back up this file before replacing the local project.
- This version uses a different serialized format from the earlier LibraryHub implementation; do not reuse the old data file.
- Render free instances use ephemeral storage. Records and login sessions can be lost after restarts or redeployments.
- The system is intended for an academic demonstration and is not a production security-audited application. Use fictional student records only.
- For permanent storage, migrate to a database or configure a supported persistent disk and update `LIBRARY_DATA_FILE`.

## Project Status and Future Enhancements

The Java application has started successfully locally, and Render deployment logs confirm that the service went live. Full live browser feature verification is still required.

Planned enhancements:

- Persistent PostgreSQL or MySQL database
- Separate student and librarian accounts
- Book reservations and waiting lists
- QR code or barcode-based book identification
- Overdue email notifications
- Enhanced reporting and analytics
- Automated integration tests and CI

## Author

**Ullas K R** — Computer Science and Engineering student

GitHub: [Ullaskr27](https://github.com/Ullaskr27)

Developed as a Java OOP mini project to demonstrate full-stack development, library business logic and cloud deployment.

---

If you find this project useful, consider starring the repository on GitHub.
