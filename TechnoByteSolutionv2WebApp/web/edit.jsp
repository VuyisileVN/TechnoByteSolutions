<%-- 
    Document   : edit
    Created on : 08 May 2026, 2:00:35 PM
    Author     : USER
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Edit clients reading Page</title>
    </head>
    <body>
        <h1>Edit clients reading!</h1>
        <p>
            Please edit the specific glucose reading.
        </p>
        <form action="EditServlet.do" method="POST">
            <table>
                <tr>
                    <td>Id:</td>
                    <td>
                        <input type="text" name="id"/>
                    </td>
                </tr>
                <tr>
                    <td>Reading</td>
                    <td>
                        <input type="text" name="reading"/>
                    </td>
                </tr>
                <tr>
                    <td></td>
                    <td>
                        <input type="submit" value="EDIT"/>
                    </td>
                </tr>
            </table>
        </form>
    </body>
</html>
