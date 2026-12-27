package com.example.pharmacy;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RestController;

@RestController
public class MedicineController {
    private final MedicineService service;

    public MedicineController(MedicineService service) {
        this.service = service;
    }

    @GetMapping("/api/v1/medicines/{id}")
    public Medicine getMedicine(@PathVariable Long id) {
        return service.getById(id);
    }

    @PutMapping("/api/v1/medicines/{id}")
    public String updateMedicine(@PathVariable Long id, @RequestBody Medicine medicine) {
        service.update(new Medicine(id, medicine.name(), medicine.price()));
        return "Cập nhật thuốc thành công";
    }
}
