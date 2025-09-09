
package com.hubble.hotel.base.model;

import com.hubble.hotel.base.model.RoomType;

/**
 * @author Kundan
 * TODO: 08/06/2025
 *
 * This class define a room  of the Hotel
 */
public class Room {
    private int roomNumber;
    private int floor;
    private RoomType roomType;

    //Clas constructor with parameters
    public Room(int roomNumber, int floor, RoomType roomType) {
        this.roomNumber = roomNumber;
        this.floor = floor;
        this.roomType = roomType;
    }

    public int getRoomNumber() {
        return roomNumber;
    }

    public void setRoomNumber(int roomNumber) {
        this.roomNumber = roomNumber;
    }

    public int getFloor() {
        return floor;
    }

    public void setFloor(int floor) {
        this.floor = floor;
    }

    public RoomType getRoomType() {
        return roomType;
    }

    public void setRoomType(RoomType roomType) {
        this.roomType = roomType;
    }

    @Override
    public String toString() {
        return "Room Number :"+this.roomNumber + " Floor : " + this.floor + " Room Type : " + roomType;
    }
}//end of class Rooms
