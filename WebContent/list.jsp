<%@ page import="java.util.List" %>
<%@ page import="Modele.Grid" %>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1" %>

<%
    List<Grid> grids = (List<Grid>) request.getAttribute("grids");
    String selectedDifficulty = (String) request.getAttribute("selectedDifficulty");
    String message = (String) request.getAttribute("message");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Liste des Grilles</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f4;
            margin: 0;
            padding: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }

        .container {
            width: 80%;
            background: #fff;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.2);
            text-align: center;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin: 20px 0;
        }

        th, td {
            border: 1px solid #ddd;
            padding: 10px;
            text-align: center;
        }

        th {
            background-color: #007bff;
            color: white;
        }

        tr:nth-child(even) {
            background-color: #f9f9f9;
        }

        button {
            background-color: #28a745;
            color: white;
            border: none;
            padding: 10px 15px;
            border-radius: 5px;
            cursor: pointer;
            transition: background-color 0.3s, transform 0.2s;
        }

        button:hover {
            background-color: #218838;
            transform: scale(1.05);
        }

        p {
            margin: 10px 0;
        }
    </style>
</head>
<body>
<div class="container">
    <h1>Liste des Grilles de Mots Croisés</h1>

    <% if (message != null) { %>
    <p style="color: green; font-weight: bold;"><%= message %>
    </p>
    <% } %>

    <form action="CrosswordServlet" method="get" style="margin-bottom: 20px;">
        <input type="hidden" name="action" value="listByDifficulty">
        <label for="difficulty">Filtrer par niveau : </label>
        <select name="difficulty" id="difficulty" required>
            <option value="">-- Sélectionnez --</option>
            <option value="Facile" <%= "Facile".equals(selectedDifficulty) ? "selected" : "" %>>Facile</option>
            <option value="Moyen" <%= "Moyen".equals(selectedDifficulty) ? "selected" : "" %>>Moyen</option>
            <option value="Difficile" <%= "Difficile".equals(selectedDifficulty) ? "selected" : "" %>>Difficile</option>
        </select>
        <button type="submit">Filtrer</button>
    </form>

    <table>
        <thead>
        <tr>
            <th>ID</th>
            <th>Nom</th>
            <th>Niveau</th>
            <th>Action</th>
        </tr>
        </thead>
        <tbody>
        <% if (grids != null && !grids.isEmpty()) { %>
        <% for (Grid grid : grids) { %>
        <tr>
            <td><%= grid.getId() %>
            </td>
            <td><%= grid.getName() %>
            </td>
            <td><%= grid.getDifficulty() %>
            </td>
            <td>
                <form action="PlayGrid" method="get">
                    <input type="hidden" name="id" value="<%= grid.getId() %>">
                    <button type="submit">Jouer</button>
                </form>
            </td>
        </tr>
        <% } %>
        <% } else { %>
        <tr>
            <td colspan="4">
                <p style="color: gray; font-size: 18px;">😢 Aucune grille n'est disponible pour ce niveau. Essayez un
                    autre filtre !</p>
            </td>
        </tr>
        <% } %>
        </tbody>
    </table>
</div>
</body>
</html>
