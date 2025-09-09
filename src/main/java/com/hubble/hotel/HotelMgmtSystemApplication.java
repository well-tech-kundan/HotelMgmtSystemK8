package com.hubble.hotel;

import com.hubble.hotel.base.config.UrlMappingConfig;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.CommandLineRunner;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.context.annotation.PropertySource;

/**
 * Class: HotelMgmtSystemApplication
 * Created by Kundan on 11/07/2025.
 * Version: 1
 * Description: his class will be annotated with @SpringBootApplication.
 */
@SpringBootApplication
public class HotelMgmtSystemApplication {

    @Autowired
    private UrlMappingConfig urlMappingConfig;


    public static void main(String[] args) {
        SpringApplication.run(HotelMgmtSystemApplication.class, args);
    }
//    @Override
//    public void run(String... args) throws Exception {
//        System.out.println("--- Application Properties ---");
//        System.out.println("App Name: " + myAppProperties.getName());
//        System.out.println("App Version: " + myAppProperties.getVersion());
//        System.out.println("App Description: " + myAppProperties.getDescription());
//        System.out.println("Settings Enabled: " + myAppProperties.getSettings().isEnabled());
//        System.out.println("Settings Max Items: " + myAppProperties.getSettings().getMaxItems());
//        System.out.println("Full Properties: " + myAppProperties.toString());
//        System.out.println("URL Properties: " + urlMappingConfig.toString());
//        System.out.println("----------------------------");
//    }
}
