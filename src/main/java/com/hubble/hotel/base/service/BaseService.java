package com.hubble.hotel.base.service;

/**
 * This is the base interface for all the Services within the Hotel Mgmt Module.
 * Service<T, R>, the types T and R are defined once for the entire interface and are
 * consistent across all implementations of the interface.
 * This makes it type-safe for the entire service because it ensures that the types for
 * T and R are consistent across all methods in the service interface.
 */
public interface BaseService <T, R> {
    R execute(T request);
}//end of interface
