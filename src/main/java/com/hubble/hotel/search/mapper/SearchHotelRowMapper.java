package com.hubble.hotel.search.mapper;

import com.hubble.hotel.base.model.Hotel;
import org.springframework.jdbc.core.RowMapper;

import java.sql.ResultSet;
import java.sql.SQLException;

/**
 * Class: HotelRowMapper
 * Created by Kundan on 17/07/2025.
 * Version: 0.1
 * Description: RowMapper for Hotel Search result
 */
public class SearchHotelRowMapper implements RowMapper<Hotel> {
    @Override
    public Hotel mapRow(ResultSet rs, int rowNum) throws SQLException {
        return new Hotel(
                rs.getString("id"),
                rs.getString("chain_id"),
                rs.getString("name"),
                rs.getString("address"),
                rs.getString("room_type"),
                ""
        );
    }
}//end of class HotelRowMapper
