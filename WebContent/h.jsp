<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Jeux de Mots Crois�s</title>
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
            text-align: center;
            background: #fff;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.2);
        }

        .profile {
            display: flex;
            align-items: center;
            margin-bottom: 20px;
        }

        .profile img {
            width: 50px;
            height: 50px;
            border-radius: 50%;
            margin-right: 10px;
        }

        .grid {
            display: grid;
            grid-template-columns: repeat(10, 40px);
            gap: 2px;
            justify-content: center;
            margin-top: 20px;
        }

        .grid-cell {
            width: 40px;
            height: 40px;
            text-align: center;
            border: 1px solid #ccc;
            position: relative;
        }

        .grid-cell input {
            width: 100%;
            height: 100%;
            text-align: center;
            border: none;
            outline: none;
            font-size: 18px;
            text-transform: uppercase;
        }

        .grid-cell.highlight {
            background-color: #ffeeba;
        }

        .grid-cell.correct {
            background-color: #d4edda;
        }

        .grid-cell.incorrect {
            background-color: #f8d7da;
        }

        .hint {
            margin-top: 15px;
            font-size: 18px;
            font-style: italic;
        }
    </style>
</head>
<body>
<div class="container">
    <div class="profile">
        <img id="user-photo" src="data:image/jpg;base64,${a.base64Image}" alt="Photo de profil">
        <div id="user-name">${a.getNom()} ${a.getPrenom()}</div>
    </div>
    <h1>Jeux de Mots Crois�s</h1>
    <div id="hint" class="hint">Cliquez sur une cellule pour afficher l'indice.</div>
    <div id="grid" class="grid"></div>
    <button id="check-solution"
            style="margin-top: 20px; padding: 10px 20px; background-color: #007bff; color: white; border: none; border-radius: 5px;">
        V�rifier la solution
    </button>
</div>

<script>
    const gridContainer = document.getElementById('grid');
    const hintContainer = document.getElementById('hint');
    const rows = 10;
    const cols = 10;

    // Example crossword puzzle data
    const crossword = [
        {word: 'HELLO', row: 0, col: 0, direction: 'horizontal', hint: "Un salut en anglais."},
        {word: 'WORLD', row: 0, col: 5, direction: 'vertical', hint: "Plan�te o� nous vivons."},
        {word: 'MINO', row: 1, col: 8, direction: 'vertical', hint: "NOM DE AMINE."},
    ];

    const solutionGrid = Array.from({length: rows}, () => Array(cols).fill(null));

    // Fill grid with crossword data
    crossword.forEach(({word, row, col, direction}) => {
        for (let i = 0; i < word.length; i++) {
            const r = row + (direction === 'vertical' ? i : 0);
            const c = col + (direction === 'horizontal' ? i : 0);
            solutionGrid[r][c] = word[i];
        }
    });

    // Generate grid UI
    for (let i = 0; i < rows; i++) {
        for (let j = 0; j < cols; j++) {
            const cell = document.createElement('div');
            cell.className = 'grid-cell';

            const input = document.createElement('input');
            input.type = 'text';
            input.maxLength = 1;
            input.dataset.row = i;
            input.dataset.col = j;

            if (solutionGrid[i][j]) {
                input.dataset.solution = solutionGrid[i][j];
            } else {
                input.disabled = true;
            }

            input.addEventListener('focus', handleFocus);
            input.addEventListener('input', handleInput);
            cell.appendChild(input);
            gridContainer.appendChild(cell);
        }
    }

    // Highlight word on focus and show hint
    function handleFocus(event) {
        const {row, col} = event.target.dataset;
        const activeRow = parseInt(row);
        const activeCol = parseInt(col);

        document.querySelectorAll('.grid-cell').forEach(cell => cell.classList.remove('highlight'));

        let matchedWord = null;

        crossword.forEach(({word, row, col, direction, hint}) => {
            const startRow = parseInt(row);
            const startCol = parseInt(col);
            const endRow = direction === 'vertical' ? startRow + word.length - 1 : startRow;
            const endCol = direction === 'horizontal' ? startCol + word.length - 1 : startCol;

            if (
                (direction === 'horizontal' && activeRow === startRow && activeCol >= startCol && activeCol <= endCol) ||
                (direction === 'vertical' && activeCol === startCol && activeRow >= startRow && activeRow <= endRow)
            ) {
                matchedWord = {word, direction, row: startRow, col: startCol, hint};
            }
        });

        if (matchedWord) {
            const {row, col, direction, word, hint} = matchedWord;
            hintContainer.textContent = hint;

            for (let i = 0; i < word.length; i++) {
                const r = row + (direction === 'vertical' ? i : 0);
                const c = col + (direction === 'horizontal' ? i : 0);
                const cell = document.querySelector(`.grid-cell input[data-row="${r}"][data-col="${c}"]`).parentElement;
                cell.classList.add('highlight');
            }
        }
    }

    // Move focus to the next cell automatically and highlight the next cell in the word
    function handleInput(event) {
        const input = event.target;
        const {row, col} = input.dataset;
        const nextRow = parseInt(row);
        const nextCol = parseInt(col) + 1;

        if (input.value && nextCol < cols) {
            const nextInput = document.querySelector(`.grid-cell input[data-row="${nextRow}"][data-col="${nextCol}"]`);
            if (nextInput && !nextInput.disabled) {
                nextInput.focus();
                highlightNextWordCells(nextRow, nextCol);
            }
        }
    }

    // Highlight the next word cells
    function highlightNextWordCells(row, col) {
        document.querySelectorAll('.grid-cell').forEach(cell => cell.classList.remove('highlight'));

        crossword.forEach(({word, row: startRow, col: startCol, direction}) => {
            const endRow = direction === 'vertical' ? startRow + word.length - 1 : startRow;
            const endCol = direction === 'horizontal' ? startCol + word.length - 1 : startCol;

            if (
                (direction === 'horizontal' && row === startRow && col >= startCol && col <= endCol) ||
                (direction === 'vertical' && col === startCol && row >= startRow && row <= endRow)
            ) {
                for (let i = 0; i < word.length; i++) {
                    const r = startRow + (direction === 'vertical' ? i : 0);
                    const c = startCol + (direction === 'horizontal' ? i : 0);
                    const cell = document.querySelector(`.grid-cell input[data-row="${r}"][data-col="${c}"]`).parentElement;
                    cell.classList.add('highlight');
                }
            }
        });
    }

    // Validate solution
    document.getElementById('check-solution').addEventListener('click', () => {
        let allCorrect = true;
        document.querySelectorAll('.grid-cell input').forEach(input => {
            if (input.dataset.solution) {
                if (input.value.toUpperCase() === input.dataset.solution) {
                    input.parentElement.classList.add('correct');
                    input.parentElement.classList.remove('incorrect');
                } else {
                    input.parentElement.classList.add('incorrect');
                    input.parentElement.classList.remove('correct');
                    allCorrect = false;
                }
            }
        });

        alert(allCorrect ? 'F�licitations ! Vous avez termin� correctement.' : 'Il y a des erreurs, r�essayez.');
    });
</script>
</body>
</html>
