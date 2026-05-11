<%-- 
    Document   : view_average_reading
    Created on : 08 May 2026, 4:08:12 PM
    Author     : USER
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>View the client with the average reading Page</title>
    </head>
    <body>
        <h1>View the client with the average reading!</h1>
        <p>
            Please press the button to view the client with the average reading.
        </p>
        <form action="AverageServlet.do" method="POST">
            <table>
                <tr>
                    <td>Id:</td>
                    <td>
                        <input type="text" name="id"/>
                    </td>
                </tr>
                <tr>
                    <td></td>
                    <td>
                        <input type="submit" value="VIEW AVERAGE"/>
                    </td>
                </tr>
            </table>
        </form>
    </body>
</html>
