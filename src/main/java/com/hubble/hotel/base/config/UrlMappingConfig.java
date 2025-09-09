package com.hubble.hotel.base.config;

import com.hubble.hotel.base.model.UrlMapping;
import org.springframework.boot.context.properties.ConfigurationProperties;
import org.springframework.stereotype.Component;

import java.util.ArrayList;
import java.util.List;

/**
 * Class: UrlMappingConfig
 * Created by Kundan on 11/07/2025.
 * Version: 1
 * Description: It will load these configurations and provide them to the application dynamically.
 */


@Component
@ConfigurationProperties(prefix = "url-mappings")
public class UrlMappingConfig {

    private List<UrlMapping> mappings = new ArrayList<>();

    public List<UrlMapping> getMappings() {
        return mappings;
    }

    public void setMappings(List<UrlMapping> mappings) {
        this.mappings = mappings;
    }

    @Override
    public String toString() {
        // Using StringBuilder for efficient string concatenation
        StringBuilder builder = new StringBuilder("UrlMappingConfig{");

        if (mappings != null) {
            builder.append(mappings.size()+"urlMappings=[");
            for (int i = 0; i < mappings.size(); i++) {
                builder.append(mappings.get(i).toString());  // Calls toString() for each UrlMapping
                if (i < mappings.size() - 1) {
                    builder.append(", ");
                }
            }
            builder.append("]");
        } else {
            builder.append("urlMappings=null");
        }

        builder.append("}");
        return builder.toString();
    }
}//end of class
