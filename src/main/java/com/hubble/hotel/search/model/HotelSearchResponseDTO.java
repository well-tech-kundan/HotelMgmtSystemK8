package com.hubble.hotel.search.model;

import com.hubble.hotel.base.model.Hotel;

import java.util.List;
/**
 * Class: HotelSearchResponseDTO
 * Created by Kundan on 11/07/2025.
 * Version: This DTO represents the search result and contains the list of available hotels.
 * Description: This DTO represents the search result and contains the list of available hotels.
 */
public class HotelSearchResponseDTO  {
    private List<Hotel> hotels;

    public List<Hotel> getHotels() {
        return hotels;
    }

    public void setHotels(List<Hotel> hotels) {
        this.hotels = hotels;
    }

}//end of class
