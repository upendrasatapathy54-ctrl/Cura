package org.pm.patientservice.model;

import jakarta.persistence.*;
import java.time.LocalDate;
import java.util.UUID;
import java.util.List;

@Entity
public class Bill {
    @Id
    @GeneratedValue(strategy = GenerationType.AUTO)
    private UUID id;

    @NotNull
    @ManyToOne
    @JoinColumn(name = "patient_id", nullable = false)
    private Patient patient;

    @ManyToOne
    @JoinColumn(name = "appointment_id")
    private Appointment appointment;

    @NotNull
    @ElementCollection
    @CollectionTable(name = "bill_items", joinColumns = @JoinColumn(name = "bill_id"))
    public static class BillItem {
        @Size(max = 100)
        private String name; // medicine/item name

        @Min(0)
        private Integer quantity;

        @Min(0)
        private Double price;

        @Size(max = 100)
        private String instructions;
    }

    @NotNull
    private Double totalAmount;

    @Enumerated(EnumType.STRING)
    private Status status; // PAID, UNPAID

    @NotNull
    private LocalDate createdOn;

    public UUID getId() { return id; }
    public void setId(UUID id) { this.id = id; }

    public Patient getPatient() { return patient; }
    public void setPatient(Patient patient) { this.patient = patient; }

    public Appointment getAppointment() { return appointment; }
    public void setAppointment(Appointment appointment) { this.appointment = appointment; }

    public Double getTotalAmount() { return totalAmount; }
    public void setTotalAmount(Double totalAmount) { this.totalAmount = totalAmount; }

    public Status getStatus() { return status; }
    public void setStatus(Status status) { this.status = status; }

    public LocalDate getCreatedOn() { return createdOn; }
    public void setCreatedOn(LocalDate createdOn) { this.createdOn = createdOn; }

    public enum Status {
        PAID, UNPAID
    }
}