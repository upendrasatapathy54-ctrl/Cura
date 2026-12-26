package org.pm.patientservice.dto;

import jakarta.validation.constraints.*;
import java.time.LocalDate;

public class PatientRequestDTO {

    @NotBlank(message = "First name is required")
    @Size(max = 50, message = "First name should not exceed 50 characters")
    private String firstName;

    @NotBlank(message = "Last name is required")
    @Size(max = 50, message = "Last name should not exceed 50 characters")
    private String lastName;

    @NotNull(message = "Age is required")
    @Min(value = 0, message = "Age must be at least 0")
    @Max(value = 120, message = "Age must not exceed 120")
    private Integer age;

    @NotBlank(message = "Gender is required")
    @Size(max = 10, message = "Gender should not exceed 10 characters")
    private String gender;

    @NotBlank(message = "Phone is required")
    @Size(max = 15, message = "Phone should not exceed 15 characters")
    private String phone;

    @NotBlank(message = "Email is required")
    @Email(message = "Enter a valid email")
    private String email;

    @NotBlank(message = "Address is required")
    private String address;

    @Size(max = 5, message = "Blood group should not exceed 5 characters")
    private String bloodGroup;

    @NotBlank(message = "Registered date is required")
    private String registeredDate;


    public @NotBlank(message = "First name is required") @Size(max = 50, message = "First name should not exceed 50 characters") String getFirstName() {
        return firstName;
    }

    public void setFirstName(@NotBlank(message = "First name is required") @Size(max = 50, message = "First name should not exceed 50 characters") String firstName) {
        this.firstName = firstName;
    }

    public @NotBlank(message = "Last name is required") @Size(max = 50, message = "Last name should not exceed 50 characters") String getLastName() {
        return lastName;
    }

    public void setLastName(@NotBlank(message = "Last name is required") @Size(max = 50, message = "Last name should not exceed 50 characters") String lastName) {
        this.lastName = lastName;
    }

    public @NotNull(message = "Age is required") @Min(value = 0, message = "Age must be at least 0") @Max(value = 120, message = "Age must not exceed 120") Integer getAge() {
        return age;
    }

    public void setAge(@NotNull(message = "Age is required") @Min(value = 0, message = "Age must be at least 0") @Max(value = 120, message = "Age must not exceed 120") Integer age) {
        this.age = age;
    }

    public @NotBlank(message = "Gender is required") @Size(max = 10, message = "Gender should not exceed 10 characters") String getGender() {
        return gender;
    }

    public void setGender(@NotBlank(message = "Gender is required") @Size(max = 10, message = "Gender should not exceed 10 characters") String gender) {
        this.gender = gender;
    }

    public @NotBlank(message = "Phone is required") @Size(max = 15, message = "Phone should not exceed 15 characters") String getPhone() {
        return phone;
    }

    public void setPhone(@NotBlank(message = "Phone is required") @Size(max = 15, message = "Phone should not exceed 15 characters") String phone) {
        this.phone = phone;
    }

    public @NotBlank(message = "Email is required") @Email(message = "Enter a valid email") String getEmail() {
        return email;
    }

    public void setEmail(@NotBlank(message = "Email is required") @Email(message = "Enter a valid email") String email) {
        this.email = email;
    }

    public @NotBlank(message = "Address is required") String getAddress() {
        return address;
    }

    public void setAddress(@NotBlank(message = "Address is required") String address) {
        this.address = address;
    }

    public @Size(max = 5, message = "Blood group should not exceed 5 characters") String getBloodGroup() {
        return bloodGroup;
    }

    public void setBloodGroup(@Size(max = 5, message = "Blood group should not exceed 5 characters") String bloodGroup) {
        this.bloodGroup = bloodGroup;
    }

    public @NotBlank(message = "Registered date is required") String getRegisteredDate() {
        return registeredDate;
    }

    public void setRegisteredDate(@NotBlank(message = "Registered date is required") String registeredDate) {
        this.registeredDate = registeredDate;
    }
}