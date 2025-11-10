document.addEventListener('DOMContentLoaded', () => {
    const createGridButton = document.getElementById('create-grid');
    const saveGridButton = document.getElementById('save-grid');
    const gridContainer = document.getElementById('grid-container');
    const errorMessage = document.getElementById('error-message');

    // Event listener for "Créer la grille"
    createGridButton.addEventListener('click', () => {
        // Clear previous grid and error messages
        gridContainer.innerHTML = '';
        errorMessage.textContent = '';

        const rows = parseInt(document.getElementById('rows').value);
        const columns = parseInt(document.getElementById('columns').value);
        const gridName = document.getElementById('grid-name').value;

        // Input validation
        if (!gridName || isNaN(rows) || isNaN(columns) || rows <= 0 || columns <= 0) {
            errorMessage.textContent = 'Veuillez entrer un nom valide et des dimensions correctes.';
            return;
        }

        // Create the grid
        gridContainer.style.gridTemplateRows = `repeat(${rows}, 1fr)`;
        gridContainer.style.gridTemplateColumns = `repeat(${columns}, 1fr)`;

        for (let i = 0; i < rows * columns; i++) {
            const cell = document.createElement('div');
            cell.classList.add('grid-item');

            // Toggle cell to black on double-click
            cell.addEventListener('dblclick', () => {
                cell.classList.toggle('black');
            });

            gridContainer.appendChild(cell);
        }
    });

    // Event listener for "Enregistrer la grille"
    saveGridButton.addEventListener('click', () => {
        const gridItems = Array.from(document.querySelectorAll('.grid-item'));
        const gridState = gridItems.map(cell => cell.classList.contains('black') ? 1 : 0);

        console.log('Grid Saved:', gridState);
        alert('Grille enregistrée avec succès!');
    });
});
