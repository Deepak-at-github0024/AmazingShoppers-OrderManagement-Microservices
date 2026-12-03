package com.example.product_service;

import org.springframework.boot.ApplicationRunner;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.core.env.Environment;

@Configuration
public class ConfigVerifier {

    @Bean
    public ApplicationRunner runner(Environment env) {
        return args -> {

            System.out.println("=================================");
            System.out.println("PRODUCT_DB_URL = "
                    + env.getProperty("PRODUCT_DB_URL"));

            System.out.println("spring.datasource.url = "
                    + env.getProperty("spring.datasource.url"));

            System.out.println("spring.datasource.username = "
                    + env.getProperty("spring.datasource.username"));

            System.out.println("=================================");
        };
    }
}