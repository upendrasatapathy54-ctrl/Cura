# API Documentation - Cura Patient Management System

## Base URL
- **Backend**: `http://localhost:8080/api`
- **Frontend**: `http://localhost:4200`

## Authentication
- All endpoints require authentication except where noted
- Login: `POST /api/auth/login` - returns JWT token
- Token must be sent as: `Authorization: Bearer <token>` header
- CORS: Only `http://localhost:4200` allowed

## Patient Endpoints

| Method | Path | Allowed Roles | Description |
|--------|------|--------------|-------------|
| `GET` | `/api/patients` | ADMIN | List all patients (with optional search and pagination) |
| `GET` | `/api/patients` | PATIENT | List only own patient record |
| `GET` | `/api/patients/{id}` | ADMIN, DOCTOR, RECEPTIONIST | Get patient by ID |
| `GET` | `/api/patients/{id}` | PATIENT | Get own patient record only |
| `POST` | `/api/patients` | ADMIN | Add new patient |
| `PUT` | `/api/patients/{id}` | ADMIN | Update patient |
| `DELETE` | `/api/patients/{id}` | ADMIN | Soft delete (set active=false) |

**Query Parameters (GET /api/patients):**
- `firstName` - Filter by first name (contains)
- `lastName` - Filter by last name (contains)
- `page` - Page number (default: 1)
- `size` - Page size (default: 10)

**Request Body (POST / PUT /api/patients):**
```json
{
  "firstName": "Rahul",
  "lastName": "Kumar",
  "age": 35,
  "gender": "Male",
  "email": "rahul.kumar@cura.com",
  "phone": "9810012345",
  "address": "123 MG Road, Delhi",
  "bloodGroup": "O+"
}
```

**Response Body (GET /api/patients/{id}):**
```json
{
  "id": "pat-001",
  "firstName": "Rahul",
  "lastName": "Kumar",
  "fullName": "Rahul Kumar",
  "age": 35,
  "gender": "Male",
  "phone": "9810012345",
  "email": "rahul.kumar@cura.com",
  "address": "123 MG Road, Delhi",
  "bloodGroup": "O+",
  "registeredOn": "2024-01-15",
  "active": true
}
```

---

## Doctor Endpoints

| Method | Path | Allowed Roles | Description |
|--------|------|--------------|-------------|
| `GET` | `/api/doctors` | ADMIN, DOCTOR | List all doctors |
| `GET` | `/api/doctors/{id}` | ADMIN, DOCTOR | Get doctor by ID |
| `POST` | `/api/doctors` | ADMIN | Add new doctor |
| `PUT` | `/api/doctors/{id}` | ADMIN | Update doctor |
| `DELETE` | `/api/doctors/{id}` | ADMIN | Delete doctor |

**Request Body (POST / PUT /api/doctors):**
```json
{
  "name": "Dr. Amit Sharma",
  "specialization": "General Medicine",
  "phone": "9810023456",
  "email": "dr.sharma@cura.com",
  "consultingFees": "500",
  "departmentId": "dept-001"
}
```

**Response Body (GET /api/doctors/{id}):**
```json
{
  "id": "doc-001",
  "name": "Dr. Amit Sharma",
  "specialization": "General Medicine",
  "phone": "9810023456",
  "email": "dr.sharma@cura.com",
  "consultingFees": "500"
}
```

---

## Appointment Endpoints

| Method | Path | Allowed Roles | Description |
|--------|------|--------------|-------------|
| `POST` | `/api/appointments` | DOCTOR, RECEPTIONIST, ADMIN | Book new appointment (double-booking check) |
| `GET` | `/api/appointments` | All roles | List appointments with filters |
| `GET` | `/api/appointments/patient/{patientId}` | PATIENT, DOCTOR | Get appointments by patient |
| `GET` | `/api/appointments/doctor/{doctorId}` | ADMIN, DOCTOR | Get appointments by doctor |
| `PUT` | `/api/appointments/{id}/status` | DOCTOR, RECEPTIONIST, ADMIN | Change appointment status |
| `DELETE` | `/api/appointments/{id}` | ADMIN | Delete appointment |

