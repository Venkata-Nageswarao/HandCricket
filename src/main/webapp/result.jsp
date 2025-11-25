<%@ page import="javax.servlet.http.HttpSession" %>
<%
    HttpSession sessionObj = request.getSession();
    int number = (int) sessionObj.getAttribute("random");
%>

<html>
 <link rel="stylesheet" href="result.css">
<body style="text-align:center;">


<%
    if(number == 8 || number == 9) {
%>
        <img src="images/<%= number %>.jpg" width="200" height="200">
<%
    } else {
%>
        <video width="320" height="240" autoplay>
            <source src="videos/<%= number %>vid.mp4" type="video/mp4">
        </video>
<%
    }
%>

<br><br>

<form action="GenerateNumber" method="post">
    <input type="submit" value="Play Again">
</form>

</body>
</html>
