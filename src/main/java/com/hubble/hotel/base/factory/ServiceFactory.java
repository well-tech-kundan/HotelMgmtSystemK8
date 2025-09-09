package com.hubble.hotel.base.factory;

import com.hubble.hotel.base.config.UrlMappingConfig;
import com.hubble.hotel.base.model.UrlMapping;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.ApplicationContext;
import org.springframework.stereotype.Component;
import java.util.List;

/**
 * Factory component responsible for dynamically creating and returning service bean instances based on service type.
 * <p>
 * This class retrieves the URL-to-service mappings defined in the external {@code application.yml} configuration via {@link UrlMappingConfig},
 * searches for a {@link UrlMapping} entry matching the provided {@code serviceType},
 * loads the service class specified in the mapping, and obtains the corresponding Spring bean from the {@link ApplicationContext}.
 * </p>
 * <p>
 * This design decouples service instantiation logic from the rest of the application, promoting flexible, data-driven service routing.
 * New services can be added or updated simply by changing the configuration without modifying code.
 * </p>
 * <p>
 * Example mapping in <code>application.yml</code>:
 * <pre>
 * url-mappings:
 *   mappings:
 *     - path: search-hotel
 *       service: com.hubble.hotel.search.service.SearchHotelService
 *       paramTransformer: com.hubble.hotel.search.transformer.SearchParamTransformer
 *       description: "Handles search hotel service requests"
 *     - path: payment
 *       service: com.hubble.hotel.payment.PaymentService
 *       paramTransformer: com.example.payment.PaymentParamTransformer
 *       description: "Handles payment-related service requests"
 * </pre>
 * </p>
 *
 * <p>
 * Dependencies are injected via constructor injection for Spring-managed {@link ApplicationContext} and {@link UrlMappingConfig}.
 * </p>
 *
 * @author Kundan
 * @version 0.1 - 10-Jul-2025
 * @since 10-Jul-2025
 */
@Component
    public class ServiceFactory {

    private final ApplicationContext applicationContext;
    private final UrlMappingConfig urlMappingConfig;

    @Autowired
    public ServiceFactory(ApplicationContext applicationContext, UrlMappingConfig urlMappingConfig) {
        this.applicationContext = applicationContext;
        this.urlMappingConfig = urlMappingConfig;
    }

    /**
     * Dynamically creates and returns a service bean instance matching the specified service type using URL mappings defined in application.yml.
     * <p>
     * The method looks up the {@code url-mappings.mappings} section from external configuration,
     * finds the {@link UrlMapping} whose {@code path} matches the given {@code serviceType},
     * loads the configured service class, and retrieves its bean from the Spring application context.
     * </p>
     * <p>
     * Example mapping in <code>application.yml</code>:
     * <pre>
     * url-mappings:
     *   mappings:
     *     - path: search-hotel
     *       service: com.hubble.hotel.search.service.SearchHotelService
     *       paramTransformer: com.hubble.hotel.search.transformer.SearchParamTransformer
     *       description: "Handles search hotel service requests"
     *     - path: payment
     *       service: com.hubble.hotel.payment.PaymentService
     *       paramTransformer: com.example.payment.PaymentParamTransformer
     *       description: "Handles payment-related service requests"
     * </pre>
     * </p>
     *
     * @param serviceType the logical service path ("search-hotel", "payment", etc.) used to select the correct service implementation
     * @return the Spring bean instance of the mapped service class
     * @throws Exception                if the service class cannot be loaded or bean retrieval fails
     * @throws IllegalArgumentException if no service matching {@code serviceType} is configured
     */
    public Object createService(String serviceType) throws Exception {
        // Fetch the URL mappings from the configuration
        List<UrlMapping> urlMappings = urlMappingConfig.getMappings();
        // Search for the correct mapping for the given serviceType (path)
        for (UrlMapping mapping : urlMappings) {
            if (mapping.getPath().equals(serviceType)) {
                // Dynamically load the service class from the URL mapping configuration
                Class<?> serviceClass = Class.forName(mapping.getService());
                // Return the service bean from the Spring context
                return applicationContext.getBean(serviceClass);
            }
        }

        // If no matching service is found, throw an exception
        throw new IllegalArgumentException("No service found for path: " + serviceType);
    }
}//end of class ServiceFactory
