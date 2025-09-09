package com.hubble.hotel.base.model;

/**
 * Class: UrlMapping
 * Created by Kundan on 11/07/2025.
 * Version: 1
 * Description: Application YML Mapping class
 */

public class UrlMapping {
    private String path;
    private String service;
    private String paramTransformer;
    private String description;
    public UrlMapping() {}
    public UrlMapping(String path, String service, String paramTransformer, String description) {
        this.path = path;
        this.service = service;
        this.paramTransformer = paramTransformer;
        this.description = description;
    }

    public String getPath() {
        return path;
    }

    public void setPath(String path) {
        this.path = path;
    }

    public String getService() {
        return service;
    }

    public void setService(String service) {
        this.service = service;
    }

    public String getParamTransformer() {
        return paramTransformer;
    }

    public void setParamTransformer(String paramTransformer) {
        this.paramTransformer = paramTransformer;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }
}//end of class
