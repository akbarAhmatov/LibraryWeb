<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.*" %>
<%@ page import="com.example.libraryweb.Model.Book" %>
<!DOCTYPE html>
<html>
<head>
    <title>Create Book</title>
    <style>
        * {
            background-color: darkgrey;
            text-align: center;
        }

        a {
            text-decoration: none;
            color: lightblue;
            margin: 10px;
        }

        table {
            font-family: Arial, sans-serif;
            border-collapse: collapse;
            width: 60%;
            margin: 0 auto;
            background-color: #f2f2f2;
        }

        td {
            border: 1px solid #dddddd;
            text-align: left;
            padding: 12px;
        }

        input[type=text], select {
            width: 100%;
            padding: 10px;
            margin: 4px 0;
            border: 1px solid #ccc;
            border-radius: 4px;
            box-sizing: border-box;
        }

        input[type=submit] {
            width: 100%;
            background-color: lightgreen;
            color: white;
            padding: 14px 20px;
            margin: 8px 0;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-weight: bold;
        }

        input[type=submit]:hover {
            background-color: #45a049;
        }

        h1 {
            color: lightgreen;
            font-size: 32px;
            font-family: Arial, Helvetica, sans-serif;
        }

        label {
            font-size: 18px;
            color: black;
        }
    </style>
</head>
<body>

<h1>Create a New Book</h1>

<form action="${pageContext.request.contextPath}/create" method="post">
    <table>
        <tr>
            <td><label for="title">Title:</label></td>
            <td><input type="text" id="title" name="title" required /></td>
        </tr>
        <tr>
            <td><label for="author">Author:</label></td>
            <td><input type="text" id="author" name="author" required /></td>
        </tr>
        <tr>
            <td><label for="publishedDate">Published Date:</label></td>
            <td><input type="text" id="publishedDate" name="publishedDate" required /></td>
        </tr>
        <tr>
            <td colspan="2">
                <input type="submit" value="Create Book" />
            </td>
        </tr>
        <tr>
            <td colspan="2">
                <a href="${pageContext.request.contextPath}/index.jsp">Back to Home</a>
            </td>
        </tr>
    </table>
</form>

</body>
</html>
