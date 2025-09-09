package com.hubble.hotel.search.service;

import com.hubble.hotel.base.model.Hotel;
import com.hubble.hotel.base.service.BaseService;
import com.hubble.hotel.search.dao.SearchHotelDao;
import com.hubble.hotel.search.model.HotelSearchRequestDTO;
import com.hubble.hotel.search.model.HotelSearchResponseDTO;
import lombok.RequiredArgsConstructor;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

/**
 * Class: HotelSearchService
 * Created by Kundan on 11/07/2025.
 * Version: Search Service for Hotel Searcing
 * Description: Search Service for Hotel Searcing
 */
@Service
@RequiredArgsConstructor
public class SearchHotelService implements BaseService<HotelSearchRequestDTO, HotelSearchResponseDTO> {

    private SearchHotelDao searchHotelDao;

    @Autowired
    public SearchHotelService(SearchHotelDao searchHotelDao) {
        this.searchHotelDao = searchHotelDao;
    }

    @Override
    public HotelSearchResponseDTO execute(HotelSearchRequestDTO request) {

        // Logic to search for hotels based on the request parameters
        List<Hotel> availableHotels = searchHotelDao.getAvailbleHotels(request);


//        if ("Paris".equalsIgnoreCase(request.getLocation())) {
//            availableHotels.add(new Hotel("Hotel Paris", "123 Paris St", "Deluxe Room", "paris_hotel_thumbnail.jpg"));
//            availableHotels.add(new Hotel("Luxury Paris Hotel", "456 Paris Blvd", "Suite", "luxury_paris_thumbnail.jpg"));
//        }

        // Create response DTO and set the list of available hotels
        HotelSearchResponseDTO response = new HotelSearchResponseDTO();
        response.setHotels(availableHotels);

        return response;
    }
}//end of class
