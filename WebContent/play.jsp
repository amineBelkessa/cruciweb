<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1" %>
<%@ page import="org.json.*" %>
<%
    String gridName = (String) request.getAttribute("gridName");
    String difficulty = (String) request.getAttribute("difficulty");
    String gridJson = (String) request.getAttribute("grid");
    boolean[][] validationMatrix = (boolean[][]) request.getAttribute("validationMatrix");
    Boolean success = (Boolean) request.getAttribute("success");

    JSONArray grid = new JSONArray(gridJson);
    JSONArray questions = new JSONArray((String) request.getAttribute("questions"));

    // Variables pour l'utilisateur (à adapter si elles sont transmises via des attributs ou des cookies)
    String userName = "Utilisateur"; // Par défaut
    String userImage = "https://via.placeholder.com/50"; // Image par défaut
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Jeux de Mots Croisés</title>
    <style>
        body {
            font-family: 'Arial', sans-serif;
            background-color: #f8f9fa;
            color: #343a40;
            margin: 0;
            padding: 0;
        }

        header {
            display: flex;
            align-items: center;
            justify-content: space-between;
            background-color: #007bff;
            color: white;
            padding: 10px 20px;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
        }

        header .user-info {
            display: flex;
            align-items: center;
        }

        header .user-info img {
            border-radius: 50%;
            margin-right: 10px;
        }

        header h1 {
            font-size: 24px;
            margin: 0;
        }

        main {
            padding: 20px;
            text-align: center;
        }

        .grid-container {
            display: grid;
            grid-template-columns: repeat(<%= grid.getJSONArray(0).length() %>, 50px);
            gap: 5px;
            justify-content: center;
            margin: 20px auto;
        }

        .grid-cell {
            width: 50px;
            height: 50px;
            text-align: center;
            border: 1px solid #ccc;
        }

        .grid-cell input {
            width: 100%;
            height: 100%;
            text-align: center;
            border: none;
            outline: none;
            font-size: 18px;
        }

        .grid-cell input:focus {
            outline: none;
            background-color: #d4edda;
        }

        .grid-cell.black {
            background-color: black;
        }

        .grid-cell.correct {
            background-color: #28a745;
            color: white;
        }

        .grid-cell.incorrect {
            background-color: #dc3545;
            color: white;
        }

        .question {
            margin: 20px;
            font-size: 20px;
            font-weight: bold;
            color: #007bff;
        }

        button {
            background-color: #007bff;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 16px;
        }

        button:hover {
            background-color: #0056b3;
        }

        footer {
            margin-top: 20px;
            color: #6c757d;
            font-size: 14px;
        }
    </style>
</head>
<body>
<header>
    <h1>Jeux de Mots Croisés</h1>
    <div class="user-info">
        <img src="<%= userImage %>" alt="User Image" width="50" height="50">
        <span><%= userName %></span>
    </div>
</header>
<main>
    <p>Grille : <%= gridName %> (Difficulté : <%= difficulty %>)</p>

    <% if (success != null) { %>
    <p style="font-weight: bold; color: <%= success ? "#28a745" : "#dc3545" %>;">
        <%= success ? "Félicitations ! Vous avez résolu la grille." : "Certaines réponses sont incorrectes." %>
    </p>
    <% } %>

    <div id="question" class="question">Cliquez sur une case pour voir la question correspondante</div>

    <form id="grid-form" method="POST" action="PlayGrid">
        <input type="hidden" name="id" value="<%= request.getParameter("id") %>">
        <div class="grid-container">
            <% for (int i = 0; i < grid.length(); i++) {
                JSONArray row = grid.getJSONArray(i);
                for (int j = 0; j < row.length(); j++) {
                    String cellValue = row.getString(j);
                    if ("black".equals(cellValue)) {
            %>
            <div class="grid-cell black"></div>
            <% } else {
                String cssClass = "";
                if (validationMatrix != null) {
                    if (validationMatrix[i][j]) cssClass = "correct";
                    else cssClass = "incorrect";
                }
            %>
            <div class="grid-cell <%= cssClass %>">
                <input type="text" name="cell-<%= i %>-<%= j %>" maxlength="1"
                       value="<%= request.getParameter("cell-" + i + "-" + j) != null ? request.getParameter("cell-" + i + "-" + j) : "" %>"
                       data-row="<%= i %>" data-col="<%= j %>"
                       onfocus="showQuestion(<%= i %>, <%= j %>)">
            </div>
            <% }
            }
            } %>
        </div>
        <button type="submit">Vérifier les réponses</button>
    </form>
</main>
<footer>
    &copy; 2024 - Jeux de Mots Croisés. Tous droits réservés.
</footer>

<script>
    const questions = <%= questions.toString() %>;

    function showQuestion(row, col) {
        const question = questions.find(q => q.cells.some(cell => cell.row === row && cell.col === col));
        document.getElementById('question').textContent = question ? question.question : "Aucune question pour cette case.";
    }
</script>
</body>
</html>
