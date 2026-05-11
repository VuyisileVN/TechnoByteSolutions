<%-- 
    Document   : menu
    Created on : 08 May 2026, 12:49:47 PM
    Author     : USER
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Menu Page</title>
    </head>
    <body>
        <h1>Menu!</h1>
        <p>
            Please select any of the options of the clients and the manager.
        </p>
        <h1>Client</h1>
        <ul>
            <li><a href="add.jsp">add the client's readings</a></li>
            <li><a href="viewAll.jsp">View all clients readings</a></li>
            <li><a href="edit.jsp">Edit clients reading</a></li>
        </ul>
        
        <h1>Manager</h1>
        <ul>
            <li><a href="view_according_categories.jsp">View according categories</a></li>
            <li><a href="view_with_highest_reading.jsp">View with highest glucose reading</a></li>
            <li><a href="view_average_reading.jsp">View the average glucose reading of a specific client</a></li>
            <li><a href="view_with_given_range.jsp">View the clients with glucose readings within a given range</a></li>
        </ul>
    </body>
</html>
