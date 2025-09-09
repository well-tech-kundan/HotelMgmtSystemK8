package com.hubble.hotel.search.dao;

import com.hubble.hotel.base.dao.GenericDao;
import com.hubble.hotel.base.model.Hotel;
import com.hubble.hotel.search.mapper.SearchHotelRowMapper;
import com.hubble.hotel.search.model.HotelSearchRequestDTO;
import lombok.RequiredArgsConstructor;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import java.util.List;

/**
 * Class: SeachHotelDao
 * Created by Kundan on 12/07/2025.
 * Version: 1
 * Description: Dao class for searching hotel
 */
@Repository
@RequiredArgsConstructor
public class SearchHotelDao {

    private final GenericDao genericDao;
    // Inject SQL queries from the YAML file


    @Value("${queries.hotel.find-by-id}")
    private String findByIdSql;

    @Value("${queries.hotel.find-by-location}")
    private String findByLocationSql;
    @Value("${queries.hotel.save}")
    private String saveSql;

    @Value("${queries.hotel.update}")
    private String updateSql;
//
//    @Value("${queries.hotel.delete-by-id}")
//    private String deleteByIdSql;

    public List<Hotel> getAvailbleHotels(HotelSearchRequestDTO request) {
        return genericDao.fetchAll(findByLocationSql,  new SearchHotelRowMapper(), request.getLocation());
    }

    public Hotel findById(Long id) {
         return genericDao.fetchById(findByLocationSql,  new SearchHotelRowMapper(), id);
    }

    public int save(Hotel hotel) {
        return genericDao.update(saveSql, hotel.getHotelName(), hotel.getAddress(), hotel.getRoomType());
    }

    public int update(Hotel hotel) {
        return genericDao.update(updateSql, hotel.getHotelName(), hotel.getRoomType(), hotel.getAddress());
    }

//    public int deleteById(Long id) {
//        return jdbcTemplate.update(deleteByIdSql, id);
//    }

}//end of class
