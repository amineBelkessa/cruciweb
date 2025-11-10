<%@page import="java.util.Date" %>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
         pageEncoding="ISO-8859-1" %>
<!DOCTYPE html>
<html>
<head>
    <title>Inscription</title>
    <meta charset="utf-8">
    <link rel="stylesheet" type="text/css" href="r.css">
</head>
<body>
<div class="main">
    <div class="logo">
        <img style=" height:100px; width: 160px; " src="logo.png" alt="">
        <div style=" color: white; size: 20px; height:150px; width:400px; position: absolute; top: 20px; left: 50px; size: 10px;"></div>
    </div>
</div>
<div class="div">
    <img class="img" src="bon.jpg">
    <h1>Inscription</h1>
    <form method="post" action="register" enctype="multipart/form-data">
        <fieldset>
            <legend>Comencer votre Inscreption</legend>

            <input type="text" name="n" placeholder="your name !" required="required"
                   data-error="Please, write us your name.">
            <input type="text" name="p" placeholder="your prename !" required="required"
                   data-error="Please, write us your prename.">
            <input type="date" name="b" placeholder="your birth day !" required="required"
                   data-error="Please, write us your birthday.">
            <input type="email" name="Email" placeholder="your email" required="required"
                   data-error="Please, write us your gmail.">
            <input type="email" name="user" placeholder="user name" required="required"
                   data-error="Please, write us your User.">
            <input type="password" name="mot" placeholder="your password" required="required"
                   data-error="Please, write us your passe world.">
            <input type="file" name="photo" size="50" required="required" data-error="Please, write us your picture.">
            <input type="submit" name="action" value="Register">

        </fieldset>
    </form>
</div>
</body>
</html>