/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package Object;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import ultilies.DBUtils;

/**
 *
 * @author Lenovo
 */
public class FeatureRoomDAO {

    public void insertandUpdate(String hotelid, String roomid, String feature[]) {
        try {
            Connection con = DBUtils.getConnection();

            String sql = "delete from FeatureRoom where HotelID = ? and RoomID = ? \n";
            PreparedStatement stm = con.prepareStatement(sql);
            stm.setString(1, hotelid);
            stm.setString(2, roomid);
            stm.executeUpdate();

            for (String string : feature) {
                sql = " insert FeatureRoom (HotelID,RoomID,Gift) values (?,?,?)";
                PreparedStatement stm2 = con.prepareStatement(sql);
                stm2.setString(1, hotelid);
                stm2.setString(2, roomid);
                stm2.setString(3, string);
                stm2.executeUpdate();
            }

        } catch (Exception e) {
        }
    }

    public List<FeatureRoomDTO> getFeatureByID(String hotelid, String roomid) {
        try {
            Connection con = DBUtils.getConnection();

            String sql = "Select HotelID,RoomID,Gift from FeatureRoom where HotelID = ? and  RoomID = ? \n";
            PreparedStatement stm = con.prepareStatement(sql);
            stm.setString(1, hotelid);
            stm.setString(2, roomid);
            List<FeatureRoomDTO> list = new ArrayList<FeatureRoomDTO>();
            ResultSet rs = stm.executeQuery();
            while (rs.next()) {
                list.add(new FeatureRoomDTO(hotelid, roomid, rs.getString("Gift")));
            }
            return list;
        } catch (Exception e) {
        }
        return null;
    }

    public static void main(String[] args) {
        FeatureRoomDAO d = new FeatureRoomDAO();
//        String a[] = {"an1", "an2", "an3"};
//
//        d.insertandUpdate("H16", "R2", a);
        System.out.println( d.getFeatureByID("H16", "R2"));
    }
}
