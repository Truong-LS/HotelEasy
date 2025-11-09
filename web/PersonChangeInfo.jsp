<%-- 
    Document   : PersonChangeIfo
    Created on : Mar 24, 2025, 3:07:56 PM
    Author     : Truong
--%>

<%@page import="Object.PersonDTO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>



<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <title>Chỉnh Sửa Thông Tin Người Dùng</title>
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

            input, select {
                width: 100%;
                padding: 10px;
                border-radius: 8px;
                border: 1px solid #ccc;
                font-size: 14px;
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
                    <input type="text" name="personid" value="<%= person.getPersonid()%>" readonly="">
                </div>

                <div class="form-group">
                    <label for="password">Mật Khẩu</label>
                    <input type="password" name="password" value="<%= person.getPassword()%>" required>
                </div>

                <div class="form-group">
                    <label for="name">Họ Và Tên</label>
                    <input type="text" name="name" value="<%= person.getName()%>" required>
                </div>

                <div class="form-group">
                    <label for="gender">Giới Tính</label>
                    <select name="gender">
                        <option value="M" <%= "M".equalsIgnoreCase(person.getGender()) ? "selected" : ""%>>Nam</option>
                        <option value="F" <%= "F".equalsIgnoreCase(person.getGender()) ? "selected" : ""%>>Nữ</option>
                    </select>
                </div>

                <div class="form-group">
                    <label for="phone">Số Điện Thoại</label>
                    <input type="tel" name="phone" value="<%= person.getPhone()%>" required>
                </div>

                <input type="hidden" name="action" value="update">

                <div class="form-actions">
                    <input type="submit" value="Xác Nhận">
                </div>
            </form>
        </div>
        <jsp:include page="Footer.jsp"></jsp:include>
    </body>
</html>

