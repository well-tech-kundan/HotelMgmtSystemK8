package com.hubble.hotel.base.factory;

import com.hubble.hotel.base.config.UrlMappingConfig;
import com.hubble.hotel.base.model.UrlMapping;
import com.hubble.hotel.base.transformer.ParamTransformer;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.ApplicationContext;
import org.springframework.stereotype.Component;

import java.util.List;

/**
 * Factory component responsible for providing the appropriate {@link ParamTransformer} instance based on service type.
 * <p>
 * This class reads the URL-to-service mappings from the external {@code application.yml} configuration through {@link UrlMappingConfig},
 * dynamically loads the configured parameter transformer class for the specified service type,
 * and retrieves the corresponding Spring bean from the {@link ApplicationContext}.
 * </p>
 * <p>
 * Using this factory abstracts the logic of locating and instantiating parameter transformers, enabling flexible configuration-driven
 * input adaptations without tightly coupling the controller or services to specific transformer implementations.
 * </p>
 * <p>
 * Example configuration snippet in <code>application.yml</code>:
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
 * <p>
 * The factory uses constructor injection for its dependencies {@link ApplicationContext} and {@link UrlMappingConfig}.
 * </p>
 *
 * @author Kundan
 * @version 0.1 - 10-Jul-2025
 * @since 10-Jul-2025
 */
@Component
public class ParamTransformerFactory {

    /**
     * '@Autowired should not be used on final fields unless  using constructor injection.
     */
    @Autowired
    private final ApplicationContext applicationContext;
    @Autowired
    private final UrlMappingConfig urlMappingConfig;

    @Autowired
    public ParamTransformerFactory(ApplicationContext applicationContext, UrlMappingConfig urlMappingConfig) {
        this.applicationContext = applicationContext;
        this.urlMappingConfig = urlMappingConfig;
    }


    /**
     * Dynamically retrieves the parameter transformer bean for the specified service type using mappings defined in application.yml.
     * <p>
     * This method searches the {@code url-mappings.mappings} section in the external YAML configuration for a mapping whose {@code path} matches the given {@code serviceType}.
     * It then loads the specified {@code paramTransformer} class and obtains its bean instance from the Spring application context.
     * The transformer enables input adaptation for service requests according to business needs.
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
     * @param serviceType the logical service path ("search-hotel", "payment", etc.) used to find the appropriate ParamTransformer
     * @return the Spring bean implementing ParamTransformer for the mapped service
     * @throws Exception                if the transformer class cannot be loaded or the bean cannot be retrieved
     * @throws IllegalArgumentException if there is no mapping for {@code serviceType}
     */
    public ParamTransformer getParamTransformer(String serviceType) throws Exception {

        List<UrlMapping> urlMappings = urlMappingConfig.getMappings();

        // Loop through the URL mappings and find the corresponding param transformer for serviceType
        for (UrlMapping mapping : urlMappings) {
            if (mapping.getPath().equals(serviceType)) {
                // Dynamically load the ParamTransformer class from the configuration
                System.out.println(" >>>>>> === mapping.getParamTransformer() " + mapping.getParamTransformer());
                Class<?> transformerClass = Class.forName(mapping.getParamTransformer());

                System.out.println(" >>>>>> === mapping.getParamTransformer() " + transformerClass.getName());
                System.out.println(" >>>>>> === mapping.getParamTransformer() " + transformerClass.getClass());
                // Return the ParamTransformer bean from the Spring application context
                return (ParamTransformer) applicationContext.getBean(transformerClass);
            }
        }

        throw new IllegalArgumentException("No ParamTransformer configured for path: " + serviceType);
    }//end of method getParamTransformer

}//end of class ParamTransformerFactory
