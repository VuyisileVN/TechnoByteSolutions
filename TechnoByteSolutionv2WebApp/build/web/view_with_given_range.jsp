<%-- 
    Document   : view_with_given_range
    Created on : 08 May 2026, 4:40:46 PM
    Author     : USER
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>View with the given range Page</title>
    </head>
    <body>
        <h1>View with the given range!</h1>
        <p>
            Please enter the minimum and maximum to view the clients
        </p>
        <form action="ViewByMinMax.do" method="POST">
            <table>
                <tr>
                    <td>Min: </td>
                    <td>
                        <input type="text" name="min"/>
                    </td>
                </tr>
                <tr>
                    <td>Max: </td>
                    <td>
                        <input type="text" name="max"/>
                    </td>
                </tr>
                <tr>
                    <td></td>
                    <td>
                        <input type="submit" value="GET THEM"/>
                    </td>
                </tr>
            </table>
        </form>
    </body>
</html>
