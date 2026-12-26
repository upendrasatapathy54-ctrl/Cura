package org.pm.patientservice.controller;

import org.pm.patientservice.model.Bill;
import org.pm.patientservice.service.BillService;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.UUID;

@RestController
@RequestMapping("/api/bills")
public class BillController {
    private final BillService billService;

    public BillController(BillService billService) {
        this.billService = billService;
    }

    @GetMapping
    public ResponseEntity<List<Bill>> getAllBills() {
        return ResponseEntity.ok().body(billService.getAllBills());
    }

    @GetMapping("/patient/{patientId}")
    public ResponseEntity<List<Bill>> getBillsByPatient(@PathVariable UUID patientId) {
        return ResponseEntity.ok().body(billService.getBillsByPatient(patientId));
    }

    @PostMapping
    public ResponseEntity<Bill> createBill(@RequestBody Bill bill) {
        return ResponseEntity.ok().body(billService.createBill(bill));
    }

    @PutMapping("/{id}/status")
    public ResponseEntity<Bill> updateBillStatus(@PathVariable UUID id, @RequestBody Bill.Status status) {
        return ResponseEntity.ok().body(billService.updateBillStatus(id, status));
    }
}