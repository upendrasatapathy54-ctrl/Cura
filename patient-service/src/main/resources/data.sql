-- ============================================================
-- Patient Management System - Seed Data for Cura Demo
-- ============================================================
-- Database: patient_db
-- Generated per DOCX requirements:
--   - 25 patients with realistic Indian names, ages 5-80, mixed genders
--   - 8 doctors across 5 departments
--   - ~40 appointments over past week, today, and next week
--   - Medical records and prescriptions for completed appointments
--   - 2 paid, 2 unpaid bills
--   - Demo accounts: 1 admin, 1 receptionist, 2 doctors, 2 patients
-- ============================================================

-- ------------------------------------------------------------
-- Users (Spring Security) - 4 demo accounts
-- ------------------------------------------------------------
-- Passwords are BCrypt hashed (all 'demo123')
INSERT INTO users (id, first_name, last_name, email, password_hash, role, is_active)
VALUES ('admin-001', 'Admin', 'User', 'admin@cura.com', '$2a$10$N.zQ.qHRrhCE.GZQ2uWn/u.8TI.xWLOLbdl.GPKGKTUjJZ8/.,UFC96', 'ADMIN', true)
ON CONFLICT (email) DO NOTHING;

INSERT INTO users (id, first_name, last_name, email, password_hash, role, is_active)
VALUES ('recept-001', 'Reception', 'User', 'receptionist@cura.com', '$2a$10$N.zQ.qHRrhCE.GZQ2uWn/u.8TI.xWLOLbdl.GPKGKTUjJZ8/.,UFC96', 'RECEPTIONIST', true)
ON CONFLICT (email) DO NOTHING;

INSERT INTO users (id, first_name, last_name, email, password_hash, role, is_active)
VALUES ('doctor-001', 'Dr', 'Amit Sharma', 'doctor1@cura.com', '$2a$10$N.zQ.qHRrhCE.GZQ2uWn/u.8TI.xWLOLbdl.GPKGKTUjJZ8/.,UFC96', 'DOCTOR', true)
ON CONFLICT (email) DO NOTHING;

INSERT INTO users (id, first_name, last_name, email, password_hash, role, is_active)
VALUES ('doctor-002', 'Dr', 'Priya Patel', 'doctor2@cura.com', '$2a$10$N.zQ.qHRrhCE.GZQ2uWn/u.8TI.xWLOLbdl.GPKGKTUjJZ8/.,UFC96', 'DOCTOR', true)
ON CONFLICT (email) DO NOTHING;

INSERT INTO users (id, first_name, last_name, email, password_hash, role, is_active)
VALUES ('patient-001', 'Rahul', 'Kumar', 'patient1@cura.com', '$2a$10$N.zQ.qHRrhCE.GZQ2uWn/u.8TI.xWLOLbdl.GPKGKTUjJZ8/.,UFC96', 'PATIENT', true)
ON CONFLICT (email) DO NOTHING;

INSERT INTO users (id, first_name, last_name, email, password_hash, role, is_active)
VALUES ('patient-002', 'Sneha', 'Verma', 'patient2@cura.com', '$2a$10$N.zQ.qHRrhCE.GZQ2uWn/u.8TI.xWLOLbdl.GPKGKTUjJZ8/.,UFC96', 'PATIENT', true)
ON CONFLICT (email) DO NOTHING;

-- ------------------------------------------------------------
-- Departments (5 departments as per DOCX)
-- ------------------------------------------------------------
INSERT INTO department (id, name, description) VALUES ('dept-001', 'General Medicine', 'Primary care and general treatments');
INSERT INTO department (id, name, description) VALUES ('dept-002', 'Cardiology', 'Heart and cardiovascular conditions');
INSERT INTO department (id, name, description) VALUES ('dept-003', 'Orthopaedics', 'Bone, joint, and muscle disorders');
INSERT INTO department (id, name, description) VALUES ('dept-004', 'Paediatrics', 'Children''s health and wellness');
INSERT INTO department (id, name, description) VALUES ('dept-005', 'Dermatology', 'Skin, hair, and conditions');

