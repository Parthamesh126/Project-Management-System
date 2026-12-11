# Project Management System

Historical collaborative academic application developed during the **C-DAC PG-DAC program in 2023**. Preserved for academic and historical reference; this is not the currently maintained cloud-hosted version.

## Original development team

- Prathmesh Kanher
- Shivam Kalbande
- Pratik Anwane
- Prathmesh Raipurkar

All four members contributed to the original academic project.

## Original application

A React interface communicates with an Express REST API and a MySQL database. Administrators can log in, view administrator/employee counts, list employees, create employees with an image, assign a project through the employee edit form, and delete employees. Employees can log in and view their details and assigned project. The project-details page contains static demonstration content; there is no separate project-management table or project CRUD API in the recovered source.

The original Bootstrap layout, administrator and employee screens, CSS, routes, local image handling and authentication implementation are preserved. The edit form displays several fields, but the original update API saves only the project field.

## Technology and structure

- React 18.2, React Router 6.15, Axios 1.4, Bootstrap 5.3.1, Bootstrap Icons 1.10.5.
- Vite 4.4.9 resolved by the recovered frontend lockfile; manifest range ^4.4.5.
- Node.js/CommonJS, Express 4.18.2, mysql 2.18.1, bcrypt 5.1.1, jsonwebtoken 9.0.1, cookie-parser, CORS, Multer 1.4.5-lts.1, nodemon.
- Original package manifests and lockfiles are preserved; no dependency upgrade was performed.

```text
frontend/
  src/                 Original React components, styles and UI images
  public/              Original Vite asset
  package.json
  package-lock.json
Server/
  server.js            Original Express API, MySQL connection and authentication
  public/images/       Local uploads (historical employee photographs excluded)
  package.json
  package-lock.json

```

## Local installation and MySQL setup

The exact original Node.js release was not recorded. The Vite 4 package declares Node ^14.18.0 || >=16.0.0; that is a dependency engine requirement, not proof that every dependency runs on every matching release. Backend bcrypt requires a compatible native binary or local build toolchain. Use the supplied lockfiles and do not upgrade them automatically.

1. Install dependencies independently: run npm ci in frontend and in Server.
2. Provision a **separate isolated local MySQL instance**. The original connection uses localhost:3306, user root and database signup. Do not use the Teamspace database.
3. An authentic original SQL schema/dump was **not recovered**. Complete database-backed setup therefore remains blocked pending the original schema. No inferred schema is presented as historical source. The source queries tables user and employee. It references user columns id, email, password and employee columns id, name, email, password, address, project, image, Gender, role. Types, indexes, constraints and relationships cannot be established from these queries alone.
4. In a private local copy of Server/server.js, replace REPLACE_WITH_LOCAL_MYSQL_PASSWORD and all three REPLACE_WITH_LOCAL_JWT_SECRET placeholders with values for your isolated environment. The public copy deliberately contains no usable historical credentials. The original server does not load .env files.
5. Once the authentic schema and synthetic accounts are available, run npm start from Server (original nodemon command; API port 8075).
6. Run npm run dev from frontend and open http://localhost:5173. The original frontend uses http://localhost:8075; CORS expects frontend port 5173.

Administrator login directly compares the supplied password with user.password. Employee creation hashes passwords with bcrypt. Do not import real employee records or historical passwords for testing. Use synthetic images in Server/public/images.

## Historical limitations

- Employee list/detail/create/update/delete and count APIs lack authorization middleware; only /dashboard uses verifyUser.
- Administrator passwords are compared directly; cookies omit modern security flags; the original JWT implementation uses a shared hardcoded value (replaced by a placeholder here).
- Employee queries return all columns, including password hashes.
- Uploads lack explicit file-type and size restrictions, and employee creation assumes a file was supplied.
- Employee editing saves only project; Gender/gender naming is inconsistent in the edit form.
- EmployeeDetail has an effect without a dependency array and an Edit button without a handler.
- Project details are static demo content; some JSX uses class/for attributes and duplicate keys.
- Dependencies are historical. No security fixes, architecture changes or modernization were applied; this repository is not production-ready.

## Verification on 11 December 2026

With Node.js 24.22.1 and npm 11.19.1, the unchanged frontend lockfile installed successfully and the Vite production build passed. A loopback-only development server returned HTTP 200 for /start on isolated port 15173 and was stopped afterward. Backend JavaScript syntax checking passed. The build reported the historical duplicate Gender key. Browser interactions, visual rendering, backend startup, database connectivity, login, employee CRUD, assignments, uploads and full integration were not verified. The original SQL schema is missing.

## Recovery provenance and privacy

Recovered from the local Project Cdac.zip (filesystem modification date 14 September 2023), corroborated by the frontend in local commit 45dae4d4050f1ed595b58f281e180279914b176d and backend tree 575a4219de0ab3d1247792c2bc46a1b2a3b76f5d. Application-code differences between these sources are whitespace only. The local commit itself is dated February 2024; it is not claimed to be a 2023 commit.

The untouched historical extraction and full original-directory backup remain private and outside this repository. The public copy replaces one MySQL password and three JWT-secret occurrences with placeholders; excludes historical employee photographs, generated dependencies, IDE settings, backups and archives; adds an upload-directory placeholder and this documentation. Original UI background images and SVG assets are retained. Original screenshots were not identified with sufficient provenance for publication. No SQL file from the 2026 modernization is represented as original.

Existing photographs remain in earlier remote commits. Removing them from the latest tree does not erase history. Any history cleanup requires separate approval.

## Modernized Teamspace

Prathmesh Kanher independently undertook the modernization in December 2026 using AI-assisted development.

- [Modernized repository](https://github.com/Parthamesh126/teamspace-project-management-system)
- [Modernized live application](https://teamspace-project-management-system.onrender.com/)

The historical project remains a four-member collaborative academic project.
