<%@page import="Modele.user" %>


<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
         pageEncoding="ISO-8859-1" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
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
            <li class="active"><a href="authontification.jsp">Admine</a></li>
            <li><a href="#">Circuits</a></li>
            <li><a href="Ville.jsp">Villes</a></li>
            <li><a href="clientout.jsp">Client</a></li>
        </ul>
    </div>
    <div class="title">

    </div>
    <%Object s = session.getAttribute("a"); %>
    <%user a = (user) s; %>
    <div class="div">
        <img class="img" src="data:image/jpg;base64,${a.base64Image}"/>
        <h1>Hello User <br> <%=a.getNom()%> <%=a.getPrenom()%>
        </h1>
        <form action="Crusi_Web" method="post">

            <input type="email" name="user" placeholder="user name">
            <input type="password" name="mot" placeholder="your password">

            <input type="submit" name="action" value="Acces">
            <input type="hidden" name="email" value=<%=a.getUser_name()%>>
            <a href="Crusi_Web?action=Envoyer&email=<%=a.getUser_name()%>">click if you forgot yor passe ?</a>


        </form>
    </div>

</header>
</body>
</html>