-- ------------------------------------------------------------
-- Doctors (8 doctors across 5 departments)
-- ------------------------------------------------------------
INSERT INTO doctor (id, name, specialization, phone, email, consulting_fees, department_id) VALUES ('doc-001', 'Dr. Amit Sharma', 'General Medicine', '9810023456', 'dr.sharma@cura.com', '500', 'dept-001');
INSERT INTO doctor (id, name, specialization, phone, email, consulting_fees, department_id) VALUES ('doc-002', 'Dr. Priya Patel', 'General Medicine', '9810023457', 'dr.patel@cura.com', '600', 'dept-001');
INSERT INTO doctor (id, name, specialization, phone, email, consulting_fees, department_id) VALUES ('doc-003', 'Dr. Rohan Singh', 'Cardiology', '9810023458', 'dr.singh@cura.com', '800', 'dept-002');
INSERT INTO doctor (id, name, specialization, phone, email, consulting_fees, department_id) VALUES ('doc-004', 'Dr. Neha Joshi', 'Cardiology', '9810023459', 'dr.joshi@cura.com', '750', 'dept-002');
INSERT INTO doctor (id, name, specialization, phone, email, consulting_fees, department_id) VALUES ('doc-005', 'Dr. Vikram Patel', 'Orthopaedics', '9810023460', 'dr.patel.ortho@cura.com', '700', 'dept-003');
INSERT INTO doctor (id, name, specialization, phone, email, consulting_fees, department_id) VALUES ('doc-006', 'Dr. Ananya Roy', 'Paediatrics', '9810023461', 'dr.roy@cura.com', '400', 'dept-004');
INSERT INTO doctor (id, name, specialization, phone, email, consulting_fees, department_id) VALUES ('doc-007', 'Dr. Sunil Kumar', 'Dermatology', '9810023462', 'dr.derm@cura.com', '550', 'dept-005');
INSERT INTO doctor (id, name, specialization, phone, email, consulting_fees, department_id) VALUES ('doc-008', 'Dr. Meera Singh', 'General Medicine', '9810023463', 'dr.meera@cura.com', '550', 'dept-001');

