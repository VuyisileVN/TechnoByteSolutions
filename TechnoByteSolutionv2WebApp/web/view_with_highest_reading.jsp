<%-- 
    Document   : view_with_highest_reading
    Created on : 08 May 2026, 3:49:48 PM
    Author     : USER
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>View by the highest reading Page</title>
    </head>
    <body>
        <h1>View by the highest reading!</h1>
        <p>
            Please press the button to view the highest reading of all the clients.
        </p>
        <form action="ViewHighestReadingServlet.do" method="POST">
            <table>
                <tr>
                    <td></td>
                    <td>
                        <input type="submit" value="HIGHEST READING"/>
                    </td>
                </tr>
            </table>
        </form>
    </body>
</html>
