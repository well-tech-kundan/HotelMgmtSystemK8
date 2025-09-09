package com.hubble.hotel.base.controllers;

import com.hubble.hotel.base.transformer.ParamTransformer;
import com.hubble.hotel.base.factory.ServiceFactory;
import com.hubble.hotel.base.factory.ParamTransformerFactory;
import com.hubble.hotel.base.service.BaseService;
import com.hubble.hotel.base.model.RequestParameters;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.LinkedHashMap;
import java.util.Map;

/**
 * GenericController is a centralized REST controller responsible for dynamically handling all incoming requests
 * based on service configurations declared externally in {@code application.yml}.
 * <p>
 * It abstracts the routing logic by mapping incoming service type identifiers to their corresponding service implementations
 * and parameter transformers, both configured via URL mappings in the YAML file. This decouples service instantiation
 * from the controller logic, enabling flexible addition and modification of services without code changes.
 * </p>
 * <p>
 * Responsibilities include:
 * <ul>
 *   <li>Routing requests dynamically to the correct service based on the {@code serviceType} path variable</li>
 *   <li>Applying the appropriate {@link ParamTransformer} to adapt incoming request parameters into typed requests</li>
 *   <li>Executing the business logic encapsulated in configured service beans retrieved from the Spring context</li>
 *   <li>Constructing structured responses with success or error details</li>
 * </ul>
 * </p>
 * <p>
 * This design facilitates maintainability, scalability, and a clean separation of concerns between request handling,
 * parameter adaptation, and business logic execution.
 * </p>
 *
 * @author Kundan Lal
 * @version 0.2 - 10-Jul-2025
 * @since 10-Jul-2025
 */
@RestController
@RequestMapping("/api")
public class GenericController {

    /**
     * '@Autowired should not be used on final fields unless you're using constructor injection.
     */
    private final ServiceFactory serviceFactory;

    private final ParamTransformerFactory paramTransformerFactory;

    /**
     * Constructor injection promotes immutability, improves testability, and clearly defines dependencies,
     * making it the recommended best practice for Spring.
     * For testing simply instantiate the class directly in your tests
     * and pass in mock objects for its dependencies, without needing "Spring's context".
     *
     * @param serviceFactory to build the service
     * @param paramTransformerFactory to build the transformer to convert incoming request to internal request,
     */
    @Autowired
    public GenericController(ServiceFactory serviceFactory, ParamTransformerFactory paramTransformerFactory) {
        this.serviceFactory = serviceFactory;
        this.paramTransformerFactory = paramTransformerFactory;
        System.out.println("===== in GenericController");
    }


    /**
     * Handles HTTP GET and POST requests dynamically by routing them to the appropriate service based on the {@code serviceType} path variable.
     * <p>
     * The method accepts a service type from the request URL, along with a request body as a map of key-value pairs.
     * It then performs the following steps:
     * </p>
     * <ol>
     *   <li>Uses a factory to create the corresponding service instance for the requested {@code serviceType} based on configuration mappings.</li>
     *   <li>Obtains the associated {@link ParamTransformer} to transform the raw request parameters into a typed {@link RequestParameters} object.</li>
     *   <li>Executes the service with the transformed request parameters.</li>
     *   <li>Constructs a response map capturing status, message, and service response data, which is returned as JSON.</li>
     * </ol>
     * <p>
     * Any exceptions during processing are caught and logged; the response map is updated to indicate an error with relevant details.
     * </p>
     * <p>
     * This pattern enables flexible and maintainable dynamic routing and request handling where new service paths can be added or updated
     * via external configuration without changing controller code.
     * </p>
     *
     * @param serviceType the service path extracted from the URL, which maps to a configured business service
     * @param requestBodyMap the incoming request payload as a map of parameters
     * @return a map representing the JSON response with keys "status", "message", and optionally "data"
     * @throws Exception if any error occurs during service lookup, parameter transformation, or service execution
     */
    @RequestMapping(value = "/{serviceType}", method = {RequestMethod.GET, RequestMethod.POST})
    public Map<String, Object> handleRequest(@PathVariable String serviceType, @RequestBody Map<String, Object> requestBodyMap) throws Exception {
        Map<String, Object> responseMap = new LinkedHashMap<>(); // Use LinkedHashMap to maintain order
        try {
            System.out.println("===== in handleRequest for serviceType: " + serviceType);
            System.out.println("===== Received Request Body as Map: " + requestBodyMap);

            // ... (your existing logic to call service and get response) ...
            Object service = serviceFactory.createService(serviceType);
            ParamTransformer paramTransformer = paramTransformerFactory.getParamTransformer(serviceType);
            RequestParameters transformedRequest = paramTransformer.transform(requestBodyMap);
            BaseService<RequestParameters, ?> serviceInstance = (BaseService<RequestParameters, ?>) service;
            Object serviceResponse = serviceInstance.execute(transformedRequest); // Renamed to avoid conflict

            responseMap.put("status", "success");
            responseMap.put("message", "Request handled successfully by " + serviceType);
            responseMap.put("data", serviceResponse); // Include the actual service response here

        } catch (Exception e) {
            e.printStackTrace();
            responseMap.put("status", "error");
            responseMap.put("message", "Error handling request for " + serviceType + ": " + e.getMessage());
            // For error responses, you might want to return ResponseEntity with an HTTP error status (e.g., 500)
            // throw e;
            // Re-throw if you have @ControllerAdvice for global error handling
        }// end of try catch
        return responseMap; // Spring will convert this Map to JSON
    } //end of method handleRequest

}//end of class GenericController
