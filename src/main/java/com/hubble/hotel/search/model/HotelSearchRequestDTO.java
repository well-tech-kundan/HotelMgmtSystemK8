package com.hubble.hotel.search.model;

import com.hubble.hotel.base.model.RequestParameters;

import java.time.LocalDate;
/**
 * Class: HotelSearchRequestDTO
 * Created by Kundan on 11/07/2025.
 * Version: This DTO represents the request data used internally by the service.
 * Description: This DTO represents the request data used internally by the service.
 */
public class HotelSearchRequestDTO  extends RequestParameters {
    private String location;
    private LocalDate checkInDate;
    private LocalDate checkOutDate;
    private int numberOfGuests;

    // Constructor, Getters and Setters
    public HotelSearchRequestDTO(String serviceId, long timestamp, String location, LocalDate checkInDate, LocalDate checkOutDate, int numberOfGuests) {

        super(serviceId, timestamp);
        System.out.println(">>>> IN HotelSearchRequestDTO :: " + serviceId);
        this.location = location;
        this.checkInDate = checkInDate;
        this.checkOutDate = checkOutDate;
        this.numberOfGuests = numberOfGuests;
    }

    public String getLocation() {
        return location;
    }

    public void setLocation(String location) {
        this.location = location;
    }

    public LocalDate getCheckInDate() {
        return checkInDate;
    }

    public void setCheckInDate(LocalDate checkInDate) {
        this.checkInDate = checkInDate;
    }

    public LocalDate getCheckOutDate() {
        return checkOutDate;
    }

    public void setCheckOutDate(LocalDate checkOutDate) {
        this.checkOutDate = checkOutDate;
    }

    public int getNumberOfGuests() {
        return numberOfGuests;
    }

    public void setNumberOfGuests(int numberOfGuests) {
        this.numberOfGuests = numberOfGuests;
    }
}//end of class
