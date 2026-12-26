# Patient Management System - Cura

## Tech Stack
- **Backend**: Java 21, Spring Boot 3.5.14 (Maven), Spring Web, Spring Data JPA, Validation, Lombok optional
- **Database**: PostgreSQL (patient_db)
- **Frontend**: Angular (latest stable), standalone components, Router, HttpClient, Reactive Forms
- **Styling**: Angular Material or Bootstrap, Google Fonts (Poppins/Inter)

## Project Name
- **Cura** | Tagline: "Quality care, without the wait"
- Logo: rounded square deep teal with white heartbeat/C inside
- Favicon: logo-icon.svg, logo-full.svg, favicon (SVG/ICO/32x32 PNG)

## Order of Work
1. Patient CRUD with search & pagination
2. Doctor CRUD
3. Appointment booking with double-booking check
4. Medical records & prescriptions
5. Dashboard with stats & chart
6. Login for admin/receptionist
7. Smart Queue & Token System (last)

## Git Rules
- Work on main branch only
- No extra branches, no pull requests
- After every working module: commit with short clear message (e.g. "feat: add patient CRUD endpoints")
- Push to GitHub right after each commit
- First commit: "initial commit existing code"
- Never commit secrets, node_modules, target, IDE files
- .gitignore for target, node_modules, IDE folders

## Token Saving Rules (Critical)
- Do not re-read files already read in this session
- Never print or paste whole files - show only changed lines or one-line summary
- Do not explain code line by line - give 2-3 line summary after each step
- Do not run full build/test suite after every tiny change - run once at end of each module
- Use search/grep to find exact file/class instead of opening many files
- Do not create extra documentation, comments on every line, or unused helper classes
- Generate repetitive code (CRUD for similar entities) in one go, not one file per message
- Keep replies short - no long plans or apologies
- Ask only if truly blocked - otherwise choose sensible default and note in README
- If context is long, summarise progress in PROGRESS.md and continue from it

## Progress Tracking
- Read PROGRESS.md at the start of every new session
- Create PROGRESS.md as described in the instructions
- Report each finished module in 3-4 lines: what was built, how it was verified, what is next

## Quality Bar
- Code quality judged as if senior engineers will review it
- Must compile without warnings, pass every test
- Follow one consistent style, no dead code, easy to read
- Application must start with one command and work on first run on fresh machine with README steps
- Seed data so demo is not empty
- Full end-to-end flow must work before final commit

## API Contract
- Backend built first and tested
- Angular built against docs/API.md so two sides always match
- If endpoint changes, update docs/API.md in same commit
- Angular models and Java DTOs must use exactly the same field names
- Use DTOs for all request/response bodies - never expose entities directly
- Jackson: dates as ISO strings (yyyy-MM-dd and HH:mm), not timestamps
- Ignore unknown properties, skip null fields in responses
- Avoid infinite JSON loops between Patient, Appointment, Doctor - use DTOs or JsonIgnore
- Handle bad JSON with clean 400 response, not stack trace
- CORS allows only http://localhost:4200, not star
- Never return password field in any API response
- Global exception handler: 404 for not found, 400 for validation errors, clean JSON errors

## Endpoints (REST, under /api)

**Patients:**
- POST /api/patients - add patient
- GET /api/patients - list all, optional search by name, pagination
- GET /api/patients/{id} - get one
- PUT /api/patients/{id} - update
- DELETE /api/patients/{id} - delete

**Doctors:**
- Full CRUD at /api/doctors

**Appointments:**
- POST /api/appointments - book (with double-booking check)
- GET /api/appointments - list, filter by status or date
- GET /api/appointments/patient/{patientId} - list by patient
- PUT /api/appointments/{id}/status - change status
- DELETE /api/appointments/{id}

**Medical Records:**
- POST /api/records - add record
- GET /api/records/patient/{patientId} - full history

**Dashboard:**
- GET /api/dashboard/stats - total patients, total doctors, today's appointments, completed count, cancelled count