**Query Parameters (GET /api/appointments):**
- `status` - Filter by SCHEDULED, COMPLETED, or CANCELLED
- `date` - Filter by appointment date
- `patientId` - Filter by patient ID
- `doctorId` - Filter by doctor ID

**Request Body (POST /api/appointments):**
```json
{
  "patientId": "pat-001",
  "doctorId": "doc-001",
  "appointmentDate": "2025-01-30",
  "appointmentTime": "09:00",
  "reason": "Follow-up consultation"
}
```

**Response Body (GET /api/appointments/{id}):**
```json
{
  "id": "apt-001",
  "patient": {
    "id": "pat-001",
    "firstName": "Rahul",
    "lastName": "Kumar"
  },
  "doctor": {
    "id": "doc-001",
    "name": "Dr. Amit Sharma"
  },
  "appointmentDate": "2025-01-30",
  "appointmentTime": "09:00",
  "reason": "Follow-up consultation",
  "status": "SCHEDULED"
}
```

---

## Medical Record Endpoints

| Method | Path | Allowed Roles | Description |
|--------|------|--------------|-------------|
| `POST` | `/api/records` | DOCTOR, RECEPTIONIST, ADMIN | Add medical record |
| `GET` | `/api/records/patient/{patientId}` | PATIENT, DOCTOR | Get patient's full medical history |

**Request Body (POST /api/records):**
```json
{
  "patientId": "pat-001",
  "doctorId": "doc-001",
  "diagnosis": "Viral fever",
  "prescription": "Paracetamol 500mg twice daily for 5 days",
  "notes": "Patient responded well",
  "visitDate": "2025-01-10"
}
```

**Response Body (GET /api/records/patient/{patientId}):**
```json
[
  {
    "id": "mr-001",
    "patient": { "id": "pat-001", "firstName": "Rahul", "lastName": "Kumar" },
    "doctor": { "id": "doc-001", "name": "Dr. Amit Sharma" },
    "diagnosis": "Viral fever",
    "prescription": "Paracetamol 500mg twice daily for 5 days",
    "notes": "Patient responded well",
    "visitDate": "2025-01-10"
  }
]
```

---

## Bill Endpoints

| Method | Path | Allowed Roles | Description |
|--------|------|--------------|-------------|
| `GET` | `/api/bills` | ADMIN, RECEPTIONIST | List all bills |
| `GET` | `/api/bills/patient/{patientId}` | PATIENT, ADMIN, RECEPTIONIST | Get bills by patient |
| `POST` | `/api/bills` | RECEPTIONIST, ADMIN | Create new bill |
| `PUT` | `/api/bills/{id}/status` | RECEPTIONIST, ADMIN | Update bill status (PAID/UNPAID) |

**Request Body (POST /api/bills):**
```json
{
  "patientId": "pat-001",
  "appointmentId": "apt-001",
  "totalAmount": 800.00,
  "status": "UNPAID"
}
```

**Response Body (GET /api/bills/{id}):**
```json
{
  "id": "bill-001",
  "patient": { "id": "pat-001", "firstName": "Rahul", "lastName": "Kumar" },
  "appointment": { "id": "apt-001", "status": "COMPLETED" },
  "totalAmount": 800.00,
  "status": "PAID",
  "createdOn": "2025-01-10"
}
```

---

## Dashboard Stats Endpoint

| Method | Path | Allowed Roles | Description |
|--------|------|--------------|-------------|
| `GET` | `/api/dashboard/stats` | ADMIN, DOCTOR, RECEPTIONIST | Get dashboard statistics |

**Response Body:**
```json
{
  "totalPatients": 25,
  "totalDoctors": 8,
  "todaysAppointments": 5,
  "completedAppointments": 12,
  "cancelledAppointments": 3
}
```

---

## Error Responses

| Status Code | Description |
|-------------|-------------|
| `400` | Bad request - validation errors, invalid input |
| `401` | Unauthorized - no token, expired token, invalid token |
| `403` | Forbidden - role not allowed for this resource |
| `404` | Not found - patient, doctor, appointment, record, or bill not found |
| `500` | Internal server error |

**Error Response Body:**
```json
{
  "message": "Error description",
  "errors": {
    "field": "Error detail"
  }
}
```