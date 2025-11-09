/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package Object;

import static com.sun.corba.se.impl.util.Utility.printStackTrace;
import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;
import ultilies.DBUtils;

/**
 *
 * @author Lenovo
 */
public class BookingDAO {

    public int NumberOfBooking() {

        try {
            Connection con = DBUtils.getConnection();
            String sql = "select count(*)'NumberOfBooking' from Booking  ";

            PreparedStatement stm = con.prepareStatement(sql);

            ResultSet rs = stm.executeQuery();
            if (rs.next()) {
                return rs.getInt("NumberOfBooking");
            }

        } catch (Exception e) {
        }
        return 0;
    }

    public long NumberOfBookingPrice() {

        try {
            Connection con = DBUtils.getConnection();
            String sql = "select sum(DATEDIFF(DAY, b.DepatureDate,b.ArriveDate )*(Price-((r.Discount/100)*Price)))'TotalPriceBooking'from Booking b , Room r where b.HotelID = r.HotelID and r.RoomID = b.RoomID ";

            PreparedStatement stm = con.prepareStatement(sql);

            ResultSet rs = stm.executeQuery();
            if (rs.next()) {
                return rs.getLong("TotalPriceBooking");
            }

        } catch (Exception e) {
        }
        return 0;
    }

    public void Booking(BookingDTO b) {
        try {
            Connection con = DBUtils.getConnection();
            String sql = "insert Booking (HotelID,RoomID,PersonID,NumberChild,NumberAdult,DepatureDate,ArriveDate,TimeBooking,Status)\n"
                    + "values (?,?,?,?,?,?,?,?,?) ";
            LocalDate l = LocalDate.now();
            String time = String.valueOf(l.getYear()) + "-" + String.valueOf(l.getMonthValue()) + "-" + String.valueOf(l.getDayOfMonth());
            System.out.println(time);
            PreparedStatement stm = con.prepareStatement(sql);
            stm.setString(1, b.getHotelid());
            stm.setString(2, b.getRoomid());
            stm.setString(3, b.getPerosnid());
            stm.setInt(4, b.getNumberofchild());
            stm.setInt(5, b.getNumberofadult());
            stm.setDate(6, b.getDepaturedate());
            stm.setDate(7, b.getArrivedate());
            stm.setDate(8, Date.valueOf(time));
            stm.setString(9, "pending");
            stm.executeQuery();

        } catch (SQLException e) {
            System.out.println(e);
        }

    }

    public boolean CheckDateBooking(BookingDTO b) {

        try {
            Connection con = DBUtils.getConnection();
            String sql = "select *from Booking r where (? >=r.DepatureDate and r.DepatureDate >=? )\n"
                    + "or ( r.ArriveDate <= ? and r.ArriveDate >=? ) \n"
                    + "or (r.ArriveDate >= ? and r.DepatureDate <= ?) or r.ArriveDate >= ? and r.DepatureDate <= ?\n"
                    + "and r.HotelID = ? and r.RoomID = ?";
            PreparedStatement stm = con.prepareStatement(sql);
            stm.setDate(1, b.getDepaturedate());
            stm.setDate(2, b.getArrivedate());
            stm.setDate(3, b.getArrivedate());
            stm.setDate(4, b.getDepaturedate());
            stm.setDate(5, b.getDepaturedate());
             stm.setDate(6, b.getDepaturedate());
            stm.setDate(7, b.getArrivedate());
             stm.setDate(8, b.getArrivedate());
            stm.setString(9, b.getHotelid());
            stm.setString(10, b.getRoomid());
            ResultSet rs = stm.executeQuery();
            System.out.println("dfgsd");
            if (rs.next()) {
                return false;
            }

        } catch (Exception e) {
        }
        return true;
    }

