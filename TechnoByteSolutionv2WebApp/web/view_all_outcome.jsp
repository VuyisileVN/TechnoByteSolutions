<%-- 
    Document   : view_all_outcome
    Created on : 08 May 2026, 1:38:25 PM
    Author     : USER
--%>

<%@page import="java.util.Date"%>
<%@page import="java.util.List"%>
<%@page import="za.ac.tut.entities.GlucoseRecord"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>View all clients Page</title>
    </head>
    <body>
        <h1>View all clients!</h1>
        <%
            List<GlucoseRecord> record = (List<GlucoseRecord>)request.getAttribute("record");
        %>
        <p>
            Below is the list of all the clients
        </p>
        <table>
            <%
                for(int i = 0; i < record.size();i++){
                    GlucoseRecord p = record.get(i);
                    Long id = p.getId();
                    Double reading = p.getReading();
                    String category = p.getCategory();
                    Date dateTaken = p.getDateTaken();
                
            %>
            <tr>
                <td>Id:</td>
                <td><%=id%></td>
            </tr>
            <tr>
                <td>Reading: </td>
                <td><%=reading%></td>
            </tr>
            <tr>
                <td>Category:</td>
                <td><%=category%></td>
            </tr>
            <tr>
                <td>Date:</td>
                <td><%=dateTaken%></td>
            </tr>
             <%
                 }
             %>
        </table>
        <p>
            Please click <a href="menu.jsp">here</a> to go to the menu page.
        </p>
    </body>
</html>
