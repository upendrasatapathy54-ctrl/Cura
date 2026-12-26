package org.pm.patientservice.service;

import org.pm.patientservice.model.Bill;
import org.pm.patientservice.model.Patient;
import org.pm.patientservice.model.Appointment;
import org.pm.patientservice.repository.BillRepository;
import org.pm.patientservice.repository.PatientRepository;
import org.pm.patientservice.repository.AppointmentRepository;
import org.springframework.stereotype.Service;
import java.util.List;
import java.util.UUID;
import java.util.stream.Collectors;

@Service
public class BillService {
    private final BillRepository billRepository;
    private final PatientRepository patientRepository;
    private final AppointmentRepository appointmentRepository;

    public BillService(BillRepository billRepository, PatientRepository patientRepository, AppointmentRepository appointmentRepository) {
        this.billRepository = billRepository;
        this.patientRepository = patientRepository;
        this.appointmentRepository = appointmentRepository;
    }

    public List<Bill> getAllBills() {
        return billRepository.findAll();
    }

    public List<Bill> getBillsByPatient(UUID patientId) {
        Patient patient = patientRepository.findById(patientId)
                .orElseThrow(() -> new IllegalArgumentException("Patient not found"));
        return billRepository.findAll().stream()
                .filter(b -> b.getPatient().getId().equals(patientId))
                .collect(Collectors.toList());
    }

    public Bill createBill(Bill bill) {
        Patient patient = patientRepository.findById(bill.getPatient().getId())
                .orElseThrow(() -> new IllegalArgumentException("Patient not found"));
        bill.setPatient(patient);
        bill.setStatus(Bill.Status.UNPAID);
        bill.setCreatedOn(LocalDate.now());
        // Calculate total from appointment if available
        if (bill.getAppointment() != null && bill.getAppointment().getId() != null) {
            Appointment appointment = appointmentRepository.findById(bill.getAppointment().getId())
                    .orElse(null);
            if (appointment != null && appointment.getStatus() == Appointment.Status.COMPLETED) {
                // Bill based on completed appointment
            }
        }
        return billRepository.save(bill);
    }

    public Bill updateBillStatus(UUID id, Bill.Status status) {
        Bill bill = billRepository.findById(id)
                .orElseThrow(() -> new IllegalArgumentException("Bill not found"));
        bill.setStatus(status);
        return billRepository.save(bill);
    }
}