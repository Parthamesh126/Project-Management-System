# Project Management System

A collaborative project developed during the **C-DAC PG-DAC program in 2023**, using React, Node.js, Express and MySQL/MariaDB.

The application provides separate administrator and employee interfaces for employee management and project assignment. This repository contains the original academic version; the separately maintained cloud application is [Teamspace](https://github.com/Parthamesh126/teamspace-project-management-system).

## Development team

- Prathmesh Kanher
- Shivam Kalbande
- Pratik Anwane
- Prathmesh Raipurkar

All four members contributed to the original collaborative academic project.

## Features

- Separate administrator and employee login screens.
- Administrator dashboard with administrator and employee counts.
- Employee registration with profile image upload.
- Employee listing, detail views and deletion.
- Project assignment through the employee edit screen.
- Employee dashboard displaying personal details and assigned project.
- Static project-information page.

## Technology stack

| Layer | Technologies |
| --- | --- |
| Frontend | React 18.2, React Router 6, Bootstrap 5, Bootstrap Icons, Axios |
| Build tooling | Vite 4, ESLint |
| Backend | Node.js, Express 4, nodemon |
| Database | MySQL-compatible database; original XAMPP installation uses MariaDB 10.4.28 |
| Authentication | JSON Web Tokens, cookies, bcrypt for employee passwords |
| Image handling | Multer and local file storage |

The React frontend calls the Express API on port 8075. Express accesses the signup database and serves uploaded images from Server/public/images.

## Project structure

~~~text
frontend/
  src/                 React screens, styles and UI assets
  public/              Static assets
  package.json
  package-lock.json
Server/
  server.js            Express routes and database connection
  database.sql         Database and table definitions, without records
  public/images/       Local image uploads
  package.json
  package-lock.json
~~~

## Database structure

Database name: **signup**. Both tables use InnoDB, utf8mb4 and utf8mb4_general_ci. The SQL definitions are in [Server/database.sql](Server/database.sql).

### user

| Column | Type | Details |
| --- | --- | --- |
| id | INT(11) | Primary key; supplied explicitly, not auto-incremented |
| email | VARCHAR(30) | Required |
| password | VARCHAR(30) | Required; original administrator login compares this value directly |

### employee

| Column | Type | Details |
| --- | --- | --- |
| id | INT(11) | Auto-increment primary key |
| name | VARCHAR(30) | Required |
| email | VARCHAR(40) | Required |
| password | VARCHAR(120) | Required; stores a bcrypt hash |
| address | VARCHAR(120) | Required |
| project | VARCHAR(60) | Required; assigned project name |
| image | INT(50) | Original type; see compatibility note below |
| Date of Joining | VARCHAR(50) | Required; defaults to current_timestamp() |
| Date of Birth | VARCHAR(50) | Required; defaults to current_timestamp() |
| Gender | VARCHAR(11) | Required |
| role | VARCHAR(30) | Required |

There are no foreign keys, separate project tables or unique email indexes in these definitions. Project assignment is stored directly in employee.project. The date column names contain spaces and must be quoted with backticks in SQL.

## Local setup

### 1. Prerequisites

Install Node.js/npm and a separate local MySQL-compatible database instance. MariaDB 10.4.28 matches the original XAMPP database server; compatibility with other MySQL/MariaDB releases has not been fully tested. The frontend has been built successfully on Node.js 24.22.1. Backend bcrypt 5.1.1 needs a compatible native binary or build toolchain.

### 2. Install dependencies

Run in separate terminals from the repository root:

~~~powershell
cd frontend
npm ci
~~~

~~~powershell
cd Server
npm ci
~~~

### 3. Create the database

Use an empty, isolated local database instance. From its MySQL/MariaDB client, run:

~~~sql
SOURCE D:/path/to/Project-Management-System/Server/database.sql;
~~~

Replace the path with your checkout location. The script creates signup and its tables. It contains no employee records, login accounts, passwords, DROP statements or account-management commands. It does not replace existing tables; importing it where the tables already exist reports an error.

For a local administrator login, add a synthetic account to the user table using an explicit unused id, an email and a local-only password. The original login compares passwords directly; use no real or reused credentials. The application has no administrator-registration screen. Employee creation hashes its password with bcrypt.

### 4. Configure the backend

In your private local Server/server.js, configure the database connection. The default host is localhost, port 3306, database signup and user root. Replace REPLACE_WITH_LOCAL_MYSQL_PASSWORD with your local database password. Replace all three REPLACE_WITH_LOCAL_JWT_SECRET values with the same locally chosen secret. Keep credentials out of Git. This version does not automatically load .env files.

### 5. Start the application

From Server:

~~~powershell
npm start
~~~

From frontend:

~~~powershell
npm run dev
~~~

Open http://localhost:5173. The API listens at http://localhost:8075. Keep the frontend on port 5173 to match the original CORS configuration.

## Academic-version limitations

- The original employee.image column is INT(50), while the upload route supplies a filename. Strict database mode can reject employee creation; permissive mode can coerce the filename and break image display. The supplied schema retains that original definition.
- The employee edit form displays multiple fields, but the update endpoint saves only project. The date columns are not used by the active forms.
- The project-information screen is static, and the employee Edit button has no handler.
- Several employee endpoints do not enforce authentication or authorization. Administrator passwords are compared directly, and authentication cookies lack security flags appropriate for a production application.
- The frontend build reports a duplicate Gender key. Full database-backed login, employee operations and image handling have not been verified end to end.

This is an academic project for local study and reference, not a production deployment.

## Teamspace

Prathmesh Kanher independently modernized the application in December 2026 using AI-assisted development.

- [Teamspace repository](https://github.com/Parthamesh126/teamspace-project-management-system)
- [Teamspace live application](https://teamspace-project-management-system.onrender.com/)
