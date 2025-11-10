document.addEventListener('DOMContentLoaded', () => {
    const cells = document.querySelectorAll('.grid-cell');

    cells.forEach(cell => {
        cell.addEventListener('input', () => {
            if (cell.value.length > 1) {
                cell.value = cell.value.charAt(0);
            }
        });
    });
});
