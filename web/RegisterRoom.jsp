<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Tài liệu</title>
        <style>
            body, html {
                margin: 0;
                padding: 0;
                font-family: Arial, sans-serif;
                background-color: #f4f4f4;
                color: #333;
                scroll-behavior: smooth;
                min-height: 100vh; /* Đảm bảo chiều cao tối thiểu */
                display: flex;
                flex-direction: column;
            }

            .main-content {
                flex: 1; /* Đẩy footer xuống cuối */
                padding-bottom: 20px; /* Khoảng cách giữa form và footer */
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
                width: 700px;
                margin: 20px auto; /* Cách xa phần footer */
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

            /* Footer đặt ở cuối trang */
            .footer {
                background-color: #222;
                color: white;
                text-align: center;
                padding: 10px;
                position: relative;
                bottom: 0;
                width: 100%;
            }

        </style>
    </head>
    <body>
        <%@ include file="HeaderSellerPage.jsp" %>

        <div class="main-content">
            <form action="SellerController" method="POST" enctype="multipart/form-data">
                <h2>Đăng Kí phòng</h2>
                <div class="form-container">
                    <div class="form-group">
                        <span class="label">Ảnh phòng</span>
                        <input type="file" class="input-field" placeholder="Chọn tệp" name="roomImg" multiple="" accept="image/*" required>
                    </div>

                    <div class="form-group">
                        <span class="label">Số trẻ em</span>
                        <input type="number" class="input-field" placeholder="Nhập số trẻ em" name="roomCapacityChild" required>
                    </div>

                    <div class="form-group">
                        <span class="label">Số người lớn</span>
                        <input type="number" class="input-field" placeholder="Nhập số người lớn" name="roomCapacityAdult" required>
                    </div>

                    <div class="form-group">
                        <span class="label">Loại phòng</span>
                        <input type="text" class="input-field" placeholder="Nhập loại phòng" name="roomType" required>
                    </div>

                    <div class="form-group">
                        <span class="label">Diện tích</span>
                        <input type="number" class="input-field" placeholder="Nhập diện tích" name="roomArea" required>
                    </div>

                    <div class="form-group">
                        <span class="label">Số giường</span>
                        <input type="number" class="input-field" placeholder="Nhập số giường" name="numberOfBed" required>
                    </div>

                    <div class="form-group">
                        <span class="label">Giá</span>
                        <input type="number" class="input-field" placeholder="Nhập giá" name="roomPrice" required>
                    </div>

                    <div class="form-group"> 
                        <span class="label">Giảm giá</span>
                        <input type="number" class="input-field" placeholder="Nhập giảm giá" name="roomDiscount" required>
                    </div>
                    <div class="form-group">
                        <span class="label">Tiện ích</span>
                        <input type="text" class="input-field" name="feature" required>
                    </div>
                    <h5 style="color:red;font-style: italic">*Tiện ích phải được ngăn cách bằng dấu ','</h5>
                    <div class="button-container">
                        <input name="action" type="hidden" value="insertRoom">
                        <input class="save-btn" type="submit" value="Đăng ký"> 
                    </div>
                </div>
            </form>
        </div>

        <%@ include file="Footer.jsp" %>
    </body>

</html>
