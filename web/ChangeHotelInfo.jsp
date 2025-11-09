    <%@page import="Object.HotelDTO"%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="vi">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Thay Đổi Thông Tin Khách Sạn</title>
        <style>
            html, body {
                height: 100%;
                display: flex;
                flex-direction: column;
                margin: 0;
            }

            .main-content {
                flex: 1; /* Đẩy footer xuống dưới */
            }

            a {
                text-decoration: none;
            }

            h2 {
                color: blue;
                text-align: center;
                margin-bottom: 20px;
            }


            .form-container {
                width: 700px; /* Giảm chiều rộng */
                margin: 0 auto; /* Căn giữa form */
                padding: 30px; /* Giảm padding */
                background-color: white;
                border-radius: 10px;
                box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            }

            .form-group {
                display: flex;
                align-items: center;
                margin-bottom: 15px; /* Giảm khoảng cách */
            }

            .label {
                width: 180px; /* Giảm chiều rộng */
                background-color: green;
                color: white;
                padding: 12px; /* Giảm padding */
                text-align: center;
                border-radius: 5px;
                font-size: 16px; /* Giảm kích thước chữ */
            }

            .input-field {
                flex: 1;
                background-color: lightgray;
                padding: 12px; /* Giảm padding */
                margin-left: 12px; /* Giảm khoảng cách */
                border-radius: 5px;
                border: none;
                color: gray;
                font-size: 16px; /* Giảm kích thước chữ */
            }

            .star {
                flex: 1;
                background-color: lightgray;
                padding: 12px;
                margin-left: 12px;
                border-radius: 5px;
                border: none;
                color: gray;
                font-size: 16px;
                cursor: pointer;
            }

            .button-container {
                text-align: center;
                margin-top: 20px;
            }

            .save-btn {
                background-color: green;
                color: white;
                padding: 12px 20px;
                border: none;
                border-radius: 5px;
                cursor: pointer;
                display: block; /* Đảm bảo nút là block để căn giữa */
                margin: 20px auto; /* Căn giữa theo chiều ngang */
                font-size: 16px;
                transition: background-color 0.3s ease, transform 0.3s ease;
            }

            .save-btn:hover {
                background-color: darkgreen;
                transform: scale(1.05);
            }
        </style>
    </head>

    <body>
        <%@ include file="HeaderSellerPage.jsp" %>

        <div class="main-content">
            <form action="SellerController" method="POST" enctype="multipart/form-data">
                <h2>Thay Đổi Thông Tin Khách Sạn</h2>
                <div class="form-container">
                    <div class="form-group">
                        <span class="label">Hình Ảnh Khách Sạn</span>
                        <input type="file" class="input-field" value="Chọn Tệp" name="imghotel" multiple="" accept="image/*" required>
                    </div>
                    <div class="form-group">
                        <span class="label">Tên Khách Sạn</span>
                        <input type="text" class="input-field" value="${hotel.namehotel}" name="updatehotelname" required>
                    </div>
                    <div class="form-group">
                        <span class="label">Đường</span>
                        <input type="text" class="input-field" value="${hotel.streets}" name="updateStreet" required>
                    </div>
                    <div class="form-group">
                        <span class="label">Quận</span>
                        <input type="text" class="input-field" value="${hotel.district}" name="updatedistrict" required>
                    </div>
                    <div class="form-group">
                        <span class="label">Thành Phố</span>
                        <input type="text" class="input-field" value="${hotel.city}" name="updatecity" required>
                    </div>
                    <div class="form-group">
                        <span class="label">Tiện Ích</span>
                        <input type="text" class="input-field" name="feature" required>
                    </div>
                    <h5 style="color:red;font-style: italic">*Các tiện ích phải được phân tách bằng dấu ','.</h5>
                    <div class="form-group">
                        <span class="label">Chọn Đánh Giá</span>
                        <select id="star-rating" name="starrating" class="star">
                            <option name="ratestar" value="image/Star/1sao.png">1 Sao</option>
                            <option name="ratestar" value="image/Star/2sao.png">2 Sao</option>
                            <option name="ratestar" value="image/Star/3sao.png">3 Sao</option>
                            <option name="ratestar" value="image/Star/4sao.png">4 Sao</option>
                            <option name="ratestar" value="image/Star/5sao.png">5 Sao</option>
                        </select>
                    </div>
                    <input type="hidden" name="action" value="updateHotel">
                    <input type="hidden" name="id" value="${hotel.hotelid}">
                    <button type="submit" class="save-btn">Lưu</button>
                </div>
            </form>
        </div>
        <jsp:include page="Footer.jsp"></jsp:include>
    </body>

</html>