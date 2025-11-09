<%@page import="Object.BookingDTO"%>
<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Rating Stars</title>
        <style>
            .comment-box {
                width: 70%;
                margin: auto;
                background: #f9f9f9;
                border-radius: 10px;
                padding: 20px;
                box-shadow: 0 4px 6px rgba(0,0,0,0.1);
                font-family: Arial, sans-serif;
                box-sizing: border-box;
            }

            .comment-textarea {
                width: 100%;
                padding: 10px;
                margin-bottom: 12px;
                border: 1px solid #ccc;
                border-radius: 8px;
                font-size: 14px;
                height: 100px;
                resize: vertical;
            }

            .comment-button {
                background-color: #4CAF50;
                color: white;
                padding: 10px 18px;
                border: none;
                border-radius: 8px;
                cursor: pointer;
                font-size: 14px;
            }

            .comment-button:hover {
                background-color: #45a049;
            }

            .rating {
                display: flex;
                flex-direction: row-reverse; /* Đảo ngược hiển thị nhưng giữ hiệu ứng trái qua phải */
                justify-content: flex-end;
                margin-bottom: 12px;
            }

            .rating input {
                display: none;
            }

            .rating label {
                font-size: 40px;
                color: #ccc;
                cursor: pointer;
                transition: color 0.2s;
            }

            /* Khi rê chuột */
            .rating label:hover,
            .rating label:hover ~ label {
                color: gold;
            }

            /* Khi chọn */
            .rating input:checked ~ label {
                color: #ccc; /* Reset */
            }

            .rating input:checked + label,
            .rating input:checked + label ~ label {
                color: gold;
            }
        </style>
    </head>
    <body>
        <%
            List<BookingDTO> listBookingByHotel = (List<BookingDTO>) request.getAttribute("listBookingByHotel");
            List<BookingDTO> listBookingByUser = (List<BookingDTO>) request.getAttribute("listBookingByUser");
            if (listBookingByHotel != null && listBookingByUser != null) {
                for (BookingDTO hotelBooking : listBookingByHotel) {
                    for (BookingDTO userBooking : listBookingByUser) {
                        if (hotelBooking.getHotelid().trim().equalsIgnoreCase(userBooking.getHotelid().trim())) {
        %>
        <form action="UserController" method="POST">
            <div class="comment-box">
                <h3>Leave a Comment</h3>
                <div class="rating">
                    <input type="radio" name="star" id="star1" value="5">
                    <label for="star1">★</label>

                    <input type="radio" name="star" id="star2" value="4">
                    <label for="star2">★</label>

                    <input type="radio" name="star" id="star3" value="3">
                    <label for="star3">★</label>

                    <input type="radio" name="star" id="star4" value="2">
                    <label for="star4">★</label>

                    <input type="radio" name="star" id="star5" value="1">
                    <label for="star5">★</label>
                </div>
                <textarea placeholder="Write your comment..." class="comment-textarea" name="commentText" required></textarea>
                <input type="hidden" name="hotelId" value="<%= userBooking.getHotelid()%>">
                <input type="hidden" name="userId" value="<%= userBooking.getPersonname()%>">
                <input type="hidden" name="action" value="insertComment">
                <input type="submit" class="comment-button" value="Comment">
            </div>
        </form>
        <%       return;       }
                    }
                }
            }%>
    </body>
</html>
