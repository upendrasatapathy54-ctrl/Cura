# Demo Script - Cura Patient Management System

## Total Duration: ~10 minutes

### 1. Landing Page (1 min)
- Open browser to `http://localhost:4200`
- Verify landing page hero section: "Quality care, without the wait"
- Observe subtle animation on hero text
- Click "Book Appointment" button - navigate to login
- Click "Staff Login" button - navigate to staff login page

### 2. Admin Login (1 min)
- Login as admin: `username: admin@cura.com`, `password: demo123`
- Verify redirect to admin dashboard
- Confirm navbar shows: Hospital logo, Admin menu items
- Verify sidebar menu visible: Users, Departments, Reports, Audit Log

### 3. Patient Registration (1 min)
- Navigate to patient self-registration
- Register new patient with: Indian name, age 5-80, valid phone starting with 9/8/7
- Verify PATIENT role only - cannot pick own role
- Login with new patient credentials

### 4. Patient Dashboard (1 min)
- Verify patient sees: Upcoming appointments, latest prescription, pending bills
- Confirm "My appointments" tabs: Upcoming, Completed, Cancelled
- Verify prescription download as PDF works
- Check own bills with paid/unpaid status
- Book appointment: choose department -> doctor -> free slot

### 5. Receptionist Functions (2 min)
- Login as receptionist: `username: receptionist@cura.com`, `password: demo123`
- Verify redirect to receptionist dashboard
- Confirm sidebar: Register patients, Book appointments, Check-in, Billing
- **Register a new patient** with phone search to avoid duplicates
- **Book appointment**: choose patient, doctor, date, time
- Verify double-booking check rejects second booking for same slot
- **Create bill**: add consultation fee + items, mark as paid, print receipt
- **Check in patient** on appointment day

### 6. Doctor Functions (2 min)
- Login as doctor: `username: doctor1@cura.com`, `password: demo123`
- Verify redirect to doctor dashboard
- Confirm sidebar: Today's schedule, Patient chart, Prescription writer, Availability
- **See today's appointments** with one click to open patient chart
- **Open patient chart**: view demographics, allergies, chronic conditions, past prescriptions
- **Write prescription**: pick patient, enter diagnosis, add medicine rows (name, dosage, frequency, duration, instructions)
- **Print/download prescription as PDF**
- **Mark appointment completed**
- **Set weekly availability** and days off

### 7. Security Demonstration (1 min)
- While logged in as patient, try to access another patient's data by changing URL ID
- Expect 403 Forbidden response
- Login as admin, try doctor endpoints with patient token - expect 403
- Login as doctor, try another doctor's patients - expect 403
- Open Swagger at `/swagger-ui.html` or `/api-docs` and show all endpoints

### 8. Final Architecture View (1 min)
- Show architecture in two lines:
  - Backend: Java Spring Boot on PostgreSQL with Spring Security + JWT
  - Frontend: Angular with Reactive Forms, Material Design, HttpInterceptor
- Mention tests that passed: Unit tests, Integration tests, Security tests
- Present SECURITY_REPORT.md status: All high/critical items fixed

### Summary (30 sec)
- Close with: "The system is ready for demonstration"
- Confirm all four roles (Admin, Doctor, Receptionist, Patient) working
- Mention any known issues or improvements for next iteration