<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
         pageEncoding="ISO-8859-1" %>
<!DOCTYPE html>
<html>
<head>
    <title></title>
    <link rel="stylesheet" type="text/css" href="authontification.css">
</head>
<body>
<header>
    <div class="main">
        <div class="logo">
            <img src="logo.png">
        </div>
        <ul>
            <li><a href="index.jsp">Home</a></li>

        </ul>
    </div>
    <div class="title">

    </div>

    <div class="div">
        <img class="img" src="bon.jpg">
        <h1>Admin</h1>
        <form action="Crusi_Web" method="post">

            <input type="email" name="user" placeholder="user name">
            <input type="password" name="mot" placeholder="your password">
            <input type="submit" name="action" value="Acces">


        </form>
    </div>

</header>
</body>
</html>