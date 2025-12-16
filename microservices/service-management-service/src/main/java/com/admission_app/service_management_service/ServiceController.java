package com.admission_app.service_management_service;

import org.springframework.web.bind.annotation.*;
import java.util.*;

@RestController
@RequestMapping("/api/services")
public class ServiceController {

    private List<Map<String, Object>> services = new ArrayList<>();
    private Long nextId = 1L;

    public ServiceController() {
        // Начальные данные
        createService(Map.of(
                "name", "Приемная комиссия общая консультация",
                "description", "Консультации по поступлению",
                "freeSlots", 15
        ));
        createService(Map.of(
                "name", "Институт довузовской подготовки",
                "description", "Подготовка к вступительным экзаменам",
                "freeSlots", 8
        ));
    }

    @GetMapping
    public List<Map<String, Object>> getAllServices() {
        return services;
    }

    @GetMapping("/{id}")
    public Map<String, Object> getService(@PathVariable Long id) {
        return services.stream()
                .filter(s -> id.equals(s.get("id")))
                .findFirst()
                .orElseThrow(() -> new RuntimeException("Service not found"));
    }

    @PostMapping
    public Map<String, Object> createService(@RequestBody Map<String, Object> service) {
        service.put("id", nextId++);
        services.add(service);
        return service;
    }

    @PutMapping("/{id}/slot")
    public Map<String, Object> updateSlots(@PathVariable Long id, @RequestParam int change) {
        Map<String, Object> service = getService(id);
        int currentSlots = (int) service.get("freeSlots");
        service.put("freeSlots", currentSlots + change);
        return service;
    }
}
