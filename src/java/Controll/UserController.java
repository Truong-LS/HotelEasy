package Controll;

/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
import Object.BookingDAO;
import Object.BookingDTO;
import Object.FavoriteDAO;
import Object.FeatureHotelDAO;
import Object.FeatureHotelDAO2;
import Object.FeatureHotelDTO;
import Object.FeatureHotelDTO2;
import Object.FeatureRoomDAO;
import Object.FeatureRoomDAO2;
import Object.FeatureRoomDTO;
import Object.FeatureRoomDTO2;
import Object.HotelDAO;
import Object.HotelDTO;
import Object.HotelImageDAO;
import Object.HotelImageDTA;
import Object.PersonDAO;
import Object.PersonDTO;
import Object.RoomDAO;
import Object.RoomDTO;
import Object.RoomImageDAO;
import Object.RoomImageDTO;
import Object.commentDAO;
import Object.commentDTO;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Date;
import java.util.AbstractList;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 *
 * @author Truong
 */
@WebServlet(name = "UserController", urlPatterns = {"/UserController"})
public class UserController extends HttpServlet {

    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html; charset=UTF-8");
        response.setCharacterEncoding("UTF-8");
        String url = "login.jsp";
        HttpSession session = request.getSession(false);
        String action = request.getParameter("action");
        PersonDAO personDAO = new PersonDAO();
        PersonDTO person = (PersonDTO) session.getAttribute("usersession");
        if (action == null || action.isEmpty()) {
            String nump = request.getParameter("index");

            if (nump == null) {
                nump = "1";
            }
            int index = Integer.parseInt(nump);
            System.out.println("" + index);

            HotelDAO h = new HotelDAO();
            List<HotelDTO> list = h.getHotelDiscount(index);
            HotelImageDAO img = new HotelImageDAO();
            List<HotelImageDTA> b = new ArrayList<HotelImageDTA>();
             
            
            for (HotelDTO hotel : list) {
                b.add(  new HotelImageDTA(hotel.getHotelid(), img.getImgByHotelID(hotel.getHotelid())));
            }
            HotelDAO dao = new HotelDAO();
            int count = dao.getCountHotel() / 10;
            if (count != 0) {
                count++;
            }
            System.out.println(count);
            System.out.println(list.size());
            request.setAttribute("numberp", count);
            System.out.println(b);
            request.setAttribute("Img", b);
            request.setAttribute("List", list);

            url = "MainPage_1.jsp";

        } else if (action.equals("search")) {

            HotelDAO h = new HotelDAO();
            String location = request.getParameter("location");
            String DepatureDay = request.getParameter("DepatureDay");
            String Arriveddate = request.getParameter("Arriveddate");
            String numberofperson = request.getParameter("numberofperson");
            String sortCol = request.getParameter("sortCol");
            String[] listlocation = request.getParameterValues("listlocation");
            String star[] = request.getParameterValues("star");
            String feature[] = request.getParameterValues("feature");
            request.setAttribute("location", location);
            request.setAttribute("numberofperson", numberofperson);
            request.setAttribute("arrivedate", Arriveddate);
            request.setAttribute("depaturedate", DepatureDay);
            request.setAttribute("feature", feature);
            request.setAttribute("star", star);
            request.setAttribute("listlocation", listlocation);

            if (listlocation != null) {
                System.out.println(listlocation);
                for (String string : listlocation) {
                    System.out.println(string);
                }
            }
            //    System.out.println(location+"/"+DepatureDay+"/"+Arriveddate+"/"+numberofperson+"/"+sortCol+"/"+listlocation+"/"+star+"/"+feature);
            try {
                Integer.parseInt(numberofperson);
            } catch (Exception e) {
                numberofperson = null;
            }
//            if (action == null || action.isEmpty()) {
//                List<HotelDTO> list = h.getHotelBySearch(location, numberofperson, sortCol);
//                request.setAttribute("List", list);
//                request.getRequestDispatcher("Search.jsp").forward(request, response);
//            } else {

            List<HotelDTO> list = h.searachAll(location, sortCol, DepatureDay, Arriveddate, numberofperson, listlocation, star, feature);
               HotelImageDAO img = new HotelImageDAO();
            List<HotelImageDTA> b = new ArrayList<HotelImageDTA>();
             
            
            for (HotelDTO hotel : list) {
                b.add(  new HotelImageDTA(hotel.getHotelid(), img.getImgByHotelID(hotel.getHotelid())));
            }
            request.setAttribute("List", list);
            request.setAttribute("Img", b);
            
            request.getRequestDispatcher("Search.jsp").forward(request, response);

        } else if (action.equals("history")) {
            BookingDAO dao = new BookingDAO();
            List<BookingDTO> listBooking = dao.getAllBookingByUser(person.getPersonid());///////yaiudjs--------------------------------------------------------
            HotelDAO hotelDAO = new HotelDAO();
            List<HotelDTO> listHotel = hotelDAO.load();
            RoomDAO roomDAO = new RoomDAO();
            List<RoomDTO> listRoom = roomDAO.load();
            request.setAttribute("listHotel", listHotel);
            request.setAttribute("listRoom", listRoom);
            request.setAttribute("listBooking", listBooking);

            for (BookingDTO bookingDTO : listBooking) {
                System.out.println(bookingDTO.toString());
            }
            url = "UserBookingHistory.jsp";
        } else if (action.equals("book")) {
            String roomid = request.getParameter("roomid");
            String hotelid = request.getParameter("hotelid");
            String type = request.getParameter("type");
            request.setAttribute("type", type);
            RoomDAO r = new RoomDAO();

            HotelDAO hd = new HotelDAO();
            RoomDTO room = r.getRoomByID(roomid, hotelid);
            request.setAttribute("room", room);
            request.setAttribute("hotel", hd.getHotelByID(hotelid));
            url = "Booking.jsp";

        } else if (action.equals("booking")) {
            session = request.getSession(false);
//            PersonDTO pe = (PersonDTO) session.getAttribute("usersession");
//            String personid = pe.getPersonid();
            HotelDAO hd = new HotelDAO();
            String personid = person.getPersonid();////kfuhhiljalka--------------------------------
            String roomid = request.getParameter("roomid");
            String hotelid = request.getParameter("hotelid");
            RoomDAO r = new RoomDAO();//(action.equals("book")
            String name = request.getParameter("name");
            String phone = request.getParameter("phone");
            String type = request.getParameter("type");
            if (name != null && phone != null) {

                if (name.isEmpty() || phone.isEmpty()) {
                    request.setAttribute("loi", "Phone and Name not Empty");
                    RoomDTO room = r.getRoomByID(roomid, hotelid);
                    request.setAttribute("room", room);
                    request.setAttribute("hotel", hd.getHotelByID(hotelid));
                    url = "Booking.jsp";

                } else {

                    personid += "/" + "DATHO";
                    PersonDTO p = new PersonDTO();
                    p.setPersonid(personid);
                    p.setName(name);
                    p.setPhone(phone);
                    p.setRoleName("R2");
                    PersonDAO d = new PersonDAO();
                    d.RegisterPersonDatHO(p);
                }
            }

            String DepatureDay = request.getParameter("DepatureDay");
            String Arriveddate = request.getParameter("Arriveddate");
            String numberofchildren = request.getParameter("numberofchildren");
            String numberofadult = request.getParameter("numberofadult");
            BookingDAO bd = new BookingDAO();

            BookingDTO b = new BookingDTO();
            b.setHotelid(hotelid);
            b.setRoomid(roomid);
            b.setPerosnid(personid);

            b.setNumberofchild(Integer.parseInt(numberofchildren));

            b.setNumberofadult(Integer.parseInt(numberofadult));
            request.setAttribute("phone", phone);
            request.setAttribute("name", name);

            if (Arriveddate.isEmpty() || DepatureDay.isEmpty()) {
                request.setAttribute("mess", "Date not Empty");
                RoomDTO room = r.getRoomByID(roomid, hotelid);
                request.setAttribute("room", room);

                request.setAttribute("hotel", hd.getHotelByID(hotelid));
                url = "Booking.jsp";
            } else {
                b.setDepaturedate(Date.valueOf(DepatureDay));
                b.setArrivedate(Date.valueOf(Arriveddate));
            }

            if (!bd.CheckDateBooking(b)) {
                request.setAttribute("mess", "This date is booked");
                RoomDTO room = r.getRoomByID(roomid, hotelid);
                request.setAttribute("room", room);
                request.setAttribute("hotel", hd.getHotelByID(hotelid));
                url = "Booking.jsp";
            } else if (b.getDepaturedate() != null && b.getArrivedate() != null) {
                bd.Booking(b);
                request.setAttribute("personid", personid);
                url = "UserController?action=pay";

            }

        } else if (action.equals("pay")) {

            PersonDAO d = new PersonDAO();
            String hotelidd = request.getParameter("hotelid");
            String roomidd = request.getParameter("roomid");
            String price = request.getParameter("price");
            String personidd = (String) request.getAttribute("personid");
            request.setAttribute("person", d.getAllPersonByID(personidd));
            request.setAttribute("hotelid", hotelidd);
            request.setAttribute("roomid", roomidd);
            request.setAttribute("price", price);
            // out.print(hotelidd+"/"+roomidd+"/");
            url = "Pay.jsp";
        } else if (action.equals("favorite")) {
            String hotelIdStr = request.getParameter("hotelid");
            FavoriteDAO daofa = new FavoriteDAO();
            String userID = person.getPersonid();

            String nextaction = request.getParameter("nextaction");
            if (daofa.isFavorite(userID, hotelIdStr)) {
                daofa.removeFavorite(userID, hotelIdStr);
                url = "UserController?action=LoadFavorite";
            } else {
                daofa.addFavorite(userID, hotelIdStr);
                if (nextaction == null) {
                    url = "UserController?action=";
                } else {
                    url = nextaction;
                }

            }

        } else if (action.equals("LoadFavorite")) {
            String userID = person.getPersonid();
            HotelDAO hotelDAO = new HotelDAO();
            List<HotelDTO> favoriteHotels = hotelDAO.getAllHotelFA(userID);

            // Lấy danh sách ảnh khách sạn
            HotelImageDAO imageDAO = new HotelImageDAO();
              HotelImageDAO img = new HotelImageDAO();
            List<HotelImageDTA> b = new ArrayList<HotelImageDTA>();
             
            
            for (HotelDTO hotel : favoriteHotels) {
                b.add(  new HotelImageDTA(hotel.getHotelid(), img.getImgByHotelID(hotel.getHotelid())));
            }

            // Gán dữ liệu cho request
            request.setAttribute("Listfa", favoriteHotels);
            request.setAttribute("Img", b);

            // In ra console để kiểm tra
            System.out.println("Số lượng khách sạn yêu thích: " + favoriteHotels.size());
            System.out.println("số lượng ảnh" + b.size());

            // Chuyển tiếp đến trang favorite.jsp
            url = "MainPage_4.jsp";

        } else if (action.equals("sosao")) {
            String nump = request.getParameter("index");

            if (nump == null) {
                nump = "1";
            }
            int index = Integer.parseInt(nump);
            System.out.println("" + index);

            HotelDAO h = new HotelDAO();
            List<HotelDTO> list = h.getHotelSoSAO(index);
             HotelImageDAO img = new HotelImageDAO();
            List<HotelImageDTA> b = new ArrayList<HotelImageDTA>();
             
            
            for (HotelDTO hotel : list) {
                b.add(  new HotelImageDTA(hotel.getHotelid(), img.getImgByHotelID(hotel.getHotelid())));
            }
            HotelDAO dao = new HotelDAO();
            int count = dao.getCountHotel() / 10;
            if (count != 0) {
                count++;
            }
            System.out.println(count);
            System.out.println(list.size());
            request.setAttribute("numberp", count);

            request.setAttribute("Img", b);
            request.setAttribute("List", list);

            url = "MainPage_2.jsp";

        } else if (action.equals("room")) {
            HotelImageDAO dao = new HotelImageDAO();
            FeatureHotelDAO2 htdao = new FeatureHotelDAO2();
            FeatureRoomDAO2 rdao = new FeatureRoomDAO2();
            commentDAO cdao = new commentDAO();

            String id = request.getParameter("hotelid");
            System.out.println("" + id);
            session = request.getSession();

            if (id == null || id.isEmpty()) {
                id = (String) session.getAttribute("hotelid");
            } else {
                session.setAttribute("hotelid", id);
            }

            System.out.println("HotelID" + id);
            int price = 0;
            int numberbed = 0;
            int numberAdult = 0;
            int numberChild = 0;
            String hotelid = id;
            List<String> list = dao.getImgByHotelID(id);
            List<FeatureHotelDTO2> featurehotel = htdao.getInfHotel(id);
            List<FeatureRoomDTO2> featureroom = rdao.getInfAllRoom(hotelid, price, numberbed, numberAdult, numberChild);
            List<commentDTO> cmtroom = cdao.getcomment(id);
            RoomImageDAO daoRoom = new RoomImageDAO();
            List<RoomImageDTO> listImgRoom = daoRoom.load();
            try {

                String actionroom = request.getParameter("actionroom");
                if (actionroom != null) {

                    String strPrice = request.getParameter("price");

                    request.setAttribute("price", strPrice);
                    String strBedCount = request.getParameter("bedCount");
                    request.setAttribute("bed", strBedCount);
                    String strGuestAdult = request.getParameter("guestCountAdult");
                    request.setAttribute("adult", strGuestAdult);
                    String strGuestChild = request.getParameter("guestCountChild");
                    request.setAttribute("child", strGuestChild);

// Gán giá trị mặc định nếu chuỗi null hoặc rỗng
                    int price1 = (strPrice == null || strPrice.trim().isEmpty()) ? 0 : Integer.parseInt(strPrice);
                    int numberbed1 = (strBedCount == null || strBedCount.trim().isEmpty()) ? 0 : Integer.parseInt(strBedCount);
                    int numberpeople = (strGuestAdult == null || strGuestAdult.trim().isEmpty()) ? 0 : Integer.parseInt(strGuestAdult);
                    int numberChild1 = (strGuestChild == null || strGuestChild.trim().isEmpty()) ? 0 : Integer.parseInt(strGuestChild);

                    List<FeatureRoomDTO2> search = rdao.getInfAllRoom(id, price1, numberbed1, numberpeople, numberChild1);
                    System.out.println("=== Đã vào block search ===");
                    System.out.println("price: " + price1);
                    System.out.println("bedCount: " + numberbed1);
                    System.out.println("guestCountAdult: " + numberpeople);
                    System.out.println("guestCountChild: " + numberChild1);
                    System.out.println("Search Result Size: " + search.size());
                    request.setAttribute("cmt", cmtroom);
                    request.setAttribute("fthotel", featurehotel);
                    request.setAttribute("HotelImg", list);
                    request.setAttribute("ftroom", search);
                    if (search.isEmpty()) {
                        request.setAttribute("noroom", "Không có phòng như bạn tìm kiếm.");
                    }
                    request.getRequestDispatcher("Room.jsp").forward(request, response);
                    return; // ← Important to prevent double forwarding
                }

            } catch (NumberFormatException e) {
                System.out.println("Lỗi định dạng số: " + e.getMessage());
            } catch (IOException | ServletException e) {
                System.out.println("e" + e.getMessage());
            }
            BookingDAO bookingDAO = new BookingDAO();
            List<BookingDTO> listBookingByHotel = bookingDAO.loadAllBookingByHotel(hotelid); // thay hotel id
            List<BookingDTO> listBookingByUser = bookingDAO.getAllBookingByUser(person.getPersonid()); // thay user id
            request.setAttribute("listBookingByHotel", listBookingByHotel);
            request.setAttribute("listBookingByUser", listBookingByUser);

            url = "testcomment.jsp";
            request.setAttribute("cmt", cmtroom);
            request.setAttribute("ftroom", featureroom);
            request.setAttribute("fthotel", featurehotel);
            request.setAttribute("RoomImg", listImgRoom); // danh sách ảnh của room
            request.setAttribute("HotelImg", dao.getImgByHotelID(id)); // danh sách ảnh của Hotel
            System.out.println("hotel ID: " + id);
            System.out.println("Comment room:" + cmtroom.size() + cmtroom);
            System.out.println("Room feature" + featureroom.size());
            System.out.println("Hotel images: " + list.size());
            System.out.println("Hotel features: " + featurehotel.size() + featurehotel);
            System.out.println("Room images: " + listImgRoom.size());
            System.out.println("////////");
            request.getRequestDispatcher("Room.jsp").forward(request, response);

        } else if (action.equals("manageraccoount")) {
            PersonDAO d = new PersonDAO();
            PersonDTO personn = d.getPersonByID(person.getPersonid());//sua person theo sessi0n
            request.setAttribute("person", personn);
            url = "PersonDetail.jsp";
        } else if (action.equals("edit")) {
            PersonDAO d = new PersonDAO();
            PersonDTO personn = d.getPersonByID(person.getPersonid());//sua person theo sessi0n
            request.setAttribute("person", personn);
            url = "PersonChangeInfo.jsp";
        } else if (action.equals("update")) {
            PersonDAO d = new PersonDAO();
            String personid = request.getParameter("personid");
            String password = request.getParameter("password");
            String name = request.getParameter("name");
            String gender = request.getParameter("gender");
            String phone = request.getParameter("phone");
            String roleid = request.getParameter("roleid");
            PersonDTO personn = new PersonDTO(personid, password, name, gender, phone, roleid);
            d.updatePerson(personn);
            PersonDTO personAfterUpdate = d.getPersonByID(person.getPersonid());//sua person theo sessi0n
            request.setAttribute("person", personAfterUpdate);
            url = "PersonDetail.jsp";
        }
        if (action.equals("insertComment")) {
            String starStr = request.getParameter("star");
            int star = Integer.parseInt(starStr);
            String comment = request.getParameter("commentText");
            String userId = request.getParameter("userId");
            String hotelId = request.getParameter("hotelId");
            System.out.println(hotelId);
            commentDAO commentDAO = new commentDAO();
            commentDAO.insert(hotelId, userId, star, comment);

            url = "UserController?action=room";
        }

        request.getRequestDispatcher(url).forward(request, response);
    }

// <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
