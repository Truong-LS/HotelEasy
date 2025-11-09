/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package Object;

/**
 *
 * @author Truong
 */
public class RoomDTO {

    private String hotelid;
    private String roomid;
    private int capacitychild;
    private int capacityadult;
    private int price;
    private double discount;
    private String typeroom;
    private int numberofbed;
    private int area;
    private String status;
//    private String hotelid;
//    private String roomid;
//    private int CapacityChild;
//    private int CapacityAdult;
//    private int Price;
//    private Double Discount;
//    private String TypeRoom;
//    private String Status;
//    private int area;
//   private int numberofbed;
///quyet
//    public RoomDTO(String hotelid, String roomid, int CapacityChild, int CapacityAdult, int Price, String Discount, String TypeRoom, String Status) {
//        this.hotelid = hotelid;
//        this.roomid = roomid;
//        this.CapacityChild = CapacityChild;
//        this.CapacityAdult = CapacityAdult;
//        this.Price = Price;
//        this.Discount = Discount;
//        this.TypeRoom = TypeRoom;
//        this.Status = Status;
//    }

    public RoomDTO() {
    }

    public RoomDTO(String hotelid, String roomid, int capacitychild, int capacityadult, int price, double discount, String typeroom, int numberofbed, int area, String status) {
        this.hotelid = hotelid;
        this.roomid = roomid;
        this.capacitychild = capacitychild;
        this.capacityadult = capacityadult;
        this.price = price;
        this.discount = discount;
        this.typeroom = typeroom;
        this.numberofbed = numberofbed;
        this.area = area;
        this.status = status;
    }

    public String getHotelid() {
        return hotelid;
    }

    public void setHotelid(String hotelid) {
        this.hotelid = hotelid;
    }

    public String getRoomid() {
        return roomid;
    }

    public void setRoomid(String roomid) {
        this.roomid = roomid;
    }

    public int getCapacitychild() {
        return capacitychild;
    }

    public void setCapacitychild(int capacitychild) {
        this.capacitychild = capacitychild;
    }

    public int getCapacityadult() {
        return capacityadult;
    }

    public void setCapacityadult(int capacityadult) {
        this.capacityadult = capacityadult;
    }

    public int getPrice() {
        return price;
    }

    public void setPrice(int price) {
        this.price = price;
    }

    public double getDiscount() {
        return discount;
    }

    public void setDiscount(double discount) {
        this.discount = discount;
    }

    public String getTyperoom() {
        return typeroom;
    }

    public void setTyperoom(String typeroom) {
        this.typeroom = typeroom;
    }

    public int getNumberofbed() {
        return numberofbed;
    }

    public void setNumberofbed(int numberofbed) {
        this.numberofbed = numberofbed;
    }

    public int getArea() {
        return area;
    }

    public void setArea(int area) {
        this.area = area;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

   

}
