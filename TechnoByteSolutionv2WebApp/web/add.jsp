<%-- 
    Document   : add
    Created on : 08 May 2026, 1:10:56 PM
    Author     : USER
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Add  Page</title>
    </head>
    <body>
        <h1>Add client readings!</h1>
        <p>
            Please enter the details of the clients below.
        </p>
        <form action="AddClientServlet.do" method="POST">
            <table>
                <tr>
                    <td>Id: </td>
                    <td>
                        <input type="text" name="id"/>
                    </td>
                </tr>
                <tr>
                    <td>Reading: </td>
                    <td>
                        <input type="text" name="reading"/>
                    </td>
                </tr>
                <tr>
                    <td>Date: </td>
                    <td>
                        <input type="date" name="dateTaken"/>
                    </td>
                </tr>
                <tr>
                    <td></td>
                    <td>
                        <input type="submit" value="ADD"/>
                    </td>
                </tr>
            </table>
        </form>
    </body>
</html>
