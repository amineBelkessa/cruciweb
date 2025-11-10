<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Créer une Grille de Mots Croisés</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            text-align: center;
            padding: 20px;
        }

        form {
            margin-bottom: 20px;
        }

        table {
            margin: 0 auto;
            border-collapse: collapse;
        }

        table td {
            width: 40px;
            height: 40px;
            text-align: center;
            vertical-align: middle;
            border: 1px solid #ddd;
            cursor: pointer;
        }

        table td:hover {
            background-color: #f0f0f0;
        }

        .black {
            background-color: black;
            color: white;
            cursor: not-allowed;
        }

        .selected {
            background-color: lightblue;
        }
    </style>
</head>
<body>
<h1>Créer une Grille de Mots Croisés</h1>

<!-- Formulaire pour nom et difficulté -->
<form id="grid-form">
    <label for="grid-name">Nom de la grille :</label>
    <input type="text" id="grid-name" placeholder="Nom de la grille" required>
    <label for="difficulty">Niveau de difficulté :</label>
    <select id="difficulty" required>
        <option value="facile">Facile</option>
        <option value="moyen">Moyen</option>
        <option value="difficile">Difficile</option>
    </select><br><br>
    <label for="rows">Nombre de lignes :</label>
    <input type="number" id="rows" min="1" required placeholder="Nombre de lignes">
    <label for="columns">Nombre de colonnes :</label>
    <input type="number" id="columns" min="1" required placeholder="Nombre de colonnes">
    <button type="submit">Créer la grille</button>
</form>

<h2>Grille</h2>
<table id="grid-table"></table>

<!-- Formulaire pour ajouter une question -->
<h3>Ajouter une Question et Réponse</h3>
<form id="question-form" style="display: none;">
    <label for="question">Question (Indice) :</label>
    <input type="text" id="question" placeholder="Entrez une question" required><br><br>
    <label for="answer">Réponse :</label>
    <input type="text" id="answer" placeholder="Entrez la réponse" required><br><br>
    <button type="button" id="add-question">Ajouter</button>
</form>

<script>
    const gridForm = document.getElementById('grid-form');
    const gridTable = document.getElementById('grid-table');
    const questionForm = document.getElementById('question-form');
    const addQuestionButton = document.getElementById('add-question');
    let selectedCells = [];
    const questions = [];

    gridForm.addEventListener('submit', (e) => {
        e.preventDefault();

        const gridName = document.getElementById('grid-name').value.trim();
        const difficulty = document.getElementById('difficulty').value;
        const rows = parseInt(document.getElementById('rows').value);
        const columns = parseInt(document.getElementById('columns').value);

        if (!gridName || !difficulty || !rows || !columns || rows <= 0 || columns <= 0) {
            alert('Veuillez remplir tous les champs correctement.');
            return;
        }

        // Réinitialiser la table avant de générer une nouvelle grille
        gridTable.innerHTML = '';
        selectedCells = [];
        questionForm.style.display = 'none';

        // Génération de la grille
        for (let i = 0; i < rows; i++) {
            const row = document.createElement('tr');
            for (let j = 0; j < columns; j++) {
                const cell = document.createElement('td');
                cell.dataset.row = i;
                cell.dataset.col = j;

                // Ajouter les événements pour les cellules
                cell.addEventListener('click', () => {
                    if (cell.classList.contains('black')) return;

                    if (cell.classList.contains('selected')) {
                        cell.classList.remove('selected');
                        selectedCells = selectedCells.filter(c => c !== cell);
                    } else {
                        cell.classList.add('selected');
                        selectedCells.push(cell);
                    }

                    questionForm.style.display = selectedCells.length > 0 ? 'block' : 'none';
                });

                cell.addEventListener('dblclick', () => {
                    cell.classList.toggle('black');
                    cell.textContent = cell.classList.contains('black') ? '' : cell.textContent;
                });

                row.appendChild(cell);
            }
            gridTable.appendChild(row);
        }
    });

    // Gestion de l'ajout des questions et réponses
    addQuestionButton.addEventListener('click', () => {
        const questionText = document.getElementById('question').value.trim();
        const answerText = document.getElementById('answer').value.trim();

        if (!questionText || !answerText) {
            alert('Veuillez remplir la question et la réponse.');
            return;
        }

        if (answerText.length !== selectedCells.length) {
            alert('La longueur de la réponse doit correspondre au nombre de cases sélectionnées.');
            return;
        }

        let conflict = false;
        selectedCells.forEach((cell, index) => {
            if (cell.textContent && cell.textContent !== answerText[index]) {
                conflict = true;
            }
        });

        if (conflict) {
            alert('Conflit détecté avec une autre réponse.');
            return;
        }

        // Appliquer la réponse et verrouiller les cases
        selectedCells.forEach((cell, index) => {
            cell.textContent = answerText[index];
            cell.classList.remove('selected');
        });

        questions.push({
            question: questionText,
            answer: answerText,
            cells: selectedCells.map(cell => ({
                row: cell.dataset.row,
                col: cell.dataset.col
            }))
        });

        console.log('Questions enregistrées :', questions);

        // Réinitialiser les champs
        selectedCells = [];
        questionForm.style.display = 'none';
        document.getElementById('question').value = '';
        document.getElementById('answer').value = '';
    });
</script>
</body>
</html>
