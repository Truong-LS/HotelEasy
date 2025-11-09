<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Trang JSP</title>
        <style>
            /* Header */
            header {
                background-color: #333;
                color: #fff;
                padding: 10px 0;
                box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
            }

            .container_header {
                display: flex;
                justify-content: space-between;
                align-items: center;
                margin: 0 auto;
                padding: 0 20px;
            }

            /* Logo */
            .logo {
                flex: 1;
            }

            .logo img {
                height: 50px;
                width: 50px;
                border-radius: 50%;
                transition: transform 0.3s ease;
            }

            .logo img:hover {
                transform: scale(1.1);
            }

            /* Menu */
            .menu-wrapper {
                flex: 2;
                display: flex;
                justify-content: center;
            }

            .menu {
                display: flex;
                gap: 20px;
            }

            .menu div {
                padding: 10px 15px;
                border-radius: 5px;
                transition: background-color 0.3s ease;
            }

            .menu div a {
                text-decoration: none;
                color: white;
                font-weight: bold;
            }

            /* Hiệu ứng hover */
            .menu div:hover {
                background-color: #555;
            }

            /* Mục menu đang được chọn */
            .menu .active {
                background-color: #f39c12;
            }

            /* Nút đăng xuất */
            .logout-wrapper {
                flex: 1;
                display: flex;
                justify-content: flex-end;
            }

            .logout {
                padding: 10px 15px;
                border-radius: 5px;
                background-color: #e74c3c;
                transition: background-color 0.3s ease;
            }

            .logout a {
                text-decoration: none;
                color: white;
                font-weight: bold;
            }

            .logout:hover {
                background-color: #c0392b;
            }
        </style>
    </head>
    <body>
        <header>
            <div class="container_header">
                <!-- Logo -->
                <div class="logo">
                    <a href="#"><img src="image/hotel/KhachSanPageMain/Logo.png" alt="Lỗi hiển thị"></a>
                </div>

                <!-- Menu -->
                <nav class="menu-wrapper">
                    <div class="menu">
                        <div id="home"> <a href="UserController?action=">Trang Chủ</a> </div> 
                        <div id="favourite"> <a href="UserController?action=LoadFavorite">Yêu Thích</a> </div> 
                        <div id="history"> <a href="UserController?action=history">Lịch Sử Đặt Phòng</a> </div> 
                        <div id="account"> <a href="UserController?action=manageraccoount">Quản Lý Tài Khoản</a> </div> 
                    </div>
                </nav>

                <!-- Nút đăng xuất -->
                <div class="logout-wrapper">
                    <div class="logout" id="logout"> 
                        <a href="UserController?action=logout">Đăng Xuất</a> 
                    </div>
                </div>
            </div>
        </header>

        <script>
            // Lấy danh sách tất cả các mục menu
            const menuItems = document.querySelectorAll('.menu div');

            // Kiểm tra xem có mục nào được lưu trong localStorage không
            let activeMenu = localStorage.getItem('activeMenu');

            if (activeMenu) {
                document.getElementById(activeMenu)?.classList.add('active');
            }

            // Lặp qua từng mục menu và thêm sự kiện click
            menuItems.forEach(item => {
                item.addEventListener('click', function () {
                    // Xóa class active khỏi tất cả các mục
                    menuItems.forEach(i => i.classList.remove('active'));

                    // Thêm class active cho mục được chọn
                    this.classList.add('active');

                    // Lưu trạng thái vào localStorage
                    localStorage.setItem('activeMenu', this.id);
                });
            });
        </script>
    </body>
</html>