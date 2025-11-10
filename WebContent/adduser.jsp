<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
         pageEncoding="ISO-8859-1" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="ISO-8859-1">
    <title>Insert title here</title>
</head>
<body>
<div class="main">
    <div class="logo">
        <img style=" height:40px; width: 40px; " src="images/logo.png" alt="">
        <div style=" color: white; size: 20px; height:150px; width:400px; position: absolute; top: 20px; left: 50px; size: 10px;">
            TRAVELIX
        </div>
    </div>
</div>
<div class="div">
    <img class="img" src="bon.jpg">
    <h1>Inscription</h1>
    <form method="post" action="Crusi_Web"
          enctype="multipart/form-data">
        <fieldset>
            <legend>Comencer votre Inscreption</legend>

            <input type="text" name="nom" placeholder="your name !" required="required"
                   data-error="Please, write us your name.">
            <input type="text" name="prenom" placeholder="your prename !" required="required"
                   data-error="Please, write us your prename.">
            <input type="date" name="birth" placeholder="your birth day !" required="required"
                   data-error="Please, write us your birthday.">
            <input type="email" name="Email" placeholder="your email" required="required"
                   data-error="Please, write us your gmail.">
            <input type="email" name="user" placeholder="user name" required="required"
                   data-error="Please, write us your User.">
            <input type="password" name="mot" placeholder="your password" required="required"
                   data-error="Please, write us your passe world.">
            <input type="file" name="photo" size="50" required="required" data-error="Please, write us your picture."/>
            <input type="hidden" name="action" value="Register">

            <input type="submit" name="action" value="Register">


        </fieldset>
    </form>
</div>
</body>
</html>