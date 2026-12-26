package org.pm.patientservice.repository;

import org.pm.patientservice.model.Appointment;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.UUID;

@Repository
public interface AppointmentRepository extends JpaRepository<Appointment, UUID> {
    // Find appointments by patient
    java.util.List<Appointment> findByPatientId(UUID patientId);

    // Find appointments by doctor
    java.util.List<Appointment> findByDoctorId(UUID doctorId);

    // Find appointments by date
    java.util.List<Appointment> findByAppointmentDate(LocalDate appointmentDate);

    // Find appointments by status
    java.util.List<Appointment> findByStatus(Appointment.Status status);

    // Find appointments by doctor, date, and time (for double-booking check)
    java.util.List<Appointment> findByDoctorIdAndAppointmentDateAndAppointmentTime(
            UUID doctorId, LocalDate appointmentDate, LocalTime appointmentTime);
}