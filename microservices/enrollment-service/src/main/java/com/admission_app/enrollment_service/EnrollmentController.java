package com.admission_app.enrollment_service;

import org.springframework.web.bind.annotation.*;
import java.util.*;

@RestController
@RequestMapping("/api/enrollments")
public class EnrollmentController {

    private List<Map<String, Object>> enrollments = new ArrayList<>();
    private Long nextId = 1L;

    @PostMapping
    public Map<String, Object> createEnrollment(@RequestBody Map<String, Object> enrollment) {
        enrollment.put("id", nextId++);
        enrollment.put("status", "PENDING");
        enrollment.put("createdAt", new Date());
        enrollments.add(enrollment);
        return enrollment;
    }

    @GetMapping
    public List<Map<String, Object>> getAllEnrollments() {
        return enrollments;
    }

    @GetMapping("/{id}")
    public Map<String, Object> getEnrollment(@PathVariable Long id) {
        return enrollments.stream()
                .filter(e -> id.equals(e.get("id")))
                .findFirst()
                .orElseThrow(() -> new RuntimeException("Enrollment not found"));
    }
}
