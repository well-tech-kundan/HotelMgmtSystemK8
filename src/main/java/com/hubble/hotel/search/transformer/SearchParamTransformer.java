package com.hubble.hotel.search.transformer;

import com.fasterxml.jackson.databind.ObjectMapper;
import com.hubble.hotel.base.model.RequestParameters;
import com.hubble.hotel.base.transformer.ParamTransformer;
import com.hubble.hotel.search.model.ExternalSearchRequest;
import com.hubble.hotel.search.model.HotelSearchRequestDTO;
import org.springframework.stereotype.Component;

import java.util.Map;

/**
 * Class: SearchParamTransformer
 * Created by Kundan on 11/07/2025.
 * Version: it transforms the external request (ExternalSearchRequest) into the internal request model (HotelSearchRequestDTO).
 * Description: it transforms the external request (ExternalSearchRequest) into the internal request model (HotelSearchRequestDTO).
 */
@Component
public class SearchParamTransformer implements ParamTransformer<Map<String, Object>> {

    private final ObjectMapper objectMapper;

    // Autowire ObjectMapper or create a new instance if Spring Boot doesn't provide one
    // Spring Boot typically provides one if you have 'spring-boot-starter-web'
    public SearchParamTransformer(ObjectMapper objectMapper) {
        this.objectMapper = objectMapper;
        // Optionally configure objectMapper if needed, e.g., for date formats
        // objectMapper.findAndRegisterModules(); // Good for Java 8 date/time types
    }

    @Override
    public RequestParameters transform(Map<String, Object> externalRequestMap) { // Changed input type to Map
        System.out.println(">>>> in SearchParamTransformer transform:: " + externalRequestMap);

        // First, convert the generic Map to your specific ExternalSearchRequest DTO
        ExternalSearchRequest externalRequest;
        try {
            externalRequest = objectMapper.convertValue(externalRequestMap, ExternalSearchRequest.class);
            System.out.println(">>>> Converted Map to ExternalSearchRequest: " + externalRequest);
        } catch (IllegalArgumentException e) {
            // Handle cases where the map doesn't match ExternalSearchRequest structure
            System.err.println("Error converting map to ExternalSearchRequest: " + e.getMessage());
            e.printStackTrace();
            throw new RuntimeException("Invalid search request format.", e); // Re-throw a meaningful exception
        }

        // Then, convert the ExternalSearchRequest into HotelSearchRequestDTO
        // Ensure HotelSearchRequestDTO can handle the fields from ExternalSearchRequest
        return new HotelSearchRequestDTO(
                "SearchHotelService",  // Example serviceId - should this be dynamic?
                System.currentTimeMillis(),  // Timestamp
                externalRequest.getLocation(), // Ensure ExternalSearchRequest has getLocation()
                externalRequest.getCheckInDate(), // Ensure ExternalSearchRequest has getCheckInDate()
                externalRequest.getCheckOutDate(), // Ensure ExternalSearchRequest has getCheckOutDate()
                externalRequest.getNumberOfGuests() // Ensure ExternalSearchRequest has getNumberOfGuests()
        );
    }
}//end of class