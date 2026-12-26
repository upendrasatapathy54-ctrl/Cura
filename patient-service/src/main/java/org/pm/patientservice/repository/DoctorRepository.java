package org.pm.patientservice.repository;

import org.pm.patientservice.model.Doctor;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.UUID;

@Repository
public interface DoctorRepository extends JpaRepository<Doctor, UUID> {
    boolean existsByEmail(String email);

    Doctor findBySpecialization(String specialization);
}