    //=======================================================================================================================================================
    public int countAcceptBooking(String ownerID, Date fromDate, Date toDate) {
        int count = 0;
        String sql = "select count(b.PersonID) countAcceptBooking from Hotel h, Booking b where b.HotelID = h.HotelID and h.PersonID = ? and Status = 'Confirmed' AND TimeBooking BETWEEN ? AND ?";
        try {
            Connection con = DBUtils.getConnection();
            PreparedStatement stm = con.prepareStatement(sql);
            stm.setString(1, ownerID);
            stm.setDate(2, fromDate);
            stm.setDate(3, toDate);

            ResultSet rs = stm.executeQuery();
            if (rs.next()) {
                count = rs.getInt("countAcceptBooking");
            }
            con.close();
        } catch (SQLException e) {
            printStackTrace();
        }
        return count;
    }

    public int countCancelledBooking(String ownerID, Date fromDate, Date toDate) {
        int count = 0;
        String sql = "select count(b.PersonID) countCancelledBooking from Hotel h, Booking b where b.HotelID = h.HotelID and h.PersonID = ? and Status = 'Cancelled' AND TimeBooking BETWEEN ? AND ?";
        try {
            Connection con = DBUtils.getConnection();
            PreparedStatement stm = con.prepareStatement(sql);
            stm.setString(1, ownerID);
            stm.setDate(2, fromDate);
            stm.setDate(3, toDate);

            ResultSet rs = stm.executeQuery();
            if (rs.next()) {
                count = rs.getInt("countCancelledBooking");
            }
            con.close();
        } catch (SQLException e) {
            printStackTrace();
        }
        return count;
    }

    public int getTotalRevenueByDate(String personID, Date fromDate, Date toDate) {
        int TotalRevenue = 0;
        String sql = "SELECT SUM(r.Price) AS TotalRevenue\n"
                + "FROM Booking b\n"
                + "JOIN Room r ON b.HotelID = r.HotelID AND b.RoomID = r.RoomID\n"
                + "JOIN Hotel h ON b.HotelID = h.HotelID\n"
                + "WHERE h.PersonID = ?\n"
                + "  AND b.TimeBooking >= ?\n"
                + "  AND b.TimeBooking <= ?\n"
                + "  AND b.Status = 'Confirmed'";

        try {
            Connection con = DBUtils.getConnection();
            PreparedStatement stm = con.prepareStatement(sql);
            stm.setString(1, personID);
            stm.setDate(2, fromDate);
            stm.setDate(3, toDate);

            ResultSet rs = stm.executeQuery();

            if (rs.next()) {
                TotalRevenue = rs.getInt("TotalRevenue");
            }
            con.close();
        } catch (SQLException e) {
            printStackTrace();
        }

        return TotalRevenue;
    }

    public List<BookingDTO> loadAllBookingByHotelForReport(String hotelid) {
        List<BookingDTO> list = new ArrayList<>();
        try {
            Connection con = DBUtils.getConnection();
            String sql = "select b.*, p.Name from Booking b, Person p where b.PersonID = p.PersonID and HotelID = ?";
            PreparedStatement stm = con.prepareStatement(sql);
            stm.setString(1, hotelid);
            ResultSet rs = stm.executeQuery();
            if (rs != null) {
                while (rs.next()) {
                    String roomid = rs.getString("RoomID").trim();
                    String personname = rs.getString("Name").trim();
                    int numberchild = rs.getInt("NumberChild");
                    int numberadult = rs.getInt("NumberAdult");
                    Date depaturedate = rs.getDate("DepatureDate");
                    Date arrivedate = rs.getDate("ArriveDate");
                    Date timebooking = rs.getDate("TimeBooking");
                    String status = rs.getString("Status");
                    BookingDTO booking = new BookingDTO(hotelid, roomid, roomid, status, depaturedate, arrivedate, timebooking, personname, numberchild, numberadult);

                    list.add(booking);
                }

            }
            con.close();

        } catch (Exception e) {
        }

        return list;
    }

