<%-- 
    Document   : UserBookingHistory
    Created on : Mar 22, 2025, 3:07:25 PM
    Author     : Truong
--%>

<%@page import="java.time.temporal.ChronoUnit"%>
<%@page import="Object.RoomDTO"%>
<%@page import="Object.BookingDTO"%>
<%@page import="Object.HotelDTO"%>
<%@page import="Object.HotelDTO"%>
<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8" />
        <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
        <title>Lịch sử đặt chỗ</title>
        <style>
            html, body {
                height: 100%;
                display: flex;
                flex-direction: column;
            }

            .container {
                flex: 1;
            }
            .container {
                max-width: 1200px; /* Increased max-width for a wider table */
                margin: 40px auto;
                background-color: white;
                padding: 30px;
                border-radius: 12px; /* Updated border radius */
                box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1); /* Updated shadow */
            }
            h1 {
                text-align: center;
                color: #333;
            }
            table {
                width: 100%; /* Ensure the table takes up the full width of the container */
                border-collapse: collapse;
                margin-top: 30px;
            }
            th, td {
                padding: 12px 16px;
                border: 1px solid #ccc; /* Updated border style */
                text-align: center;
            }
            th {
                background-color: #f9f9f9; /* Updated header background color */
                color: #333; /* Updated header text color */
            }
            tr:hover {
                background-color: #f1f1f1;
            }
            .status-success {
                color: #2b7a78; /* Updated success color */
                font-weight: bold;
            }
            .status-cancelled {
                color: #d9534f; /* Updated cancelled color */
                font-weight: bold;
            }
        </style>
    </head>
    <body>
        <%@include file="Header_Mainpage.jsp"%>
        <%
            List<RoomDTO> listRoom = (List<RoomDTO>) request.getAttribute("listRoom");
            List<HotelDTO> listHotel = (List<HotelDTO>) request.getAttribute("listHotel");
            List<BookingDTO> listBooking = (List<BookingDTO>) request.getAttribute("listBooking");
            if (listRoom != null && listHotel != null && listBooking != null) {

        %>
        <div class="container">   
            <h1>Lịch sử đặt chỗ của bạn</h1>
            <table>
                <thead>
                    <tr>
                        <th>Số thứ tự</th>
                        <th>Tên khách sạn</th>
                        <th>Tên phòng</th>
                        <th>Địa điểm</th>
                        <th>Thời gian đặt phòng</th>
                        <th>Ngày đến</th>
                        <th>Ngày đi</th> 
                        <th>Tổng tiền</th>
                        <th>Trạng thái</th>
                    </tr>
                </thead>
                <tbody>
                    <%                        int i = 0;
                        for (BookingDTO booking : listBooking) {
                            RoomDTO matchedRoom = new RoomDTO();
                            HotelDTO matchedHotel = new HotelDTO();

                            for (RoomDTO room : listRoom) {
                                if (room.getRoomid().trim().equals(booking.getRoomid().trim()) && room.getHotelid().trim().equals(booking.getHotelid().trim())) {
                                    matchedRoom = room;
                                    break;
                                }
                            }

                            for (HotelDTO hotel : listHotel) {
                                if (hotel.getHotelid().trim().equals(booking.getHotelid().trim())) {
                                    matchedHotel = hotel;
                                    break;
                                }
                            }
                    %>

                    <tr>
                        <td><%= ++i%></td>
                        <td><%= matchedHotel.getNamehotel()%></td>
                        <td><%= matchedRoom.getTyperoom()%></td>
                        <td><%= matchedHotel.getStreets()%>, <%= matchedHotel.getDistrict()%>, <%= matchedHotel.getCity()%></td>
                        <td><%= booking.getTimeBooking()%></td>
                        <td><%= booking.getDepaturedate()%></td>
                        <td><%= booking.getArrivedate()%></td>
                        <td><%= ChronoUnit.DAYS.between(booking.getDepaturedate().toLocalDate(), booking.getArrivedate().toLocalDate()) * matchedRoom.getPrice()%></td>
                        <td class="status-success"><%= booking.getStatus()%></td>
                    </tr>
                    <%
                        }
                    %>
                </tbody>
            </table>
        </div>
        <%} else {%>
        <h1>Bạn chưa có đặt phòng nào</h1>
        <%}%>
        <jsp:include page="Footer.jsp"></jsp:include>
    </body>

</html>

