

<%@page import="Object.RoomImageDAO"%>
<%@page import="Object.HotelDTO"%>
<%@page import="java.util.LinkedList"%>
<%@page import="java.util.List"%>
<%@page import="Object.BookingDTO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Booking Management</title>
        <style>
            html, body {
                height: 100%; /* Đảm bảo trang chiếm toàn bộ chiều cao */
                display: flex;
                flex-direction: column;
                margin: 0;
            }

            .content-container {
                flex: 1; /* Đẩy footer xuống dưới */
                display: flex;
                flex-wrap: wrap;
                gap: 20px;
                justify-content: center;
            }
            a{
                text-decoration: none;
                color: orange;
                font-size: 25px;
            }


            .card {
                background: #fff;
                border-radius: 10px;
                box-shadow: 0 2px 5px rgba(0, 0, 0, 0.2);
                overflow: hidden;
                width: 400px;
                text-align: center;
                padding: 20px;
            }

            .room-info a {
                text-decoration: none;
                font-size: 25px;
                color: #333;
                display: block;
                margin-bottom: 10px;
            }

            .room-image {
                width: 100%;
                height: auto;
                border-radius: 10px;
            }

            .room-detail div {
                margin: 5px 0;
                font-size: 14px;
                color: #555;
            }

            .action {
                display: flex;
                justify-content: space-between;
                margin-top: 10px;
            }

            .action a {
                text-decoration: none;
                color: white;
                padding: 8px 12px;
                border-radius: 5px;
                font-size: 14px;
            }

            .accept {
                background: #28a745;
            }

            .reject {
                background: #dc3545;
            }
            .arrow {
                position: absolute;
                top: 50%;
                transform: translateY(-50%);
                background-color: rgba(0, 0, 0, 0.5);
                color: white;
                border: none;
                padding: 10px;
                cursor: pointer;
                border-radius: 50%;
                font-size: 20px;
                z-index: 10;
            }

            .arrow.left {
                left: 10px;
            }

            .arrow.right {
                right: 10px;
            }

            .arrow:hover {
                background-color: rgba(0, 0, 0, 0.8);
            }
            .image-container {
                position: relative;
                width: 100%;
                overflow: hidden;
            }

            .image-container img {
                width: 100%;
                height: 300px;
                transition: opacity 0.5s ease;
                display: none; /* Ẩn tất cả ảnh ban đầu */
            }

            .image-container img.active {
                display: block; /* Hiển thị ảnh đang được chọn */
            }
        </style>
    </head>

    <body>

        <%@ include file="HeaderSellerPage.jsp" %>
        <div class="content-container">
            <%
                List<BookingDTO> listBooking = (List<BookingDTO>) request.getAttribute("listBooking");
                HotelDTO hotel = (HotelDTO) request.getAttribute("hotel");
                pageContext.setAttribute("hotel", hotel);
                if (!listBooking.isEmpty() && listBooking != null) {
                    for (BookingDTO booking : listBooking) {
                        pageContext.setAttribute("booking", booking);

            %>
            <div class="card">
                <div class="room-info">
                    <a href="SellerController?action=editRoom&id=${booking.roomid}">
                        <% RoomImageDAO images = new RoomImageDAO();
                            List<String> paths = images.getImageRoom(booking.getHotelid().trim(), booking.getRoomid().trim());%>
                        <div class="image-container">
                            <%
                                for (String path : paths) {
                            %>
                            <img src="<%= path%>"
                                 alt="" class="room-image">
                            <%}%>
                            <button class="arrow left" onclick="prevImage()">&#10094;</button>
                            <button class="arrow right" onclick="nextImage()">&#10095;</button>
                        </div>
                        <h2 class="room-id">${hotel.namehotel}</h2>
                        <h3 class="room-id">${booking.roomid}</h3>
                    </a>
                </div>

                <div class="room-detail">

                    <a class="personid" href="">Person: ${booking.personname}</a>
                    <div class="numberchild">Children: ${booking.numberofchild}</div>
                    <div class="numberadult">Adults: ${booking.numberofadult}</div>
                    <div class="depaturedate">Departure: ${booking.depaturedate}</div>
                    <div class="arrivedate">Arrival: ${booking.arrivedate}</div>
                    <div class="timebooking">Booking Time: ${booking.timeBooking}</div>
                    <div class="action">
                        <a href="SellerController?action=acceptBooking&id=${booking.roomid}" class="accept">Accept</a>
                        <a href="SellerController?action=rejectBooking&id=${booking.roomid}" class="reject">Reject</a>
                    </div>
                </div>
            </div>
            <%}
            } else {%>
            <h2>No Booking Available</h2>
            <%}%>

        </div>
        <jsp:include page="Footer.jsp"></jsp:include>


        <script>
            document.addEventListener("DOMContentLoaded", function () {
                document.querySelectorAll(".card").forEach(card => {
                    let images = card.querySelectorAll(".room-image");
                    let index = 0;

                    if (images.length > 0) {
                        images[0].style.display = "block"; // Hiển thị ảnh đầu tiên
                    }

                    let prevButton = card.querySelector(".arrow.left");
                    let nextButton = card.querySelector(".arrow.right");

                    function updateImageDisplay() {
                        if (images.length === 0)
                            return; // Kiểm tra nếu không có ảnh
                        images.forEach(img => img.style.display = "none"); // Ẩn tất cả ảnh
                        images[index].style.display = "block"; // Hiển thị ảnh theo index
                    }

                    if (prevButton) {
                        prevButton.addEventListener("click", function (event) {
                            event.preventDefault(); // Ngăn trang bị load lại
                            index = (index - 1 + images.length) % images.length;
                            updateImageDisplay();
                        });
                    }

                    if (nextButton) {
                        nextButton.addEventListener("click", function (event) {
                            event.preventDefault(); // Ngăn trang bị load lại
                            index = (index + 1) % images.length;
                            updateImageDisplay();
                        });
                    }
                });
            });

        </script>
    </body>


</html>