<%-- 
    Document   : Search
    Created on : Mar 14, 2025, 7:16:43 AM
    Author     : Lenovo
--%>

<%@page import="Object.PersonDTO"%>
<%@page import="Object.FavoriteDAO"%>
<%@page import="Object.HotelImageDAO"%>
<%@page import="Object.HotelDTO"%>
<%@page import="Object.FeatureHotelDAO"%>
<%@page import="Object.FeatureHotelDTO"%>
<%@page import="java.util.List"%>
<%@page import="java.util.List"%>
<%@page import="Object.HotelImageDTA"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    </head>


    <style>
        .body{
            margin: 0px 50px;
        }
        body{
            margin: 0px;
        }

        /* Search Bar */

        /* left-serch Bar */

        .left-search{
            width: 20%;
            margin: 0px 20px 0px 200px; 

            box-shadow: 0px 0px 5px gray;
            padding:9px;
            height: fit-content;


        }
        .sub-left{
            box-shadow: 0px 0px 5px black;
            padding: 10px ;
            margin-top: 20px;
        }
        .commen,.feature,.location,.star,.content{
            font-size: 18px;
            padding:5px 0px;
            color:#28a745
        }
        .right-search{
            width: 55%;
            box-shadow: 0px 0px 5px black;
            padding:10px;

        }
        .alll-search{
            display: flex;

        }
        .anh{
            width: 30%;
            padding: 2px 2px 0px 2px;
        }
        .anh img{
            width: 100%;
            height: 150px;
        }
        .sub-right-search{
            display: flex;
            box-shadow: 0px 0px 5px black;
            margin-top:20px;

        }

        .sub-content-rights-search div{
            margin: 13px;
        }
        .sosao img{
            width: 150px;


        }

        .nameks{
            font-size: large;
            font-weight:  bold;
        }
        .diachi{
            color: grey;
        }

        .giatien {
            width: 500px;
            font-size: larger;
            color: orange;
            font-weight: bolder;
            text-align: end;

        }
        .discoutn {
            position: absolute;
            margin-top: -150px;
            background-color: red;
            color: white;
            padding: 5px 10px;
            border-radius: 5px;
            font-weight: bold;
            box-shadow: 0px 0px 5px rgba(0, 0, 0, 0.5);
        }
        .buton{
            background-color: blue;
            color: white;
            border-radius: 10px;
            padding: 5px 10px;
            width: fit-content;

        }
        .buton:hover {
            background-color: #0056b3;
            transform: translateY(2px); /* Hiệu ứng nổi lên khi hover */
        }
        /* TRÁI TIM GÓC PHẢI TRÊN */
        /*        .favorite-icon {
                    position: absolute;        
                    left:200px;
                     padding: 5px;
                }    TRÁI TIM GÓC PHẢI TRÊN */
        .favorite-icon {
            position: absolute;
            left:200px;
            z-index: 10;
            background-color: rgba(255, 255, 255, 0.8);
            border-radius: 50%;
            padding: 5px;
            transition: all 0.3s ease-in-out;
        }

        .favorite-icon i {
            font-size: 20px;
            color: red;
        }



    </style>

    <body>

        <jsp:include page="Header_Mainpage.jsp"></jsp:include>


            <div class="body">
            <%
                //<jsp:include page="header_mainpage.jsp"></jsp:include>

            %>        <jsp:include page="Header_Search.jsp"></jsp:include>



            <%            List<HotelDTO> list = (List<HotelDTO>) request.getAttribute("List");
                List<HotelImageDTA> i = (List<HotelImageDTA>) request.getAttribute("Img");


            %>


            <div class="alll-search">

                <div class="left-search">
                    <div class="content"> Tìm kiếm theo : </div>
                    <div class="sub-left">


                        <div class="location">Địa chỉ </div>

                        <% for (HotelDTO h : list) {%>
                        <div>  <input type="checkbox" oninput="find3(this)" value="<%= h.getStreets() + "," + h.getDistrict()%>" name="listlocation" > <%= h.getStreets() + "," + h.getDistrict()%></div>     <%  //nếu có thời gian sẽ làm sau mỗi cái tìm kiêm này sẽ là số lượng sẽ tìm kiếm được nếu ấn vào%>
                            <% } %>

                    </div>
                    <div class="sub-left">
                        <div class="star">  Lọc theo số sao  </div>
                        <div>  <input oninput="find4(this)" type="checkbox" value="image/Star/1sao.png" name="star">  <img src="image/Star/1sao.png">  </div>
                        <div>  <input oninput="find4(this)" type="checkbox" value="image/Star/2sao.png" name="star">    <img src="image/Star/2sao.png"> </div>
                        <div>  <input oninput="find4(this)" type="checkbox" value="image/Star/3sao.png" name="star">    <img src="image/Star/3sao.png"></div>
                        <div>  <input  oninput="find4(this)"type="checkbox" value="image/Star/4sao.png" name="star">    <img src="image/Star/4sao.png"> </div>
                        <div>  <input oninput="find4(this)" type="checkbox" value="image/Star/5sao.png" name="star">   <img src="image/Star/5sao.png">  </div>

                    </div>
                    <div class="sub-left">
                        <div class="feature">Tiện ich Khách sạn  </div>



                        <% 
                            FeatureHotelDAO f = new FeatureHotelDAO();

                            List<String> fe = f.getFeatureHotelByHotelID(list);
                            for (String ft : fe) {%>

                        <div>  <input type="checkbox" value="<%= ft%>" name="feature" oninput="find5(this)">  <%= ft%> </div>
                            <%
                                }
                            %> 






                    </div>


                </div>

                <input type="hidden" value="moresearch" name="action">
                </form> 


                <div class="right-search">


                    <h2 style="color:green;margin-top: 0px ;padding-top:0px;">Khach san</h2> 

                    <form action="UserController" method="get">

                        <%
                            String location[] = (String[]) request.getAttribute("listlocation");

                            if (location != null) {
                                for (String s : location) {


                        %>
                        <input type="hidden" value="<%=s%>"  name="listlocation">
                        <% }
                            } %>
                        <%
                            String star[] = (String[]) request.getAttribute("star");

                            if (star != null) {
                                for (String s : star) {


                        %>
                        <input type="hidden" value="<%=s%>"  name="star">
                        <% }
                            } %>
                        <%
                            String feature[] = (String[]) request.getAttribute("feature");

                            if (feature != null) {
                                for (String s : feature) {


                        %>
                        <input type="hidden" value="<%=s%>"  name="feature">
                        <% }
                            } %>


                        <input type="hidden" value="${requestScope.location}" name="location">
                        <input type="hidden" value="${requestScope.depaturedate}" name="DepatureDay">
                        <input type="hidden" value="${requestScope.arrivedate}" name="Arriveddate">
                        <input type="hidden" value="${requestScope.numberofperson}" name="numberofperson">


                        <input type="hidden" value="price" id="price" name="sortCol">
                        <input type ="hidden" value="search" name="action">
                        <input id="search-btn"  type="submit" value="Sắp xếp theo giá tiền"> 


                    </form>

                    <div id="result">


                        <%
                            for (HotelDTO ho : list) {

                        %>

                        <div class="sub-right-search" >





                            <div class="anh">

                                <% for (HotelImageDTA b : i) {
                                        if (ho.getHotelid().equals(b.getHotelID())) {
                                %>
                                <img src="<%=b.getImage().get(0)%>" class="card-img-top" alt="Hotel">
                                <% }
                                }%>

                                <div  class="discoutn"> Tiết Kiệm <%= ho.getDiscount()%></div>
                                <%

                                    FavoriteDAO dd = new FavoriteDAO();
                                    PersonDTO p = (PersonDTO) session.getAttribute("usersession");
                                    if (!dd.isFavorite(p.getPersonid(), ho.getHotelid())) {%>
                                <div  class="discoutn">
                                    <a class="favorite-icon" href="UserController?action=favorite&hotelid=<%=ho.getHotelid()%>&nextaction=UserController?action=search" >
                                        <i class="fa fa-heart"></i>
                                    </a>
                                </div>
                                <% }

                                %>

                            </div>

                            <div class="sub-content-rights-search">

                                <div class="sosao">
                                    <img src="<%= ho.getRatehotel()%>">

                                </div> 

                                <div class="nameks">
                                    <a href="UserController?action=room&hotelid=<%=ho.getHotelid()%>"> <%= ho.getNamehotel()%>  </a>    
                                </div>
                                <div class="diachi">

                                    <%= ho.getStreets() + "," + ho.getDistrict() + "," + ho.getCity()%>
                                </div>

                                <div  class="giatien">

                                    <%= ho.getPrice()%>/Mỗi Đêm


                                </div>


                            </div>  



                        </div>

                        <%}%>
                    </div>





                </div>







            </div>
        </div>


        <jsp:include page="Footer.jsp"></jsp:include>

    </body>
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
    <script>

        var r = document.getElementById("result");
        function find(param) {
            var v = param.value;
            $.ajax({
                url: "Ajax",
                type: "get",
                data: {txt: v}, // Sửa lại cú pháp ở đây
                success: function (data) {
                    r.innerHTML = data;
                },
                error: function (err) {
                    console.error("Lỗi khi gửi yêu cầu AJAX:", err);
                }
            });
        }

        function find2(param) {
            var v = param.value;
            $.ajax({
                url: "Ajax?action=NumberOfPerson",
                type: "get",
                data: {txt: v}, // Sửa lại cú pháp ở đây
                success: function (data) {
                    r.innerHTML = data;
                },
                error: function (err) {
                    console.error("Lỗi khi gửi yêu cầu AJAX:", err);
                }
            });
        }
        function find3(param) {
            var v = param.value;
            $.ajax({
                url: "Ajax?action=Steets",
                type: "get",
                data: {txt: v}, // Sửa lại cú pháp ở đây
                success: function (data) {
                    r.innerHTML = data;
                },
                error: function (err) {
                    console.error("Lỗi khi gửi yêu cầu AJAX:", err);
                }
            });
        }
        function find4(param) {
            var v = param.value;
            $.ajax({
                url: "Ajax?action=star",
                type: "get",
                data: {txt: v}, // Sửa lại cú pháp ở đây
                success: function (data) {
                    r.innerHTML = data;
                },
                error: function (err) {
                    console.error("Lỗi khi gửi yêu cầu AJAX:", err);
                }
            });
        }
        function find5(param) {
            var v = param.value;
            $.ajax({
                url: "Ajax?action=feature",
                type: "get",
                data: {txt: v}, // Sửa lại cú pháp ở đây
                success: function (data) {
                    r.innerHTML = data;
                },
                error: function (err) {
                    console.error("Lỗi khi gửi yêu cầu AJAX:", err);
                }
            });
        }


    </script>

</html>
