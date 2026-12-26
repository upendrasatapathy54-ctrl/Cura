package org.pm.patientservice.repository;

import org.pm.patientservice.model.Patient;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.UUID;

@Repository
public interface PatientRepository extends JpaRepository<Patient, UUID> {
    boolean existsByEmail(String email);

    // Search by name
    java.util.List<Patient> findByFirstNameContainingOrLastNameContaining(String firstName, String lastName);

    // Find by active flag
    java.util.List<Patient> findByActiveTrue();
}