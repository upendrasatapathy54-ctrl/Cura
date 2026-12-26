package org.pm.patientservice.model;

import jakarta.persistence.*;
import java.util.UUID;

@Entity
public class Department {
    @Id
    @GeneratedValue(strategy = GenerationType.AUTO)
    private UUID id;

    @NotNull
    @Size(max = 100)
    private String name;

    @Size(max = 500)
    private String description;

    public UUID getId() { return id; }
    public void setId(UUID id) { this.id = id; }

    public @NotNull @Size(max = 100) String getName() { return name; }
    public void setName(@NotNull @Size(max = 100) String name) { this.name = name; }

    public @Size(max = 500) String getDescription() { return description; }
    public void setDescription(@Size(max = 500) String description) { this.description = description; }
}