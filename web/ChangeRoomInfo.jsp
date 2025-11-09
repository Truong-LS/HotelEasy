<%@page import="Object.RoomDTO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Thay Đổi Thông Tin Khách Sạn</title>
        <style>
            body,
            html {
                margin: 0;
                padding: 0;
                font-family: Arial, sans-serif;
                background-color: #f4f4f4;
                color: #333;
                scroll-behavior: smooth;
            }

            a{
                text-decoration: none;
            }

            h2 {
                color: blue;
                text-align: center;
                margin-bottom: 20px;
            }
            .content-container{
                flex: 1;
            }
            .form-container {
                width: 700px;
                margin: 0 auto;
                padding: 30px;
                background-color: white;
                border-radius: 10px;
                box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            }

            .form-group {
                display: flex;
                align-items: center;
                margin-bottom: 15px;
            }

            .label {
                width: 180px;
                background-color: green;
                color: white;
                padding: 12px;
                text-align: center;
                border-radius: 5px;
                font-size: 16px;
            }

            .input-field {
                flex: 1;
                background-color: lightgray;
                padding: 12px;
                margin-left: 12px;
                border-radius: 5px;
                border: none;
                color: gray;
                font-size: 16px;
            }

            .button-container {
                text-align: center;
                margin-top: 20px;
            }

            .save-btn {
                background-color: green;
                color: white;
                padding: 10px 20px;
                border: none;
                border-radius: 5px;
                cursor: pointer;
                display: inline-block;
                font-size: 16px;
            }

            .save-btn:hover {
                background-color: darkgreen;
            }
        </style>
    </head>

    <body>

        <%@ include file="HeaderSellerPage.jsp" %>

        <%
            RoomDTO room = (RoomDTO) request.getAttribute("room");
            pageContext.setAttribute("room", room);
        %>

        <div class="content-container">
            <form action="SellerController" method="POST" enctype="multipart/form-data">
                <h2>Thay Đổi Thông Tin Phòng</h2>
                <div class="form-container">
                    <div class="form-group">
                        <span class="label">Hình Ảnh Phòng</span>
                        <input type="file" class="input-field" name="roomImg" value="" multiple="" accept="image/*" required>
                    </div>

                    <div class="form-group">
                        <span class="label">Sức Chứa Trẻ Em</span>
                        <input type="text" class="input-field" name="roomCapacityChild" value="${room.capacitychild}" required>
                    </div>

                    <div class="form-group">
                        <span class="label">Sức Chứa Người Lớn</span>
                        <input type="text" class="input-field" name="roomCapacityAdult" value="${room.capacityadult}" required>
                    </div>

                    <div class="form-group">
                        <span class="label">Loại Phòng</span>
                        <input type="text" class="input-field" name="roomType" value="${room.typeroom}" required>
                    </div>

                    <div class="form-group">
                        <span class="label">Diện Tích</span>
                        <input type="text" class="input-field" name="roomArea" value="${room.area}" required>
                    </div>

                    <div class="form-group">
                        <span class="label">Số Giường</span>
                        <input type="text" class="input-field" name="numberOfBed" value="${room.numberofbed}" required>
                    </div>

                    <div class="form-group">
                        <span class="label">Giá</span>
                        <input type="text" class="input-field" name="roomPrice" value="${room.price}" required>
                    </div>

                    <div class="form-group">
                        <span class="label">Giảm Giá</span>
                        <input type="text" class="input-field" name="roomDiscount" value="${room.discount}" required>
                    </div>

                    <div class="form-group">
                        <span class="label">Tiện Ích</span>
                        <input type="text" class="input-field" name="feature" required>
                    </div>
                    <h5 style="color:red;font-style: italic">*Các tiện ích phải được phân tách bằng dấu ','</h5>

                    <div class="button-container">
                        <input type="hidden" name="action" value="updateRoom">
                        <input type="hidden" name="idroom" value="${room.roomid}">
                        <input type="submit" class="save-btn" value="Lưu">
                    </div>
                </div>
            </form>
        </div>
<jsp:include page="Footer.jsp"></jsp:include>
    </body>

</html>