    public List<BookingDTO> loadAllBookingByHotel(String hotelid) {
        List<BookingDTO> list = new ArrayList<>();
        try {
            Connection con = DBUtils.getConnection();
            String sql = "select b.*, p.Name from Booking b, Person p where b.PersonID = p.PersonID and Status = 'Pending' and HotelID = ?";
            PreparedStatement stm = con.prepareStatement(sql);
            stm.setString(1, hotelid);
            ResultSet rs = stm.executeQuery();
            if (rs != null) {
                while (rs.next()) {
                    String roomid = rs.getString("RoomID").trim();
                    String personname = rs.getString("Name").trim();
                    int numberchild = rs.getInt("NumberChild");
                    int numberadult = rs.getInt("NumberAdult");
                    Date depaturedate = rs.getDate("DepatureDate");
                    Date arrivedate = rs.getDate("ArriveDate");
                    Date timebooking = rs.getDate("TimeBooking");
                    String status = rs.getString("Status");
                    BookingDTO booking = new BookingDTO(hotelid, roomid, roomid, status, depaturedate, arrivedate, timebooking, personname, numberchild, numberadult);

                    list.add(booking);
                }

            }
            con.close();

        } catch (Exception e) {
        }

        return list;
    }

    public void accept(String hotelid, String roomid) {
        String sql = "update Booking set Status = 'Confirmed' where HotelID = ? and RoomID = ?";
        try {
            Connection con = DBUtils.getConnection();
            PreparedStatement stm = con.prepareStatement(sql);
            stm.setString(1, hotelid);
            stm.setString(2, roomid);

            stm.executeQuery();

            con.close();
        } catch (Exception e) {
        }

    }

    public void reject(String hotelid, String roomid) {
        String sql = "update Booking set Status = 'Cancelled' where HotelID = ? and RoomID = ?";
        try {
            Connection con = DBUtils.getConnection();
            PreparedStatement stm = con.prepareStatement(sql);
            stm.setString(1, hotelid);
            stm.setString(2, roomid);

            stm.executeQuery();

            con.close();
        } catch (Exception e) {
        }
    }

    public List<BookingDTO> getAllBookingByUser(String personID) {
        List<BookingDTO> list = new ArrayList<BookingDTO>();
        try {
            Connection con = DBUtils.getConnection();
            String sql = "select * from Booking where PersonID = ? or PersonID = ?";
            PreparedStatement stm = con.prepareStatement(sql);
            stm.setString(1, personID);
            stm.setString(2, personID + "/DATHO");
            ResultSet rs = stm.executeQuery();
            if (rs != null) {
                while (rs.next()) {
                    String hotelID = rs.getString("HotelID").trim();
                    String roomid = rs.getString("RoomID").trim();
                    int numberchild = rs.getInt("NumberChild");
                    int numberadult = rs.getInt("NumberAdult");
                    Date depaturedate = rs.getDate("DepatureDate");
                    Date arrivedate = rs.getDate("ArriveDate");
                    Date timebooking = rs.getDate("TimeBooking");
                    String status = rs.getString("Status");

                    System.out.println(status + "/" + timebooking);
                    BookingDTO booking = new BookingDTO(hotelID, roomid, personID, status, depaturedate, arrivedate, timebooking, personID, numberchild, numberadult);

                    list.add(booking);
                }

            }
            con.close();
        } catch (Exception e) {
        }

        return list;
    }

    public static void main(String[] args) {

        PersonDAO  dd = new PersonDAO();
        dd.RegisterPerson(new PersonDTO("aaa", null, null, "302489324", "H12"));
//                
        BookingDAO d = new BookingDAO();
        BookingDTO b = new BookingDTO();
        b.setHotelid("H1");
        b.setRoomid("R1");
        b.setPerosnid("aaa");
        b.setNumberofchild(2);
        b.setNumberofadult(3);
        b.setDepaturedate(Date.valueOf("2025-03-28"));
        b.setArrivedate(Date.valueOf("2025-03-29"));

    
        System.out.println( d.CheckDateBooking(b));
        System.out.println(d.getAllBookingByUser("vankhanh"));
//        

    }
}
