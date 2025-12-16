package com.admission_app.auth_service;

import org.springframework.web.bind.annotation.*;
import java.util.*;

@RestController
@RequestMapping("/api/auth")
public class AuthController {

    @PostMapping("/login")
    public Map<String, String> login(@RequestBody Map<String, String> credentials) {
        String username = credentials.get("username");
        String password = credentials.get("password");

        if ("user".equals(username) && "password".equals(password)) {
            Map<String, String> response = new HashMap<>();
            response.put("token", "fake-jwt-token-" + System.currentTimeMillis());
            response.put("username", username);
            return response;
        }

        throw new RuntimeException("Invalid credentials");
    }

    @GetMapping("/validate")
    public Map<String, String> validate(@RequestHeader("Authorization") String token) {
        Map<String, String> response = new HashMap<>();
        response.put("valid", "true");
        return response;
    }
}