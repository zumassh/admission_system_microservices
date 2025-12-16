package com.admission_app.service_management_service;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.cloud.client.discovery.EnableDiscoveryClient;

@SpringBootApplication
@EnableDiscoveryClient
public class ServiceManagementServiceApplication {
    public static void main(String[] args) {
        SpringApplication.run(ServiceManagementServiceApplication.class, args);
    }
}