<%-- 
    Document   : viewAll
    Created on : 08 May 2026, 1:31:19 PM
    Author     : USER
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>View all clients Page</title>
    </head>
    <body>
        <h1>View all clients!</h1>
        <p>
            Please click the button to view all the clients in the database.
        </p>
        <form action="ViewAllClientsServlet.do" method="POST">
            <table>
                <tr>
                    <td></td>
                    <td>
                        <input type="submit" value="VIEW ALL"/>
                    </td>
                </tr>
            </table>
        </form>
    </body>
</html>