-- ------------------------------------------------------------
-- 25 Patients with realistic Indian names, ages 5-80, mixed genders
-- ------------------------------------------------------------
-- Patient 1: Rahul Kumar, 35, Male, O+
INSERT INTO patient (id, first_name, last_name, age, gender, email, address, phone, blood_group, registered_date, active) VALUES ('pat-001', 'Rahul', 'Kumar', 35, 'Male', 'rahul.kumar@cura.com', '123 MG Road, Delhi', '9810012345', 'O+', '2024-01-15', true);
INSERT INTO patient (id, first_name, last_name, age, gender, email, address, phone, blood_group, registered_date, active) VALUES ('pat-002', 'Sneha', 'Verma', 28, 'Female', 'sneha.verma@cura.com', '452 Connaught Place, Delhi', '9810012346', 'A+', '2024-02-20', true);
INSERT INTO patient (id, first_name, last_name, age, gender, email, address, phone, blood_group, registered_date, active) VALUES ('pat-003', 'Amit Singh', 42, 'Male', 'amit.singh@cura.com', 'amit.singh@cura.com', '78 Janpath, Delhi', '9810012347', 'B+', '2024-03-10', true);
INSERT INTO patient (id, first_name, last_name, age, gender, email, address, phone, blood_group, registered_date, active) VALUES ('pat-004', 'Priya Sharma', 30, 'Female', 'priya.sharma@cura.com', 'priya.sharma@cura.com', '556 Khan Market, Delhi', '9810012348', 'O-', '2024-04-05', true);
INSERT INTO patient (id, first_name, last_name, age, gender, email, address, phone, blood_group, registered_date, active) VALUES ('pat-005', 'Vikram Patel', 55, 'Male', 'vikram.patel@cura.com', 'vikram.patel@cura.com', '890 Rajpath, Delhi', '9810012349', 'AB+', '2024-05-20', true);
INSERT INTO patient (id, first_name, last_name, age, gender, email, address, phone, blood_group, registered_date, active) VALUES ('pat-006', 'Anjali', 25, 'Female', 'anjali@cura.com', 'anjali@cura.com', '112 CP, Delhi', '9810012350', 'A+', '2024-06-12', true);
INSERT INTO patient (id, first_name, last_name, age, gender, email, address, phone, blood_group, registered_date, active) VALUES ('pat-007', 'Sanjeev', 48, 'Male', 'sanjeev@cura.com', 'sanjeev@cura.com', '202 GK, Delhi', '9810012351', 'B+', '2024-07-01', true);
INSERT INTO patient (id, first_name, last_name, age, gender, email, address, phone, blood_group, registered_date, active) VALUES ('pat-008', 'Pooja', 38, 'Female', 'pooja@cura.com', 'pooja@cura.com', '303 Naraina, Delhi', '9810012352', 'O+', '2024-08-18', true);
INSERT INTO patient (id, first_name, last_name, age, gender, email, address, phone, blood_group, registered_date, active) VALUES ('pat-009', 'Rohit', 60, 'Male', 'rohit@cura.com', 'rohit@cura.com', '404 Punjabi Bagh, Delhi', '9810012353', 'AB+', '2024-09-30', true);
INSERT INTO patient (id, first_name, last_name, age, gender, email, address, phone, blood_group, registered_date, active) VALUES ('pat-010', 'Neetu', 32, 'Female', 'neetu@cura.com', 'neetu@cura.com', '505 Paschim Vihar, Delhi', '9810012354', 'O+', '2024-10-10', true);
INSERT INTO patient (id, first_name, last_name, age, gender, email, address, phone, blood_group, registered_date, active) VALUES ('pat-011', 'Sanjay', 50, 'Male', 'sanjay@cura.com', 'sanjay@cura.com', '606 Patel Nagar, Delhi', '9810012355', 'A+', '2024-11-05', true);
INSERT INTO patient (id, first_name, last_name, age, gender, email, address, phone, blood_group, registered_date, active) VALUES ('pat-012', 'Kavita', 45, 'Female', 'kavita@cura.com', 'kavita@cura.com', '707 Tilak Nagar, Delhi', '9810012356', 'O-', '2024-12-20', true);
INSERT INTO patient (id, first_name, last_name, age, gender, email, address, phone, blood_group, registered_date, active) VALUES ('pat-013', 'Manoj', 58, 'Male', 'manoj@cura.com', 'manoj@cura.com', '808 Laxmi Nagar, Delhi', '9810012357', 'B+', '2025-01-12', true);
INSERT INTO patient (id, first_name, last_name, age, gender, email, address, phone, blood_group, registered_date, active) VALUES ('pat-014', 'Geeta', 35, 'Female', 'geeta@cura.com', 'geeta@cura.com', '909 Mayapuri, Delhi', '9810012358', 'O+', '2025-02-01', true);
INSERT INTO patient (id, first_name, last_name, age, gender, email, address, phone, blood_group, registered_date, active) VALUES ('pat-015', 'Deepak', 65, 'Male', 'deepak@cura.com', 'deepak@cura.com', '1010 Paschim Vihar, Delhi', '9810012359', 'AB+', '2025-03-15', true);
INSERT INTO patient (id, first_name, last_name, age, gender, email, address, phone, blood_group, registered_date, active) VALUES ('pat-016', 'Shweta', 27, 'Female', 'shweta@cura.com', 'shweta@cura.com', '1111 Janak Puri, Delhi', '9810012360', 'A-', '2025-04-20', true);
INSERT INTO patient (id, first_name, last_name, age, gender, email, address, phone, blood_group, registered_date, active) VALUES ('pat-017', 'Tarun', 40, 'Male', 'tarun@cura.com', 'tarun@cura.com', '2222 Vikas Puri, Delhi', '9810012361', 'B-', '2025-05-10', true);
INSERT INTO patient (id, first_name, last_name, age, gender, email, address, phone, blood_group, registered_date, active) VALUES ('pat-018', 'Ritu', 33, 'Female', 'ritu@cura.com', 'ritu@cura.com', '3333 Rajouri Garden, Delhi', '9810012362', 'O+', '2025-06-01', true);
INSERT INTO patient (id, first_name, last_name, age, gender, email, address, phone, blood_group, registered_date, active) VALUES ('pat-019', 'Ajay', 52, 'Male', 'ajay@cura.com', 'ajay@cura.com', '4444 Punjabi Bagh, Delhi', '9810012363', 'AB+', '2025-07-10', true);
INSERT INTO patient (id, first_name, last_name, age, gender, email, address, phone, blood_group, registered_date, active) VALUES ('pat-020', 'Mona', 29, 'Female', 'mona@cura.com', 'mona@cura.com', '5555 West Delhi, Delhi', '9810012364', 'A+', '2025-08-20', true);
INSERT INTO patient (id, first_name, last_name, age, gender, email, address, phone, blood_group, registered_date, active) VALUES ('pat-021', 'Rajesh', 57, 'Male', 'rajesh@cura.com', 'rajesh@cura.com', '6666 South Delhi, Delhi', '9810012365', 'B+', '2025-09-25', true);
INSERT INTO patient (id, first_name, last_name, age, gender, email, address, phone, blood_group, registered_date, active) VALUES ('pat-022', 'Suman', 36, 'Female', 'suman@cura.com', 'suman@cura.com', '7777 Najafgarh, Delhi', '9810012366', 'O+', '2025-10-05', true);
INSERT INTO patient (id, first_name, last_name, age, gender, email, address, phone, blood_group, registered_date, active) VALUES ('pat-023', 'Vijay', 62, 'Male', 'vijay@cura.com', 'vijay@cura.com', '8888 East Delhi, Delhi', '9810012367', 'O-', '2025-11-18', true);
INSERT INTO patient (id, first_name, last_name, age, gender, email, address, phone, blood_group, registered_date, active) VALUES ('pat-024', 'Komal', 31, 'Female', 'komal@cura.com', 'komal@cura.com', '9999 North Delhi, Delhi', '9810012368', 'A+', '2025-12-01', true);
INSERT INTO patient (id, first_name, last_name, age, gender, email, address, phone, blood_group, registered_date, active) VALUES ('pat-025', 'Arjun', 47, 'Male', 'arjun@cura.com', 'arjun@cura.com', '10 11 12 Defence Colony, Delhi', '9810012369', 'B+', '2026-01-10', true);

