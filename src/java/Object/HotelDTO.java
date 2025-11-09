/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package Object;

import java.io.Serializable;

/**
 *
 * @author Lenovo
 */
public class HotelDTO  implements Serializable{
//    private String HotelID, PersonName,city, district , Streets,NameHotel;
//    private String RateHotel;
//    private int approved;
//    private  double  discount;
//    private  double  price;
//    public double getDiscount() {
//        return discount;
//    }
//
//    public void setDiscount(double discount) {
//        this.discount = discount;
//    }
//
//    public HotelDTO(String HotelID, String city, String district, String Streets, String NameHotel, String RateHotel, double discount, double price) {
//        this.HotelID = HotelID;
//        this.city = city;
//        this.district = district;
//        this.Streets = Streets;
//        this.NameHotel = NameHotel;
//        this.RateHotel = RateHotel;
//        this.discount = discount;
//        this.price = price;
//    }
//
//    public double getPrice() {
//        return price;
//    }
//
//    public void setPrice(double price) {
//        this.price = price;
//    }
//
//    
//    
//
//    public HotelDTO(String HotelID, String PersonID, String city, String district, String Streets, String NameHotel, String RateHotel, int approved) {
//        this.HotelID = HotelID;
//        this.PersonName = PersonID;
//        this.city = city;
//        this.district = district;
//        this.Streets = Streets;
//        this.NameHotel = NameHotel;
//        this.RateHotel = RateHotel;
//        this.approved = approved;
//        
//    }
//
//    public HotelDTO() {
//    }
//
//    public String getHotelID() {
//        return HotelID;
//    }
//
//    public void setHotelID(String HotelID) {
//        this.HotelID = HotelID;
//    }
//
//    public String getPersonID() {
//        return PersonName;
//    }
//
//    public void setPersonID(String PersonID) {
//        this.PersonName = PersonID;
//    }
//
//    public String getCity() {
//        return city;
//    }
//
//    public void setCity(String city) {
//        this.city = city;
//    }
//
//    public String getDistrict() {
//        return district;
//    }
//
//    public void setDistrict(String district) {
//        this.district = district;
//    }
//
//    public String getStreets() {
//        return Streets;
//    }
//
//    public void setStreets(String Streets) {
//        this.Streets = Streets;
//    }
//
//    public String getNameHotel() {
//        return NameHotel;
//    }
//
//    public void setNameHotel(String NameHotel) {
//        this.NameHotel = NameHotel;
//    }
//
//    public String getRateHotel() {
//        return RateHotel;
//    }
//
//    public void setRateHotel(String RateHotel) {
//        this.RateHotel = RateHotel;
//    }
//
//    public int getApproved() {
//        return approved;
//    }
//
//    public void setApproved(int approved) {
//        this.approved = approved;
//    }
//
//    @Override
//    public String toString() {
//        return "HotelDTA{" + "HotelID=" + HotelID + ", PersonID=" + PersonName + ", city=" + city + ", district=" + district + ", Streets=" + Streets + ", NameHotel=" + NameHotel + ", RateHotel=" + RateHotel + ", approved=" + approved + '}';
//    }
    private String hotelid, personname, city, district, streets, namehotel;
    private String ratehotel;
    private int approved;
    private double discount;
    private double price;

    public HotelDTO() {
    }

    public HotelDTO(String hotelid, String city, String district, String streets, String namehotel, String ratehotel, double discount, double price) {
        this.hotelid = hotelid;
        this.city = city;
        this.district = district;
        this.streets = streets;
        this.namehotel = namehotel;
        this.ratehotel = ratehotel;
        this.discount = discount;
        this.price = price;
    }

    public HotelDTO(String hotelid, String personname, String city, String district, String streets, String namehotel, String ratehotel, int approved) {
        this.hotelid = hotelid;
        this.personname = personname;
        this.city = city;
        this.district = district;
        this.streets = streets;
        this.namehotel = namehotel;
        this.ratehotel = ratehotel;
        this.approved = approved;
        this.discount = 0;
        this.price = 0;
    }
    
    
    
    public HotelDTO(String hotelid, String personname, String city, String district, String streets, String namehotel, String ratehotel, double discount, double price,int approved) {
        this.hotelid = hotelid;
        this.personname = personname;
        this.city = city;
        this.district = district;
        this.streets = streets;
        this.namehotel = namehotel;
        this.ratehotel = ratehotel;
        this.approved = approved;
        this.discount = discount;
        this.price = price;
    }

    public String getHotelid() {
        return hotelid;
    }

    public void setHotelid(String hotelid) {
        this.hotelid = hotelid;
    }

    public String getPersonname() {
        return personname;
    }

    public void setPersonname(String personname) {
        this.personname = personname;
    }

    public String getCity() {
        return city;
    }

    public void setCity(String city) {
        this.city = city;
    }

    public String getDistrict() {
        return district;
    }

    public void setDistrict(String district) {
        this.district = district;
    }

    public String getStreets() {
        return streets;
    }

    public void setStreets(String streets) {
        this.streets = streets;
    }

    public String getNamehotel() {
        return namehotel;
    }

    public void setNamehotel(String namehotel) {
        this.namehotel = namehotel;
    }

    public String getRatehotel() {
        return ratehotel;
    }

    public void setRatehotel(String ratehotel) {
        this.ratehotel = ratehotel;
    }

    public int getApproved() {
        return approved;
    }

    public void setApproved(int approved) {
        this.approved = approved;
    }

    public double getDiscount() {
        return discount;
    }

    public void setDiscount(double discount) {
        this.discount = discount;
    }

    public double getPrice() {
        return price;
    }

    public void setPrice(double price) {
        this.price = price;
    }

    @Override
    public String toString() {
        return "HotelDTA{" + "hotelid=" + hotelid + ", personname=" + personname + ", city=" + city + ", district=" + district + ", streets=" + streets + ", namehotel=" + namehotel + ", ratehotel=" + ratehotel + ", approved=" + approved + ", discount=" + discount + ", price=" + price + '}';
    }

  
    
}
