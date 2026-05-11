<%-- 
    Document   : view_according_categories
    Created on : 08 May 2026, 2:22:00 PM
    Author     : USER
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>View according to category Page</title>
    </head>
    <body>
        <h1>View according to category!</h1>
        <p>
            Please enter category to view all the clients with that specific category.
        </p>
        <form action="ViewWithSpecificCategoryServlet.do" method="POST">
            <table>
                <tr>
                    <td>Category: </td>
                    <td>
                        <input type="text" name="category"/>
                    </td>
                </tr>
                <tr>
                    <td></td>
                    <td>
                        <input type="submit" value="VIEW"/>
                    </td>
                </tr>
            </table>
        </form>
    </body>
</html>