## Roles & Permissions (Spring Security)
- **ADMIN**: Hospital stats, appointments per day chart, doctors by specialization, recent activity log, add/manage doctors/receptionists/users, activate/suspend accounts, view all reports, manage departments
- **Doctor**: Today's appointments, patient count, pending consultations, availability toggle; See own appointments; Open patient chart with allergies/past prescriptions; Write diagnosis/prescription; Mark appointment completed; Set weekly availability
- **Receptionist**: Today's schedule, check-ins, walk-in list; Register patients; Book/reschedule/cancel appointments; Check patients in; Generate bills; Write prescriptions; Manage users
- **Patient**: Upcoming/Completed/Cancelled appointments; Own prescriptions and medical history (PDF download); Own bills (paid/unpaid); Book/cancel own appointment; Rate doctor after completed visit (1-5 stars + optional comment)

## Security Requirements (Do Every Point)
- Hash all passwords with BCrypt - never store/log plain text
- Password rules: minimum 8 chars, at least 1 letter + 1 number; validate on backend and frontend
- Lock account 15 mins after 5 wrong password attempts
- Login returns signed JWT, expiry 1 hour, secret key in application.properties not in code
- Public patient self-registration creates only PATIENT role - nobody can pick their own role
- Never return password field in any API response
- Logout clears token on frontend; Angular auto-logs out when token expires
- Use Spring Security with role-based access: @PreAuthorize on every controller method
- Check ownership NOT only role - patient can read ONLY their own data
- Return 401 when not logged in, 403 when role not allowed
- Angular route guards for each role + HTTP interceptor that adds token + handles 401 by redirecting to login
- Never trust frontend - every rule must also be enforced in backend
- Validate every request body with Bean Validation - reject bad input with 400
- Use JPA repositories/parameterized queries only - no string concatenated SQL
- Angular escapes output by default - do not use innerHTML with user data (XSS)
- CORS allows only http://localhost:4200, not star
- Do not expose stack traces or internal errors - global exception handler returns simple message
- Use DTOs so internal fields like password and role are never leaked/overwritten by client
- Add rate limiting or simple delay on login endpoint if time allows
- Audit log: record login, patient create/update/delete, record views with username and time
- Use soft delete for patients (active flag) so medical history is never lost

## Testing Requirements (Do Every Point)
- Write tests only where they prove something important - keep each test short
- Run tests once at end of each module, not after every edit
- **Unit tests (JUnit 5 + Mockito)**: Service layer (patient create/update/delete/not found), Double booking check, Queue token logic, Password hashing/JWT creation/validation
- **Integration tests (Spring Boot Test + MockMvc)**: Each controller (success, validation error, not found); Security tests (no token → 401, wrong role → 403, patient reading another patient's data → 403); Use H2 in-memory database for tests
- **System check (manual)**: Write results in TEST_REPORT.md; Register new patient, log in; Log in as receptionist, book appointment; Log in as doctor, open chart, write prescription, mark completed; Log in as patient, see prescription, download PDF; Log in as receptionist, create bill, mark paid; Try forbidden actions with each role, confirm 403; Run token queue flow; Test every endpoint in Swagger (200, 201, 204, 400, 401, 403, 404); Test with empty DB and with seed data; Check Angular app for console errors on every page; Check layout on phone screen; Test invalid inputs (empty fields, negative age, wrong email, very long text, special characters); Create TEST_REPORT.md with table: test name, expected result, actual result, pass/fail - fix every failure before final commit

## Deliverables
- Working backend running on port 8080
- Working Angular app running on port 4200
- README.md with: project description, tech stack, how to set up PostgreSQL, how to run backend, how to run frontend, list of endpoints, features list
- Sample data so demo is not empty
- Short list of screenshots or demo steps for presenting
- docs/API.md - every endpoint: method, path, allowed roles, request body fields, response body fields, error codes
- docs/DEMO.md - step by step script (~10 min) with exact username/password at each step
- docs/VIVA.md - 15 likely questions with short simple answers
- docs/EXPLAIN.md - how JWT login works, how roles enforced, how double booking prevented, why PostgreSQL, what REST is, how Angular app talks to backend, what would improve next
- SECURITY_REPORT.md - table: attack tried, expected safe result, actual result, fixed or not
- TEST_REPORT.md - table: test name, expected result, actual result, pass/fail

## Commands
- Backend start: `mvn spring-boot:run`
- Frontend start: `ng serve`
- Backend test: `mvn test`