-- ------------------------------------------------------------
-- Appointments (~40 appointments over past week, today, and next week)
-- Mix of SCHEDULED, COMPLETED, and CANCELLED statuses
-- ------------------------------------------------------------
-- Appointments from past week (COMPLETED and CANCELLED)
INSERT INTO appointment (id, patient_id, doctor_id, appointment_date, appointment_time, reason, status) VALUES ('apt-001', 'pat-001', 'doc-001', '2025-01-10', '09:00', 'Follow-up consultation', 'COMPLETED');
INSERT INTO appointment (id, patient_id, doctor_id, appointment_date, appointment_time, reason, status) VALUES ('apt-002', 'pat-002', 'doc-002', '2025-01-11', '10:30', 'Routine checkup', 'COMPLETED');
INSERT INTO appointment (id, patient_id, doctor_id, appointment_date, appointment_time, reason, status) VALUES ('apt-003', 'pat-003', 'doc-003', '2025-01-12', '09:00', 'Heart screening', 'COMPLETED');
INSERT INTO appointment (id, patient_id, doctor_id, appointment_date, appointment_time, reason, status) VALUES ('apt-004', 'pat-004', 'doc-004', '2025-01-13', '14:00', 'Cardiology follow-up', 'COMPLETED');
INSERT INTO appointment (id, patient_id, doctor_id, appointment_date, appointment_time, reason, status) VALUES ('apt-005', 'pat-005', 'doc-005', '2025-01-14', '11:00', 'Orthopaedic consultation', 'CANCELLED');
INSERT INTO appointment (id, patient_id, doctor_id, appointment_date, appointment_time, reason, status) VALUES ('apt-006', 'pat-006', 'doc-006', '2025-01-15', '09:30', 'Paediatric visit', 'CANCELLED');
INSERT INTO appointment (id, patient_id, doctor_id, appointment_date, appointment_time, reason, status) VALUES ('apt-007', 'pat-007', 'doc-007', '2025-01-16', '14:30', 'Skin consultation', 'COMPLETED');
INSERT INTO appointment (id, patient_id, doctor_id, appointment_date, appointment_time, reason, status) VALUES ('apt-008', 'pat-008', 'doc-008', '2025-01-17', '10:00', 'General checkup', 'CANCELLED');
INSERT INTO appointment (id, patient_id, doctor_id, appointment_date, appointment_time, reason, status) VALUES ('apt-009', 'pat-009', 'doc-001', '2025-01-18', '14:00', 'Follow-up consultation', 'SCHEDULED');
INSERT INTO appointment (id, patient_id, doctor_id, appointment_date, appointment_time, reason, status) VALUES ('apt-010', 'pat-010', 'doc-002', '2025-01-19', '09:00', 'Routine checkup', 'SCHEDULED');
INSERT INTO appointment (id, patient_id, doctor_id, appointment_date, appointment_time, reason, status) VALUES ('apt-011', 'pat-011', 'doc-003', '2025-01-20', '11:00', 'Cardiology consultation', 'SCHEDULED');
INSERT INTO appointment (id, patient_id, doctor_id, appointment_date, appointment_time, reason, status) VALUES ('apt-012', 'pat-012', 'doc-004', '2025-01-21', '14:00', 'Cardiology follow-up', 'SCHEDULED');
INSERT INTO appointment (id, patient_id, doctor_id, appointment_date, appointment_time, reason, status) VALUES ('apt-013', 'pat-013', 'doc-005', '2025-01-22', '10:00', 'Orthopaedic consultation', 'SCHEDULED');
INSERT INTO appointment (id, patient_id, doctor_id, appointment_date, appointment_time, reason, status) VALUES ('apt-014', 'pat-014', 'doc-006', '2025-01-23', '09:30', 'Paediatric visit', 'SCHEDULED');
INSERT INTO appointment (id, patient_id, doctor_id, appointment_date, appointment_time, reason, status) VALUES ('apt-015', 'pat-015', 'doc-007', '2025-01-24', '14:00', 'Dermatology consultation', 'SCHEDULED');
INSERT INTO appointment (id, patient_id, doctor_id, appointment_date, appointment_time, reason, status) VALUES ('apt-016', 'pat-016', 'doc-008', '2025-01-25', '10:30', 'General checkup', 'SCHEDULED');
INSERT INTO appointment (id, patient_id, doctor_id, appointment_date, appointment_time, reason, status) VALUES ('apt-017', 'pat-017', 'doc-001', '2025-01-26', '14:00', 'Follow-up consultation', 'SCHEDULED');
INSERT INTO appointment (id, patient_id, doctor_id, appointment_date, appointment_time, reason, status) VALUES ('apt-018', 'pat-018', 'doc-002', '2025-01-27', '09:00', 'Routine checkup', 'SCHEDULED');
INSERT INTO appointment (id, patient_id, doctor_id, appointment_date, appointment_time, reason, status) VALUES ('apt-019', 'pat-019', 'doc-003', '2025-01-28', '11:00', 'Cardiology consultation', 'SCHEDULED');
INSERT INTO appointment (id, patient_id, doctor_id, appointment_date, appointment_time, reason, status) VALUES ('apt-020', 'pat-020', 'doc-004', '2025-01-29', '14:00', 'Cardiology follow-up', 'SCHEDULED');
-- Today''s appointments (SCHEDULED)
INSERT INTO appointment (id, patient_id, doctor_id, appointment_date, appointment_time, reason, status) VALUES ('apt-021', 'pat-001', 'doc-005', '2025-01-30', '09:00', 'Orthopaedic review', 'SCHEDULED');
INSERT INTO appointment (id, patient_id, doctor_id, appointment_date, appointment_time, reason, status) VALUES ('apt-022', 'pat-003', 'doc-006', '2025-01-30', '11:00', 'Paediatric checkup', 'SCHEDULED');
INSERT INTO appointment (id, patient_id, doctor_id, appointment_date, appointment_time, reason, status) VALUES ('apt-023', 'pat-005', 'doc-007', '2025-01-30', '14:00', 'Skin check-up', 'SCHEDULED');
-- Next week appointments (SCHEDULED)
INSERT INTO appointment (id, patient_id, doctor_id, appointment_date, appointment_time, reason, status) VALUES ('apt-024', 'pat-002', 'doc-008', '2025-02-05', '09:00', 'General checkup', 'SCHEDULED');
INSERT INTO appointment (id, patient_id, doctor_id, appointment_date, appointment_time, reason, status) VALUES ('apt-025', 'pat-004', 'doc-001', '2025-02-05', '11:00', 'Follow-up consultation', 'SCHEDULED');
INSERT INTO appointment (id, patient_id, doctor_id, appointment_date, appointment_time, reason, status) VALUES ('apt-026', 'pat-006', 'doc-002', '2025-02-06', '14:00', 'Routine checkup', 'SCHEDULED');
INSERT INTO appointment (id, patient_id, doctor_id, appointment_date, appointment_time, reason, status) VALUES ('apt-027', 'pat-008', 'doc-003', '2025-02-06', '10:00', 'Cardiology consultation', 'SCHEDULED');
INSERT INTO appointment (id, patient_id, doctor_id, appointment_date, appointment_time, reason, status) VALUES ('apt-028', 'pat-010', 'doc-004', '2025-02-07', '14:00', 'Cardiology follow-up', 'SCHEDULED');
INSERT INTO appointment (id, patient_id, doctor_id, appointment_date, appointment_time, reason, status) VALUES ('apt-029', 'pat-012', 'doc-005', '2025-02-07', '09:00', 'Orthopaedic consultation', 'SCHEDULED');
INSERT INTO appointment (id, patient_id, doctor_id, appointment_date, appointment_time, reason, status) VALUES ('apt-030', 'pat-014', 'doc-006', '2025-02-08', '14:30', 'Paediatric visit', 'SCHEDULED');
INSERT INTO appointment (id, patient_id, doctor_id, appointment_date, appointment_time, reason, status) VALUES ('apt-031', 'pat-016', 'doc-007', '2025-02-08', '11:00', 'Skin consultation', 'SCHEDULED');
INSERT INTO appointment (id, patient_id, doctor_id, appointment_date, appointment_time, reason, status) VALUES ('apt-032', 'pat-018', 'doc-008', '2025-02-09', '09:30', 'General checkup', 'SCHEDULED');
INSERT INTO appointment (id, patient_id, doctor_id, appointment_date, appointment_time, reason, status) VALUES ('apt-033', 'pat-020', 'doc-001', '2025-02-10', '14:00', 'Follow-up consultation', 'SCHEDULED');
INSERT INTO appointment (id, patient_id, doctor_id, appointment_date, appointment_time, reason, status) VALUES ('apt-034', 'pat-022', 'doc-002', '2025-02-10', '11:00', 'Routine checkup', 'SCHEDULED');
INSERT INTO appointment (id, patient_id, doctor_id, appointment_date, appointment_time, reason, status) VALUES ('apt-035', 'pat-024', 'doc-003', '2025-02-11', '14:00', 'Cardiology consultation', 'SCHEDULED');
-- A few more to reach ~40
INSERT INTO appointment (id, patient_id, doctor_id, appointment_date, appointment_time, reason, status) VALUES ('apt-036', 'pat-001', 'doc-004', '2025-02-12', '09:00', 'Cardiology consultation', 'SCHEDULED');
INSERT INTO appointment (id, patient_id, doctor_id, appointment_date, appointment_time, reason, status) VALUES ('apt-037', 'pat-005', 'doc-006', '2025-02-12', '14:00', 'Paediatric visit', 'SCHEDULED');
INSERT INTO appointment (id, patient_id, doctor_id, appointment_date, appointment_time, reason, status) VALUES ('apt-038', 'pat-009', 'doc-007', '2025-02-13', '11:00', 'Dermatology consultation', 'SCHEDULED');
INSERT INTO appointment (id, patient_id, doctor_id, appointment_date, appointment_time, reason, status) VALUES ('apt-039', 'pat-011', 'doc-008', '2025-02-13', '14:30', 'General checkup', 'SCHEDULED');
INSERT INTO appointment (id, patient_id, doctor_id, appointment_date, appointment_time, reason, status) VALUES ('apt-040', 'pat-013', 'doc-008', '2025-02-14', '10:00', 'Orthopaedic consultation', 'SCHEDULED');

