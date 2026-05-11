<%-- 
    Document   : average_outcome
    Created on : 08 May 2026, 4:24:18 PM
    Author     : USER
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>View the clients average by id outcome Page</title>
    </head>
    <body>
        <h1>View the clients average by id outcome!</h1>
        <%
            Double avg = (Double)request.getAttribute("avg");
        %>
        <p>
            The average glucose is: <%=avg%>
        </p>
        <p>
            Please click <a href="menu.jsp">here</a> to go to the menu page.
        </p>
    </body>
</html>
