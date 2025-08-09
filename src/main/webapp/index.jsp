<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.example.libraryweb.Model.Book"%>
<%@ page import="java.util.List"%>
<!DOCTYPE html>
<html>
<head>
    <title>Welcome</title>
</head>
<style>
    * {
        background-color: darkgrey;
        text-align: center;
    }

    a {
        text-decoration: none;
        color: lightblue;
        margin: 0 10px;
    }
    .book-container{
        display: flex;
        flex-direction: column;
        align-items: center;
        justify-content: center;
        width: 70%;
        margin: 0 auto;
        padding: 10px;
    }
    .book-item {
        border: blue solid 1px;
        margin-bottom: 10px;
        padding: 10px;
        width: 300px;
        background-color: lightgray;
        color: black;
    }
    .book-item h3, .book-item h4, .book-item h5 {
        background-color: lightgray;
        color: black;
    }
    .book-item a {
        background-color: lightgray;
        color: blue;
    }
</style>
<body>
<h1 style="color: bisque">Hello! library crud</h1>
<br/>

<div class="container">

    <a href="create.jsp">Add book</a>
</div>
<br/>

<div class="book-container">
    <%
        List<Book> books = (List<Book>) session.getAttribute("books");
        if (books != null && !books.isEmpty()) {
            for (Book book : books) {
    %>
    <div class="book-item">
        <h3><%= book.getTitle() %></h3>
        <h4><%= book.getAuthor() %></h4>
        <h5><%= book.getPublished() %></h5>
        <a href="book-servlet?action=edit&title=<%= book.getTitle() %>">Edit</a>
        <a href="book-servlet?action=delete&title=<%= book.getTitle() %>" onclick="return confirm('Serios?');">Delete</a>
    </div>
    <br/>
    <%
        }
    } else {
    %>
    <p style="color: bisque;">Kitob yo‘q.</p>
    <%
        }
    %>
</div>

</body>
</html>
