# Task Management System

A responsive Java web application for organizing personal tasks, setting priorities and deadlines, and tracking progress. Built as a full-stack case study using Jakarta Servlets, JSP, JDBC and MySQL.

## Features

- **Authentication:** user registration, login, BCrypt password hashing and session-based logout.
- **Dashboard:** dynamic counts for total, pending, in-progress and completed tasks.
- **Task management:** create, view, edit and delete personal tasks; assign priority, status and an optional due date.
- **Filtering:** filter the task list by status and priority.
- **Responsive interface:** full-width dashboard, centered status cards, split-screen login and registration, collapsible profile and task navigation, and a shared sticky footer.
- **Application safeguards:** server-side validation, prepared SQL statements, user-specific task ownership checks and CSRF tokens for form submissions.

## Technology Stack

| Layer | Technology |
|---|---|
| Language | Java (JDK 25) |
| Server | Apache Tomcat 11 |
| Web APIs | Jakarta Servlet 6.1 runtime, Jakarta Pages 4.0, Jakarta Tags 3.0 |
| Project | Eclipse Dynamic Web Project, Dynamic Web Module 5.0 |
| Frontend | JSP, JSTL, HTML5, Bootstrap 5.3.3, Bootstrap Icons 1.11.3, JavaScript |
| Database | MySQL |
| Database access | JDBC |
| Password hashing | jBCrypt |
| Dependencies | Manually managed JAR files (no Maven) |

## Application Structure

The application separates request handling, database operations, data models and JSP presentation.

```text
Browser
   |
Jakarta Servlet Controller / Authentication Filter
   |
DAO (JDBC and prepared statements)
   |
MySQL Database

Servlet Controller -> JSP / JSTL -> Browser
```

```text
TaskManagementSystem/
├── src/main/java/
│   └── com/taskmanagement/
│       ├── model/
│       ├── dao/
│       ├── controller/
│       ├── filter/
│       └── util/
├── src/main/webapp/
│   ├── index.jsp
│   ├── assets/
│   │   └── js/script.js
│   └── WEB-INF/
│       ├── lib/
│       ├── views/
│       │   ├── auth/
│       │   │   ├── login.jsp
│       │   │   └── register.jsp
│       │   ├── tasks/
│       │   │   ├── create-task.jsp
│       │   │   ├── view-tasks.jsp
│       │   │   └── update-task.jsp
│       │   ├── common/
│       │   │   ├── navbar.jspf
│       │   │   ├── sidebar.jspf
│       │   │   └── footer.jspf
│       │   └── dashboard.jsp
│       └── web.xml
├── sql/
│   └── schema.sql
└── README.md
```

## Getting Started

### 1. Prerequisites

- JDK 25
- Apache Tomcat 11
- Eclipse IDE with Enterprise Java and Web Developer tools
- MySQL Server

### 2. Database Setup

Execute [sql/schema.sql](sql/schema.sql) in MySQL. This creates the database and tables if they do not already exist. It does not delete existing data or insert sample accounts.

### 3. Configure the Project in Eclipse

1. Import the repository using **File > Import > General > Existing Projects into Workspace**.
2. Configure Apache Tomcat 11 as the target server runtime.
3. Ensure that the following compatible libraries are available in `src/main/webapp/WEB-INF/lib`: MySQL Connector/J, Jakarta JSTL API, Jakarta JSTL implementation and jBCrypt.
4. Do not include duplicate Servlet, JSP or EL API JARs; Tomcat supplies these at runtime.

### 4. Database Credentials

The database connection reads credentials from environment variables. Configure these values in the Tomcat launch configuration in Eclipse.

| Variable | Example value |
|---|---|
| `DB_URL` | `jdbc:mysql://localhost:3306/task_management_db` |
| `DB_USER` | Your MySQL username |
| `DB_PASSWORD` | Your MySQL password (private) |

Adjust the MySQL port if required. Never commit actual credentials or launch configuration files containing secrets.

### 5. Run the Application

Add the project to Tomcat in Eclipse, publish it and start the server.

Open:

```text
http://localhost:8087/TaskManagementSystem/
```

Adjust the port and context path to match your local server. Register a new account and sign in. Bootstrap and Bootstrap Icons use a CDN, so an internet connection is needed for those frontend dependencies.

## Application Routes

| Route | HTTP Methods | Purpose |
|---|---|---|
| `/register` | GET, POST | Register a user |
| `/login` | GET, POST | Authenticate a user |
| `/dashboard` | GET | Display task statistics |
| `/tasks` | GET | View and filter personal tasks |
| `/tasks/create` | GET, POST | Create a task |
| `/tasks/edit` | GET, POST | Retrieve and update a task by ID |
| `/tasks/delete` | POST | Delete a task |
| `/logout` | POST | Invalidate the current session |

Routes are relative to the application context path. Dashboard and task routes require an authenticated session.

## Database Design

The database is named `task_management_db`.

- **users:** `user_id`, `full_name`, `email` (unique), `password_hash`, `created_at`.
- **tasks:** `task_id`, `user_id`, `title`, `description`, `priority`, `status`, `due_date`, `created_at`, `updated_at`.

One user can own multiple tasks. The tasks table references the users table through a foreign key.

| Priority | Status |
|---|---|
| LOW | PENDING |
| MEDIUM | IN_PROGRESS |
| HIGH | COMPLETED |

Priority and status are independent fields.

## Screenshots

### Home Page
![Home Page](docs/screenshots/home.png)

### User Login
![Login Page](docs/screenshots/login.png)

### User Registration
![Registration](docs/screenshots/registration.png)

### Dashboard
![Dashboard](docs/screenshots/dashboard.png)

### Sidebar Navigation
![Sidebar](docs/screenshots/sidebar.png)

### View Tasks
![View Tasks](docs/screenshots/view-tasks.png)

### Create Task
![Create Task](docs/screenshots/create-task.png)

### Update Task
![Update Task](docs/screenshots/update-task.png)

## Manual Verification

- Register, sign in and reject invalid credentials or duplicate registrations.
- Create, view, edit, filter and delete tasks.
- Confirm dashboard counts match the authenticated user's tasks.
- Verify that another user cannot access tasks they do not own.
- Check CSRF protection, logout and access to protected pages.
- Verify task data persists after restarting the server.
- Check responsive layouts and sidebar interactions.

## Limitations and Future Improvements

This is a learning project, not a production-ready deployment. Filtering currently takes place in Java after retrieving the authenticated user's tasks; deletion is permanent.

Possible future enhancements include SQL-side filtering and pagination, connection pooling, automated verification, reminders, and production deployment hardening.

## Author

**Pathipati Vijayendra**

- [GitHub](https://github.com/PVIJAYENDRA)
- [LinkedIn](https://www.linkedin.com/in/vijayendra2004/)
