/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package Object;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import ultilies.DBUtils;

/**
 *
 * @author Truong
 */
public class RoomImageDAO {

    public RoomImageDTO loadImageByID(String HotelID, String RoomID) {

        try {
            Connection con = DBUtils.getConnection();
            String sql = "  select HotelID,RoomID,Path from  ImageRoom where HotelID = ? and RoomID = ?  ";
            PreparedStatement stm = con.prepareStatement(sql);
            stm.setString(1, HotelID);
            stm.setString(2, RoomID);

            ResultSet rs = stm.executeQuery();
            List<String> listim = new ArrayList<>();
            while (rs.next()) {

                listim.add(rs.getString("Path"));

            }
            RoomImageDTO r = new RoomImageDTO(RoomID, HotelID, listim);
            return r;

        } catch (Exception e) {
            System.out.println("Load room img fail");
        }

        return null;
    }

    public List<RoomImageDTO> load() {
        List<RoomImageDTO> list = new ArrayList();
        try {
            Connection con = DBUtils.getConnection();
            String sql = " select imgr.* from Room r, Hotel h, ImageRoom imgr where imgr.HotelID = h.HotelID and imgr.RoomID = r.RoomID ";

            PreparedStatement stm = con.prepareStatement(sql);

            ResultSet rs = stm.executeQuery();
        

            while (rs.next()) {

                String hotelid = null;
                String roomid = null;
                List<String> image = new ArrayList();

                for (int i = 0; i <= 1; i++) {

                    hotelid = rs.getString("hotelid").trim();
                    roomid = rs.getString("RoomID");
                    image.add(rs.getString("Path"));
                 
                    if (i != 1) {
                        rs.next(); // tai sao can i != 4 thi moi rs.next vi khi = 4 nghia la chay duoc 5 lan roi nen khi rs.next no se xuong dong 6 xong len dieu kien while rs.next cai nua no se xuong dong so 7 va cai su se bi mat 1 anh 
                    }

                }

                list.add(new RoomImageDTO(roomid, hotelid, image));

            }
            return list;
        } catch (SQLException e) {
            System.out.println(e);
        }

        return list;
    }

    public List<String> getImageRoom(String hotelID, String RoomID) {
        try {
            Connection con = DBUtils.getConnection();
            String sql = " select hotelid,roomid,path from ImageRoom where HotelID = ? and RoomID = ?";
            PreparedStatement stm = con.prepareStatement(sql);

            List<String> list = new ArrayList();
            stm.setString(1, hotelID);
            stm.setString(2, RoomID);

            ResultSet rs = stm.executeQuery();

            while (rs.next()) {

                list.add(rs.getString("path"));
            }
            return list;
        } catch (Exception e) {
        }

        return null;
    }

    public void insertImg(String hotelid, String roomid, List<String> imgs) {
        String sql = "insert into ImageRoom (HotelID, RoomID, Path) values (?, ? ,?)";
        try {
            Connection conn = DBUtils.getConnection();
            PreparedStatement stm = conn.prepareStatement(sql);
            for (String img : imgs) {
                stm.setString(1, hotelid);
                stm.setString(2, roomid);
                stm.setString(3, img);
                stm.executeUpdate();
            }
            conn.close();
        } catch (Exception e) {
        }
    }

    public void updateImg(String hotelID, String roomID, List<String> imgs) {
        try {
            Connection conn = DBUtils.getConnection();
            String sql = "delete from ImageRoom where HotelID = ? and RoomID = ?";
            PreparedStatement stm1 = conn.prepareStatement(sql);
            stm1.setString(1, hotelID);
            stm1.setString(2, roomID);
            stm1.executeUpdate();

            sql = "insert into ImageRoom values (?, ?, ?)";
            PreparedStatement stm2 = conn.prepareStatement(sql);
            for (String img : imgs) {
                stm2.setString(1, hotelID);
                stm2.setString(2, roomID);
                stm2.setString(3, img);
                stm2.executeUpdate();
            }
            conn.close();
        } catch (Exception e) {
        }
    }

    public static void main(String[] args) {
        RoomImageDAO d = new RoomImageDAO();
        System.out.println(d.load());
    }
}
