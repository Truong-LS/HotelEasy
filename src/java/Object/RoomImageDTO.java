/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package Object;

import java.util.List;

/**
 *
 * @author Truong
 */
public class RoomImageDTO {

    private String roomid;
    private String hotelid;
    private List<String> Image;

    public RoomImageDTO(String roomid, List<String> Image) {
        this.roomid = roomid;
        this.Image = Image;
    }

    public RoomImageDTO(String roomid, String hotelid, List<String> Image) {
        this.roomid = roomid;
        this.hotelid = hotelid;
        this.Image = Image;
    }

    public String getRoomid() {
        return roomid;
    }

    public void setRoomid(String roomid) {
        this.roomid = roomid;
    }

    public String getHotelid() {
        return hotelid;
    }

    public void setHotelid(String hotelid) {
        this.hotelid = hotelid;
    }

    public List<String> getImage() {
        return Image;
    }

    public void setImage(List<String> Image) {
        this.Image = Image;
    }

  

}