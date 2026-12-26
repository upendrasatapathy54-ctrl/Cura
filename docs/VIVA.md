# VIVA Questions & Answers - Cura Patient Management System

## 1. How does JWT login work?
- Patient/receptionist/admin registers/login via `POST /api/auth/login`
- Backend validates credentials (BCrypt password check)
- On success, server signs a JWT with user's role and email as subject
- Token expires in 1 hour
- Frontend stores token in localStorage and sends as `Authorization: Bearer <token>` header on every request
- Angular HttpInterceptor adds token automatically and handles 401 by redirecting to login
- On token expiry, Angular auto-logs out the user

## 2. How are roles enforced?
- Spring Security with `@PreAuthorize` annotations on every controller method
- Role-based access at backend: `@PreAuthorize("hasRole('ROLE_ADMIN')")` etc.
- Ownership check: patient can read ONLY their own data, not others'
- Angular route guards protect routes per role
- HTTP interceptor handles 401 (unauthenticated) and 403 (unauthorized) responses
- Never trust frontend - every rule enforced in backend with method security

## 3. How is double booking prevented?
- Before booking an appointment, backend checks if doctor already has appointment at same date+time
- Query: `SELECT * FROM appointment WHERE doctor_id = ? AND appointment_date = ? AND appointment_time = ?`
- If record exists, booking is rejected with clear message: "Doctor already has an appointment at this date and time"
- Also checked at Angular level before sending request to backend
- Uses Appointment entity with Status enum (SCHEDULED, COMPLETED, CANCELLED)

## 4. Why PostgreSQL?
- Enterprise-grade relational database with strong ACID compliance
- Supports JSONB for flexible data, but we use pure relational for data integrity
- Better for complex queries, joins, and transactions (appointments, bills, records)
- Preferred for hospital systems where data integrity is critical
- Uses Hibernate with spring.jpa.hibernate.ddl-auto=update for automatic table creation

## 5. What is REST?
- Representational State Transfer architectural style for distributed systems
- Each endpoint represents a resource (patient, doctor, appointment, etc.)
- Standard HTTP methods: GET (read), POST (create), PUT (update), DELETE (delete)
- Stateless: each request contains all information needed, server doesn't store session state
- Uses standard HTTP status codes: 200, 201, 204, 400, 401, 403, 404, 500
- JSON for request/response bodies
- Cura follows REST principles with endpoints under `/api`

## 6. How does the Angular app talk to the backend?
- Angular HttpClient service calls REST endpoints at `http://localhost:8080/api`
- JWT token stored in localStorage, sent via Authorization header
- HttpInterceptor adds token to every request automatically
- Response parsing with JSON deserialization into DTOs
- Error handling: 401 → logout, 403 → show error, 404 → show not found
- Reactive Forms for create/edit forms with validation
- Material Design components for consistent UI

## 7. What would you improve next?
- Implement full JWT authentication with refresh tokens
- Add email verification for new patient registration
- Add SMS notifications for appointment reminders
- Implement chart library (Chart.js/NGX-Charts) for dashboard analytics
- Add export to CSV/PDF for patient lists and bills
- Add webhook notifications for appointment status changes
- Implement patient portal with profile management
- Add multi-language support (i18n)