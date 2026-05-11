<%-- 
    Document   : highest_outcome
    Created on : 08 May 2026, 3:57:38 PM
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
        <title>View the client with the highest reading outcome Page</title>
    </head>
    <body>
        <h1>View the client with the highest reading outcome!</h1>
        <%
            List<GlucoseRecord> record = (List<GlucoseRecord>)request.getAttribute("record");
        %>
        <p>
            Below is the client withe highest reading of them all.
        </p>
        <table>
            <%
                for(int i = 0;i < record.size();i++){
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
                <td>Category: </td>
                <td><%=category%></td>
            </tr>
            <tr>
                <td>date: </td>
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
