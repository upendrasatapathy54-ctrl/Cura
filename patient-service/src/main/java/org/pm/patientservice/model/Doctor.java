package org.pm.patientservice.model;

import jakarta.persistence.*;
import jakarta.validation.constraints.*;
import java.time.LocalDate;

@Entity
public class Doctor {
    @Id
    @GeneratedValue(strategy = GenerationType.AUTO)
    private UUID id;

    @NotNull
    @Size(max = 100)
    private String name;

    @NotNull
    @Size(max = 100)
    private String specialization;

    @NotNull
    @Size(max = 20)
    private String phone;

    @NotNull
    @Email
    @Column(unique = true)
    private String email;

    @Size(max = 100)
    private String consultingFees;

    public UUID getId() { return id; }
    public void setId(UUID id) { this.id = id; }

    public @NotNull @Size(max = 100) String getName() { return name; }
    public void setName(@NotNull @Size(max = 100) String name) { this.name = name; }

    public @NotNull @Size(max = 100) String getSpecialization() { return specialization; }
    public void setSpecialization(@NotNull @Size(max = 100) String specialization) { this.specialization = specialization; }

    public @NotNull @Size(max = 20) String getPhone() { return phone; }
    public void setPhone(@NotNull @Size(max = 20) String phone) { this.phone = phone; }

    public @NotNull @Email String getEmail() { return email; }
    public void setEmail(@NotNull @Email String email) { this.email = email; }

    public @Size(max = 100) String getConsultingFees() { return consultingFees; }
    public void setConsultingFees(@Size(max = 100) String consultingFees) { this.consultingFees = consultingFees; }
}