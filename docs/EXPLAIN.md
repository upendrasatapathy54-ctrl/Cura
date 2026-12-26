# EXPLAIN.md - Project Technical Explanation

## JWT Login Flow
1. User navigates to login page or clicks login
2. User enters credentials (email + password)
3. Frontend sends `POST /api/auth/login` with JSON body: `{email, password}`
4. Backend validates:
   - User exists in database
   - BCrypt password matches stored hash
   - Account is active (not locked, not disabled)
5. On success:
   - Server signs a JWT token with: `{ sub: email, role: role, iat: issuedAt, exp: expiration }
   - Token expires in 1 hour (configurable in application.properties)
   - Token returned to frontend
6. On failure:
   - Returns 401 Unauthorized with message: "Invalid credentials" or "Account disabled"
7. Frontend stores token in `localStorage.getItem('jwtToken')`
8. Angular HttpInterceptor adds `Authorization: Bearer <token>` to every API request
9. If token expires (1 hour), next API call returns 401, frontend clears token and logs out

## Role Enforcement Mechanism
### Backend (Spring Security)
- Every controller method has `@PreAuthorize` annotation
- Examples:
  - `@PreAuthorize("hasRole('ROLE_ADMIN')")` - only admin can access
  - `@PreAuthorize("hasRole('ROLE_DOCTOR') and #patientId == authentication.principal")` - doctor can only access their own patients
  - `@PreAuthorize("hasRole('ROLE_PATIENT') and !#id") - patients can only access their own data`
- Method security with JDK dynamic proxies s on method calls
- UserDetailsService loads user from DB, returns authorities (roles)
- AuthenticationManager checks credentials and populates authentication context

### Frontend (Angular)
- Route guards (`canActivate`) check user role before navigating
- HTTPInterceptor checks 401/403 responses
- Route navigation blocked if user doesn't have required role
- UI elements hidden/show based on role (e.g., menu items, buttons)

### Ownership Check (Critical)
- Most common bug: patient can access another patient's data
- Fix: Always check `patient_id = current_user_patient_id` in backend service
- Example: `GET /api/patients/{id}` - only returns patient if ID matches logged-in patient's ID OR user has ADMIN role
- Query pattern: `WHERE id = :id AND (user.role = 'ADMIN' OR user.id = patient.owner_id)`

## Double Booking Prevention
### Backend Logic
1. When booking appointment, receive: patientId, doctorId, date, time
2. Query appointment table:
   ```sql
   SELECT COUNT(*) FROM appointment 
   WHERE doctor_id = :doctorId 
   AND appointment_date = :date 
   AND appointment_time = :time
   ```
3. If count > 0, reject booking with exception: "Doctor already has an appointment at this date and time"
4. Only proceed if count = 0
5. Save new appointment with status SCHEDULED

### Frontend Validation
- Before sending booking request, frontend can check available slots
- Show only free time slots for chosen doctor on chosen date
- Disable past dates and already-booked times
- Display confirmation modal before final booking

## Why PostgreSQL Choice
- ACID compliance ensures data integrity for medical records, prescriptions, bills
- Strong type system prevents accidental data corruption
- Advanced indexing strategies for performance with large datasets
- Native JSON support if needed future features (prescription details, etc.)
- Open source, no licensing costs
- Hibernate/Spring Data JPA integration smooth with `spring.jpa.hibernate.ddl-auto=update`
- Widely used in enterprise healthcare systems

## REST Architecture Choice
- Standardized, predictable API structure
- Easy to consume by frontend, third-party integrations, mobile apps
- Stateless design means server can scale horizontally
- HTTP methods map naturally to CRUD operations:
  - GET = Read/list
  - POST = Create
  - PUT/PATCH = Update
  - DELETE = Remove
- Cacheable responses where appropriate (GET endpoints with proper caching headers)
- Uniform interface constraint makes API easy to understand and use
- Cura follows REST with all endpoints under `/api` prefix

## Angular-Backend Communication
### HttpClient Service
- Angular's HttpClient module for all API calls
- Base URL from environment configuration (`http://localhost:8080/api`)
- Automatic JSON serialization/deserialization
- Error handling via `.pipe(catchError())`

### JWT Authentication
- Token stored in browser localStorage
- HttpInterceptor (`jwt.interceptor.ts`) adds Authorization header to every request
- Auto-logout on 401 (token expiry)
- Token renewal not implemented (simple 1-hour expiry)

### Reactive Forms
- Angular Reactive Forms for all create/edit patient/doctor/appointment forms
- Built-in validation: `Required`, `MinLength`, `MaxLength`, `Pattern`, `Email`
- Custom validators for: phone number format, future date for appointments, age range 0-120
- Form value changes tracked, validation messages displayed

### Material Design
- Angular Material component library for consistent, accessible UI
- Pre-built components: MatCard, MatTable, MatPaginator, MatSort, MatInput, MatButton, etc.
- Theming with primary accent (teal), warn (coral)
- Responsive grid layout with MatGridList
- Icons from Material Icons library

### State Management
- Simple approach: component state + localStorage for auth token
- No Redux needed for this scale of application
- Service-level data sharing via injected services
- Subject/Observable for emitting events (appointment booked, patient added, etc.)

## Security Model Summary
- **Authentication**: JWT with BCrypt passwords, 1-hour expiry, account lockout after 5 failed attempts
- **Authorization**: Spring Security @PreAuthorize + Angular route guards + ownership checks
- **Input Validation**: Bean Validation (@NotBlank, @Email, @Min, @Max, custom validators) on both sides
- **XSS Prevention**: Angular escapes output by default, never use innerHTML with user data
- **CSRF**: Disabled for API (Spring Boot default, suitable for SPA with JWT)
- **CORS**: Only http://localhost:4200 allowed, not wildcard
- **Security Headers**: H2 console frame options disabled for development, production would have proper headers
- **Data Exposure**: DTOs used for all responses, never return entities directly (avoids Jackson infinite loops)
- **Password Policy**: Min 8 chars, at least 1 letter + 1 number, BCrypt hashed, never logged