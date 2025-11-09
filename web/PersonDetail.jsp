<%@page import="Object.PersonDTO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <title>Thông Tin Người Dùng</title>
        <style>
            .all {
                font-family: Arial, sans-serif;
                background: #eef2f7;
                display: flex;
                justify-content: center;
                align-items: center;
                height: 100vh;
                margin: 0;
                min-height: 100vh; 
                flex: 1;
            }

            .edit-form {
                background: #fff;
                padding: 30px 40px;
                border-radius: 15px;
                box-shadow: 0 5px 20px rgba(0, 0, 0, 0.1);
                max-width: 450px;
                width: 100%;
            }

            .edit-form h2 {
                text-align: center;
                margin-bottom: 25px;
                color: #333;
            }

            .form-group {
                margin-bottom: 18px;
            }

            label {
                display: block;
                font-weight: bold;
                margin-bottom: 6px;
                color: #444;
            }

            input[type="text"],
            input[type="password"],
            input[type="tel"],
            select {
                width: 100%;
                padding: 10px;
                border-radius: 8px;
                border: 1px solid #ccc;
                font-size: 14px;
                box-sizing: border-box;
            }

            .form-actions {
                display: flex;
                justify-content: center;
                margin-top: 20px;
            }

            .form-actions input[type="submit"] {
                background-color: #007bff;
                color: white;
                border: none;
                border-radius: 10px;
                padding: 12px 30px;
                font-size: 16px;
                cursor: pointer;
                transition: background-color 0.3s ease;
            }

            .form-actions input[type="submit"]:hover {
                background-color: #0056b3;
            }
        </style>
    </head>
    <body>
        <jsp:include page="Header_Mainpage.jsp"></jsp:include>

        <div class="all">
            <%
                PersonDTO person = (PersonDTO) request.getAttribute("person");
            %>
            <form class="edit-form" action="UserController" method="post">
                <h2>Thông Tin Người Dùng</h2>

                <div class="form-group">
                    <label for="personid">Mã Người Dùng</label>
                    <input type="text" name="personid" value="<%= person.getPersonid()%>" readonly>
                </div>

                <div class="form-group">
                    <label for="password">Mật Khẩu</label>
                    <input type="password" name="password" value="<%= person.getPassword()%>" readonly>
                </div>

                <div class="form-group">
                    <label for="name">Họ Và Tên</label>
                    <input type="text" name="name" value="<%= person.getName()%>" readonly>
                </div>

                <div class="form-group">
                    <label for="gender">Giới Tính</label>
                    <input type="text" name="gender" value="<%="M".equalsIgnoreCase(person.getGender()) ? "Nam" : "F".equalsIgnoreCase(person.getGender()) ? "Nữ" : "Khác"%>" readonly>
                </div>

                <div class="form-group">
                    <label for="phone">Số Điện Thoại</label>
                    <input type="tel" name="phone" value="<%= person.getPhone()%>" readonly>
                </div>

                <%
                    String roleName = "Không Xác Định";
                    switch (person.getRoleName()) {
                        case "R1":
                            roleName = "Quản Trị Viên";
                            break;
                        case "R2":
                            roleName = "Người Dùng";
                            break;
                        case "R3":
                            roleName = "Chủ Khách Sạn";
                            break;
                    }
                %>
                <div class="form-group">
                    <label for="roleid">Chức Vụ</label>
                    <input type="text" name="roleid" value="<%= roleName%>" readonly>
                </div>

                <input type="hidden" name="action" value="edit">

                <div class="form-actions">
                    <input type="submit" value="Chỉnh Sửa Thông Tin">
                </div>
            </form>
        </div>
        <jsp:include page="Footer.jsp"></jsp:include>
    </body>
</html>