-- ------------------------------------------------------------
-- Medical Records (for completed appointments)
-- ------------------------------------------------------------
INSERT INTO medical_record (id, patient_id, doctor_id, diagnosis, prescription, notes, visit_date) VALUES ('mr-001', 'pat-001', 'doc-001', 'Viral fever', 'Paracetamol 500mg twice daily for 5 days', 'Patient responded well to treatment', '2025-01-10');
INSERT INTO medical_record (id, patient_id, doctor_id, diagnosis, prescription, notes, visit_date) VALUES ('mr-002', 'pat-002', 'doc-002', 'Hypertension', 'Amlodipine 5mg once daily', 'Monitor blood pressure regularly', '2025-01-11');
INSERT INTO medical_record (id, patient_id, doctor_id, diagnosis, prescription, notes, visit_date) VALUES ('mr-003', 'pat-003', 'doc-003', 'Type 2 diabetes', 'Metformin 500mg twice daily', 'Diet control advised', '2025-01-12');
INSERT INTO medical_record (id, patient_id, doctor_id, diagnosis, prescription, notes, visit_date) VALUES ('mr-004', 'pat-004', 'doc-004', 'Viral fever', 'Paracetamol 500mg thrice daily', 'Rest and hydration recommended', '2025-01-13');
INSERT INTO medical_record (id, patient_id, doctor_id, diagnosis, prescription, notes, visit_date) VALUES ('mr-005', 'pat-007', 'doc-007', 'Seasonal allergy', 'Cetirizine 10mg once daily', 'Avoid known allergens', '2025-01-16');
INSERT INTO medical_record (id, patient_id, doctor_id, diagnosis, prescription, notes, visit_date) VALUES ('mr-006', 'pat-010', 'doc-002', 'Hypertension', 'Losartan 50mg once daily', 'Regular BP monitoring', '2025-01-19');
INSERT INTO medical_record (id, patient_id, doctor_id, diagnosis, prescription, notes, visit_date) VALUES ('mr-007', 'pat-013', 'doc-005', 'Frozen shoulder', 'Physiotherapy + Diclofenac 50mg twice daily', 'Follow-up in 2 weeks', '2025-01-22');

