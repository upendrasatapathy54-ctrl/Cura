package org.pm.patientservice.service;

import org.pm.patientservice.model.Appointment;
import org.pm.patientservice.model.Doctor;
import org.pm.patientservice.model.Patient;
import org.pm.patientservice.repository.AppointmentRepository;
import org.pm.patientservice.repository.PatientRepository;
import org.pm.patientservice.repository.DoctorRepository;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDate;
import java.time.LocalTime;
import java.util.List;
import java.util.Optional;

@Service
public class AppointmentService {
    private final AppointmentRepository appointmentRepository;
    private final PatientRepository patientRepository;
    private final DoctorRepository doctorRepository;

    public AppointmentService(AppointmentRepository appointmentRepository,
                              PatientRepository patientRepository,
                              DoctorRepository doctorRepository) {
        this.appointmentRepository = appointmentRepository;
        this.patientRepository = patientRepository;
        this.doctorRepository = doctorRepository;
    }

    @Transactional
    public Appointment bookAppointment(UUID patientId, UUID doctorId, LocalDate appointmentDate, LocalTime appointmentTime, String reason) {
        Patient patient = patientRepository.findById(patientId)
                .orElseThrow(() -> new IllegalArgumentException("Patient not found"));
        Doctor doctor = doctorRepository.findById(doctorId)
                .orElseThrow(() -> new IllegalArgumentException("Doctor not found"));

        // Double booking check: same doctor, same date AND time must be rejected
        boolean conflict = appointmentRepository.findByDoctorIdAndTime(doctorId, appointmentTime, appointmentDate).stream().findAny().isPresent();
        if (conflict) {
            throw new IllegalStateException("Doctor already has an appointment at this date and time");
        }

        Appointment appointment = new Appointment();
        appointment.setPatient(patient);
        appointment.setDoctor(doctor);
        appointment.setAppointmentDate(appointmentDate);
        appointment.setAppointmentTime(appointmentTime);
        appointment.setReason(reason);
        appointment.setStatus(Appointment.Status.SCHEDULED);

        return appointmentRepository.save(appointment);
    }

    public Appointment.Status getAppointmentStatus(UUID id) {
        return appointmentRepository.findById(id).map(Appointment::getStatus).orElse(null);
    }

    @Transactional
    public Appointment completeAppointment(UUID id) {
        Appointment appointment = appointmentRepository.findById(id)
                .orElseThrow(() -> new IllegalArgumentException("Appointment not found"));
        appointment.setStatus(Appointment.Status.COMPLETED);
        return appointmentRepository.save(appointment);
    }

    @Transactional
    public Appointment cancelAppointment(UUID id) {
        Appointment appointment = appointmentRepository.findById(id)
                .orElseThrow(() -> new IllegalArgumentException("Appointment not found"));
        appointment.setStatus(Appointment.Status.CANCELLED);
        return appointmentRepository.save(appointment);
    }

    public java.util.List<Appointment> getAppointmentsByPatient(UUID patientId) {
        return appointmentRepository.findByPatientId(patientId);
    }

    public java.util.List<Appointment> getAppointmentsByDoctor(UUID doctorId) {
        return appointmentRepository.findByDoctorId(doctorId);
    }
}