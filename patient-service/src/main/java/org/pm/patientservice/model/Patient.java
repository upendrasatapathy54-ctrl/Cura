package org.pm.patientservice.model;

import jakarta.persistence.*;
import jakarta.validation.constraints.*;
import java.time.LocalDate;
import java.util.UUID;

@Entity
public class Patient {
    @Id
    @GeneratedValue(strategy = GenerationType.AUTO)
    private UUID id;

    @NotNull
    @Size(max = 50)
    @Column(name = "first_name")
    private String firstName;

    @NotNull
    @Size(max = 50)
    @Column(name = "last_name")
    private String lastName;

    @NotNull
    @Min(0)
    @Max(120)
    private Integer age;

    @NotNull
    @Size(max = 10)
    private String gender;

    @NotNull
    @Size(max = 15)
    private String phone;

    @NotNull
    @Email
    @Column(unique = true)
    private String email;

    @NotNull
    @Size(max = 200)
    private String address;

    @Size(max = 5)
    private String bloodGroup;

    @NotNull
    private LocalDate registeredOn;

    @Column(name = "active", nullable = false, columnDefinition = "boolean default true")
    private Boolean active = true;

    public UUID getId() { return id; }
    public void setId(UUID id) { this.id = id; }

    public @NotNull @Size(max = 50) String getFirstName() { return firstName; }
    public void setFirstName(@NotNull @Size(max = 50) String firstName) { this.firstName = firstName; }

    public @NotNull @Size(max = 50) String getLastName() { return lastName; }
    public void setLastName(@NotNull @Size(max = 50) String lastName) { this.lastName = lastName; }

    public @Min(0) @Max(120) Integer getAge() { return age; }
    public void setAge(@Min(0) @Max(120) Integer age) { this.age = age; }

    public @NotNull @Size(max = 10) String getGender() { return gender; }
    public void setGender(@NotNull @Size(max = 10) String gender) { this.gender = gender; }

    public @NotNull @Size(max = 15) String getPhone() { return phone; }
    public void setPhone(@NotNull @Size(max = 15) String phone) { this.phone = phone; }

    public @NotNull @Email String getEmail() { return email; }
    public void setEmail(@NotNull @Email String email) { this.email = email; }

    public @NotNull @Size(max = 200) String getAddress() { return address; }
    public void setAddress(@NotNull @Size(max = 200) String address) { this.address = address; }

    public @Size(max = 5) String getBloodGroup() { return bloodGroup; }
    public void setBloodGroup(@Size(max = 5) String bloodGroup) { this.bloodGroup = bloodGroup; }

    public @NotNull LocalDate getRegisteredOn() { return registeredOn; }
    public void setRegisteredOn(@NotNull LocalDate registeredOn) { this.registeredOn = registeredOn; }

    public Boolean getActive() { return active; }
    public void setActive(Boolean active) { this.active = active; }
}