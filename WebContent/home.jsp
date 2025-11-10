<!DOCTYPE html>
<%@page import="Modele.user" %>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Accueil - Profil Utilisateur</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/tailwindcss@2.2.19/dist/tailwind.min.css">
    <style>
        .grid-cell {
            width: 40px;
            height: 40px;
            text-align: center;
            border: 1px solid #ccc;
        }

        .grid-cell input {
            width: 100%;
            height: 100%;
            text-align: center;
            border: none;
            outline: none;
        }

        /* Couleur pour la case correcte */
        .correct {
            background-color: lightgreen;
        }
    </style>
</head>
<%user a = (user) session.getAttribute("a");%>
<body class="bg-gray-100">
<div class="container mx-auto mt-10">
    <!-- Profil utilisateur -->
    <div class="bg-white p-6 rounded shadow-md">
        <h1 class="text-2xl font-bold mb-4">Profil Utilisateur</h1>

        <!-- Photo de l'utilisateur -->
        <div class="mb-6 flex items-center">
            <img id="user-photo" src="data:image/jpg;base64,${a.base64Image}" alt="Photo de profil"
                 class="w-24 h-24 rounded-full border mr-4">
            <form id="photo-form" enctype="multipart/form-data" method="POST" action="/update-photo">
                <input type="file" name="photo" accept="image/*" class="mb-2">
                <button type="submit" class="px-4 py-2 bg-blue-500 text-white rounded">Changer la photo</button>
            </form>
        </div>

        <!-- Informations utilisateur -->
        <form id="user-info-form" method="POST" action="/update-info">
            <div class="mb-4">
                <label for="nom" class="block text-sm font-medium">Nom :</label>
                <input type="text" id="nom" name="nom" class="w-full p-2 border rounded" value="<%=a.getNom() %>">
            </div>
            <div class="mb-4">
                <label for="prenom" class="block text-sm font-medium">Pr�nom :</label>
                <input type="text" id="prenom" name="prenom" class="w-full p-2 border rounded"
                       value="<%=a.getPrenom() %>">
            </div>
            <div class="mb-4">
                <label for="email" class="block text-sm font-medium">Email :</label>
                <input type="email" id="email" name="email" class="w-full p-2 border rounded" value="<%=a.getNom() %>">
            </div>
            <button type="submit" class="px-4 py-2 bg-green-500 text-white rounded">Mettre � jour</button>
        </form>
    </div>

    <!-- Grille de mots crois�s -->
    <div class="bg-white p-6 rounded shadow-md mt-10">
        <h2 class="text-2xl font-bold mb-4">Grille de mots crois�s</h2>
        <div id="grid" class="grid grid-cols-10 gap-1">
            <!-- Grille g�n�r�e dynamiquement -->
        </div>
        <button id="check-solution" class="mt-4 px-4 py-2 bg-blue-500 text-white rounded">V�rifier la solution</button>
    </div>
</div>

<script>
    // G�n�rer la grille de mots crois�s
    const gridContainer = document.getElementById('grid');
    const rows = 10;
    const cols = 10;
    const solution = [
        ['H', 'E', 'L', 'L', 'O', '', '', '', '', ''],
        ['E', '', '', '', '', '', '', '', '', ''],
        ['L', '', '', '', '', '', '', '', '', ''],
        ['L', '', '', '', '', '', '', '', '', ''],
        ['O', '', '', '', '', '', '', '', '', ''],
        ['', '', '', '', '', '', '', '', '', ''],
        ['', '', '', '', '', '', '', '', '', ''],
        ['', '', '', '', '', '', '', '', '', ''],
        ['', '', '', '', '', '', '', '', '', ''],
        ['', '', '', '', '', '', '', '', '', '']
    ];

    for (let i = 0; i < rows; i++) {
        for (let j = 0; j < cols; j++) {
            const cell = document.createElement('div');
            cell.className = 'grid-cell';
            const input = document.createElement('input');
            input.type = 'text';
            input.maxLength = 1;
            if (solution[i][j]) {
                input.dataset.solution = solution[i][j];
                input.classList.add('correct');  // Allume la case (met en vert)
            } else {
                input.disabled = true;
            }
            cell.appendChild(input);
            gridContainer.appendChild(cell);

            // Ajouter l'�v�nement pour d�placer automatiquement le curseur
            input.addEventListener('input', () => {
                if (input.value.length === 1) {
                    // Trouver le prochain champ de texte disponible
                    let nextInput = null;
                    if (j + 1 < cols) {
                        nextInput = gridContainer.children[i * cols + j + 1].querySelector('input');
                    } else if (i + 1 < rows) {
                        nextInput = gridContainer.children[(i + 1) * cols].querySelector('input');
                    }
                    if (nextInput) {
                        nextInput.focus(); // D�placer le focus vers la prochaine case
                    }
                }
            });
        }
    }

    // V�rification de la solution
    document.getElementById('check-solution').addEventListener('click', () => {
        const inputs = document.querySelectorAll('.grid-cell input');
        let correct = true;
        inputs.forEach(input => {
            if (input.dataset.solution && input.value.toUpperCase() !== input.dataset.solution) {
                correct = false;
                input.style.backgroundColor = 'red';
            } else if (input.dataset.solution) {
                input.style.backgroundColor = 'lightgreen'; // Colorier en vert
            }
        });

        if (correct) {
            alert('F�licitations ! Vous avez compl�t� la grille.');
        } else {
            alert('Quelques erreurs, essayez encore.');
        }
    });
</script>
</body>
</html>
