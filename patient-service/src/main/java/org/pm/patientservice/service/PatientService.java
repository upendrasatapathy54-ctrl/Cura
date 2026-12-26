package org.pm.patientservice.service;

import org.pm.patientservice.model.Patient;
import org.pm.patientservice.model.Doctor;
import org.pm.patientservice.dto.PatientRequestDTO;
import org.pm.patientservice.dto.PatientResponseDTO;
import org.pm.patientservice.exception.EmailAlreadyExistsException;
import org.pm.patientservice.exception.PatientNotFoundException;
import org.pm.patientservice.mapper.PatientMapper;
import org.pm.patientservice.repository.PatientRepository;
import org.pm.patientservice.repository.DoctorRepository;
import org.springframework.stereotype.Service;

import java.time.LocalDate;
import java.util.List;
import java.util.UUID;
import java.util.stream.Collector;
import java.util.stream.Collectors;

@Service
public class PatientService {
    private final PatientRepository patientRepository;
    private final DoctorRepository doctorRepository;
    private final PatientMapper patientMapper;

    public PatientService(PatientRepository patientRepository, DoctorRepository doctorRepository, PatientMapper patientMapper) {
        this.patientRepository = patientRepository;
        this.doctorRepository = doctorRepository;
        this.patientMapper = patientMapper;
    }


    public List<PatientResponseDTO> getPatients(String firstNameFilter, String lastNameFilter, Integer page, Integer size) {
        java.util.List<Patient> patients;

        if (firstNameFilter != null || lastNameFilter != null) {
            String fn = firstNameFilter != null ? firstNameFilter : "";
            String ln = lastNameFilter != null ? lastNameFilter : "";
            patients = patientRepository.findByFirstNameContainingOrLastNameContaining(fn, ln);
        } else {
            patients = patientRepository.findByActiveTrue();
        }

        return patients.stream()
                .limit(size != null ? size : patients.size())
                .skip(page != null && page > 0 ? (long)(page - 1) * (size != null ? size : 10) : 0)
                .map(patientMapper::toDTO)
                .collect(Collectors.toList());
    }

    public int getPatientCount(String firstNameFilter, String lastNameFilter) {
        java.util.List<Patient> patients;

        if (firstNameFilter != null || lastNameFilter != null) {
            String fn = firstNameFilter != null ? firstNameFilter : "";
            String ln = lastNameFilter != null ? lastNameFilter : "";
            patients = patientRepository.findByFirstNameContainingOrLastNameContaining(fn, ln);
        } else {
            patients = patientRepository.findByActiveTrue();
        }

        return patients.size();
    }

    public PatientResponseDTO getPatientById(UUID id) {
        Patient patient = patientRepository.findById(id).orElseThrow(() -> new PatientNotFoundException("Patient not found with ID " + id));
        return patientMapper.toDTO(patient);
    }

    public PatientResponseDTO createPatient(PatientRequestDTO patientRequestDTO) {
        if (patientRepository.existsByEmail(patientRequestDTO.getEmail())) {
            throw new EmailAlreadyExistsException("A patient with this Email already exists " + patientRequestDTO.getEmail());
        }

        Patient patient = patientMapper.toModel(patientRequestDTO);
        patient.setRegisteredOn(LocalDate.now());
        patient.setActive(true);
        patient = patientRepository.save(patient);
        return patientMapper.toDTO(patient);
    }

    public PatientResponseDTO updatePatient(UUID id, PatientRequestDTO patientRequestDTO) {
        Patient patient = patientRepository.findById(id).orElseThrow(() -> new PatientNotFoundException("Patient not found with ID " + id));

        if (patientRepository.existsByEmail(patientRequestDTO.getEmail()) && !patient.getEmail().equals(patientRequestDTO.getEmail())) {
            throw new EmailAlreadyExistsException("A patient with this Email already exists " + patientRequestDTO.getEmail());
        }

        patient.setFirstName(patientRequestDTO.getFirstName());
        patient.setLastName(patientRequestDTO.getLastName());
        patient.setAge(patientRequestDTO.getAge());
        patient.setGender(patientRequestDTO.getGender());
        patient.setPhone(patientRequestDTO.getPhone());
        patient.setEmail(patientRequestDTO.getEmail());
        patient.setAddress(patientRequestDTO.getAddress());
        patient.setBloodGroup(patientRequestDTO.getBloodGroup());

        Patient updatedPatient = patientRepository.save(patient);
        return patientMapper.toDTO(updatedPatient);
    }

    public void deletePatient(UUID id) {
        Patient patient = patientRepository.findById(id).orElseThrow(() -> new PatientNotFoundException("Patient not found with ID " + id));
        patient.setActive(false);
        patientRepository.save(patient);
    }
}