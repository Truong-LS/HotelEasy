<%@page import="Object.FeatureRoomDTO"%>
<%@page import="Object.FeatureHotelDTO"%>
<%@page import="java.util.Map"%>
<%@page import="Object.RoomDAO"%>
<%@page import="Object.HotelDTO"%>
<%@page import="Object.RoomImageDTO"%>
<%@page import="java.util.List"%>
<%@page import="java.util.Collections"%>
<%@page import="java.util.Enumeration"%>
<%@page import="Object.RoomDTO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Quản Lý Phòng</title>
        <style>
            body, html {
                margin: 0;
                padding: 0;
                font-family: Arial, sans-serif;
                background-color: #f4f4f4;
                color: #333;
                scroll-behavior: smooth;
            }

            a {
                text-decoration: none;
            }

            .rooms-container {
                flex: 1;
                display: flex;
                flex-wrap: wrap;
                justify-content: center;
                gap: 20px;
                padding: 20px;
            }

            .room {
                width: calc(25% - 20px);
                max-width: 100%;
                border: 1px solid #ddd;
                border-radius: 10px;
                padding: 10px;
                box-shadow: 2px 2px 10px rgba(0, 0, 0, 0.1);
                background-color: white;
                margin: 10px;
                transition: transform 0.3s, box-shadow 0.3s;
            }

            .room:hover {
                transform: translateY(-5px);
                box-shadow: 2px 2px 15px rgba(0, 0, 0, 0.2);
            }

            .room-title {
                font-size: 24px;
                font-weight: bold;
                margin-bottom: 10px;
                color: #1f4e78;
                text-align: center;
            }

            .room-image {
                position: relative;
                width: 100%;
                overflow: hidden;
            }

            .room-img {
                width: 100%;
                height: 300px;
                transition: opacity 0.5s ease;
                display: none;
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

            .room-info {
                display: flex;
                flex-direction: column;
                gap: 15px;
            }

            .features li {
                list-style-type: none;
            }

            .buttons {
                display: flex;
                justify-content: space-between;
            }

            .btn {
                padding: 10px 20px;
                border: none;
                border-radius: 5px;
                font-size: 16px;
                cursor: pointer;
                transition: background-color 0.3s, transform 0.3s;
            }

            .btn:hover {
                transform: translateY(-2px);
            }

            .edit {
                background-color: #1f4e78;
                color: white;
            }

            .edit:hover {
                background-color: #163a57;
            }

            .delete {
                background-color: black;
                color: white;
            }

            .delete:hover {
                background-color: #333;
            }

            .add-more {
                background-color: #1f4e78;
                color: white;
                padding: 10px 20px;
                border: none;
                border-radius: 5px;
                font-size: 16px;
                cursor: pointer;
                transition: background-color 0.3s, transform 0.3s;
                display: block;
                margin: 20px auto;
                text-align: center;
                box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
                width: fit-content;
            }

            .add-more:hover {
                background-color: #163a57;
                transform: translateY(-3px);
                box-shadow: 0 6px 12px rgba(0, 0, 0, 0.2);
            }

            .checkmark {
                color: #28a745;
                font-size: 16px;
            }

            .room-price {
                font-size: 22px;
                font-weight: bold;
                color: #e74c3c;
                margin-top: 15px;
                text-align: center;
                background-color: #fff3e0;
                padding: 15px;
                border-radius: 10px;
                box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
                border: 1px solid #e74c3c;
            }

            .room-details p {
                margin: 5px 0;
                font-size: 16px;
                color: #333;
            }

            .room-details p.room-price {
                font-size: 22px;
                font-weight: bold;
                color: #e74c3c;
                margin-top: 15px;
                text-align: center;
                background-color: #fff3e0;
                padding: 15px;
                border-radius: 10px;
                box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
                border: 1px solid #e74c3c;
            }
        </style>
    </head>

    <body>
        <%@ include file="HeaderSellerPage.jsp" %>

        <a class="btn add-more" href="SellerController?action=createRoom">Thêm Phòng</a>

        <div class="rooms-container">
            <%
                HotelDTO hotel = (HotelDTO) request.getAttribute("hotel");
                pageContext.setAttribute("hotel", hotel);
                List<RoomDTO> r = (List<RoomDTO>) request.getAttribute("listRoom");
                List<RoomImageDTO> rimage = (List<RoomImageDTO>) request.getAttribute("roomimage");

                for (RoomDTO room : r) {
                    int i = 0;

                    pageContext.setAttribute("room", room);
            %>

            <div class="room">
                <div class="room-title">${room.roomid} - ${room.typeroom}</div>
                <div class="room-info">
                    <div class="room-image">
                        <%for (RoomImageDTO ri : rimage) {
                                if (ri.getHotelid().equals(hotel.getHotelid()) && ri.getRoomid().equals(room.getRoomid())) {
                                    for (int j = 0; j < ri.getImage().size(); j++) {
                        %>
                        <img src="<%= ri.getImage().get(j)%>" alt="Hình Ảnh Phòng" class="room-img">
                        <%  }
                                }
                            }%>

                        <button class="arrow left" onclick="prevImage()">&#10094;</button>
                        <button class="arrow right" onclick="nextImage()">&#10095;</button>
                    </div>
                    <div class="room-details">
                        <p>Sức Chứa Trẻ Em: ${room.capacitychild}</p>
                        <p>Sức Chứa Người Lớn: ${room.capacityadult}</p>
                        <p>Diện Tích: ${room.area} m²</p>
                        <p>Số Giường: ${room.numberofbed}</p>
                        <p class="room-price">${room.price} VND</p>
                    </div>
                    <div class="features">
                        <h4>Ưu Đãi Trong Phòng</h4>
                        <ul>
                            <%
                                List<FeatureRoomDTO> feature = (List<FeatureRoomDTO>) request.getAttribute("feature");
                                for (FeatureRoomDTO ft : feature) {
                                    if (ft.getHotelid().equals(room.getHotelid()) && ft.getRoomid().equals(room.getRoomid())) {
                                        pageContext.setAttribute("ft", ft);
                            %>
                            <li><span class="checkmark">✔</span> ${ft.feature}</li>
                                <% }
                                    } %>
                        </ul>
                    </div>
                </div>
                <div class="buttons">
                    <a class="btn edit" href="SellerController?action=editRoomInfo&id=${room.roomid}">Chỉnh Sửa</a>
                    <a class="btn delete" href="SellerController?action=deleteRoom&id=${room.roomid}">Xóa</a>
                </div>
            </div>

            <% }%>
        </div>

        <!--   footer.jsp   -->
        <jsp:include page="Footer.jsp"></jsp:include>

    </body>
    <script>
        document.addEventListener("DOMContentLoaded", function () {
            document.querySelectorAll(".room").forEach(room => {
                let images = room.querySelectorAll(".room-img");
                let index = 0;

                if (images.length > 0) {
                    images[0].style.display = "block"; // Hiển thị ảnh đầu tiên
                }

                let prevButton = room.querySelector(".arrow.left");
                let nextButton = room.querySelector(".arrow.right");

                function updateImageDisplay() {
                    images.forEach(img => img.style.display = "none"); // Ẩn tất cả ảnh
                    images[index].style.display = "block"; // Hiển thị ảnh theo index
                }

                if (prevButton && nextButton) {
                    prevButton.addEventListener("click", function () {
                        index = (index - 1 + images.length) % images.length; // Di chuyển về ảnh trước
                        updateImageDisplay();
                    });

                    nextButton.addEventListener("click", function () {
                        index = (index + 1) % images.length; // Di chuyển tới ảnh tiếp theo
                        updateImageDisplay();
                    });
                }
            });
        });
    </script>

</html>