-- ------------------------------------------------------------
-- Bills (2 paid, 2 unpaid as per DOCX)
-- ------------------------------------------------------------
INSERT INTO bill (id, patient_id, appointment_id, total_amount, status, created_on) VALUES ('bill-001', 'pat-001', 'apt-001', 800.00, 'PAID', '2025-01-10');
INSERT INTO bill (id, patient_id, appointment_id, total_amount, status, created_on) VALUES ('bill-002', 'pat-003', 'apt-003', 1200.00, 'PAID', '2025-01-12');
INSERT INTO bill (id, patient_id, appointment_id, total_amount, status, created_on) VALUES ('bill-003', 'pat-005', 'apt-005', 1500.00, 'UNPAID', '2025-01-14');
INSERT INTO bill (id, patient_id, appointment_id, total_amount, status, created_on) VALUES ('bill-004', 'pat-007', 'apt-007', 600.00, 'UNPAID', '2025-01-16');

-- ------------------------------------------------------------
-- Doctor Ratings (for completed visits)
-- ------------------------------------------------------------
INSERT INTO doctor_rating (id, doctor_id, patient_id, stars, comment, rating_date) VALUES ('rating-001', 'doc-001', 'pat-001', 5, 'Very friendly and thorough explanation of diagnosis', '2025-01-10');
INSERT INTO doctor_rating (id, doctor_id, patient_id, stars, comment, rating_date) VALUES ('rating-002', 'doc-002', 'pat-002', 4, 'Good doctor, but wait time was long', '2025-01-11');
INSERT INTO doctor_rating (id, doctor_id, patient_id, stars, comment, rating_date) VALUES ('rating-003', 'doc-003', 'pat-003', 5, 'Excellent cardiologist, saved my father''s life', '2025-01-12');
INSERT INTO doctor_rating (id, doctor_id, patient_id, stars, comment, rating_date) VALUES ('rating-004', 'doc-004', 'pat-004', 3, 'Good, but hospital could be better', '2025-01-13');

-- ============================================================
-- End of seed data
-- ============================================================