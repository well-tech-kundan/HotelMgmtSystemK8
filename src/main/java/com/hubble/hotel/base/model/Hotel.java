package com.hubble.hotel.base.model;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Class: Hotel
 * Created by Kundan on 11/07/2025.
 * Version: Hotels
 * Description: Hotels
 */
@Data
@AllArgsConstructor
@NoArgsConstructor
public class Hotel {

    private String id;
    private String chainId;

    private String hotelName;
    private String address;
    private String roomType;
    private String thumbnailImage;
//    public String getId() {
//        return id;
//    }
//
//    public void setId(String id) {
//        this.id = id;
//    }
//
//    public String getChainId() {
//        return chainId;
//    }
//
//    public void setChainId(String chainId) {
//        this.chainId = chainId;
//    }
//
//
//    // Constructor, Getters and Setters
//    public Hotel(String id, String chainId,String hotelName, String address, String roomType) {
//        this.id = id;
//        this.chainId = chainId;
//        this.hotelName = hotelName;
//        this.address = address;
//        this.roomType = roomType;
//    }
//    public Hotel(String id, String chainId, String hotelName, String address, String roomType, String thumbnailImage) {
//        this.id = id;
//        this.chainId = chainId;
//        this.hotelName = hotelName;
//        this.address = address;
//        this.roomType = roomType;
//        this.thumbnailImage = thumbnailImage;
//    }
//
//
//    public String getHotelName() {
//        return hotelName;
//    }
//
//    public void setHotelName(String hotelName) {
//        this.hotelName = hotelName;
//    }
//
//    public String getAddress() {
//        return address;
//    }
//
//    public void setAddress(String address) {
//        this.address = address;
//    }
//
//    public String getRoomType() {
//        return roomType;
//    }
//
//    public void setRoomType(String roomType) {
//        this.roomType = roomType;
//    }
//
//    public String getThumbnailImage() {
//        return thumbnailImage;
//    }
//
//    public void setThumbnailImage(String thumbnailImage) {
//        this.thumbnailImage = thumbnailImage;
//    }
}
