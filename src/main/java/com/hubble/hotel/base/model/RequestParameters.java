package com.hubble.hotel.base.model;

/**
 * Class: RequestParameters
 * Created by Kundan on 11/07/2025.
 * Version:
 * Description: generic class that acts as a base class for different service-specific parameter models.
 */
public abstract class RequestParameters {
    // Common fields that may be shared across multiple services can be added here
    private String serviceId;
    private long timestamp;

    // Constructor, Getters, and Setters
    public RequestParameters(String serviceId, long timestamp) {
        this.serviceId = serviceId;
        this.timestamp = timestamp;
    }

    public String getServiceId() {
        return serviceId;
    }

    public void setServiceId(String serviceId) {
        this.serviceId = serviceId;
    }

    public long getTimestamp() {
        return timestamp;
    }

    public void setTimestamp(long timestamp) {
        this.timestamp = timestamp;
    }
}//end of class
