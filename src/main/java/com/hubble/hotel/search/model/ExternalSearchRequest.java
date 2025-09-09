package com.hubble.hotel.search.model;

import java.time.LocalDate;

/**
 * Class: ExternalSearchRequest
 * Created by Kundan on 11/07/2025.
 * Version:
 * Description: This class represents the external request coming from the client, which will be transformed by the param
 */
public class ExternalSearchRequest {
    private String location;
    private LocalDate checkInDate;
    private LocalDate checkOutDate;
    private int numberOfGuests;

    // Getters and Setters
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

    @Override
    public String toString() {
        return "ExternalSearchRequest{" +
                "location='" + this.location + '\'' +
                ", checkIn='" + this.checkInDate + '\'' +
                ", checkOut='" + this.checkOutDate + '\'' +
                ", guests=" + this.numberOfGuests +
                '}';
    }
}//end of class
