document.addEventListener('DOMContentLoaded', () => {
    const columns = document.querySelectorAll('.column');
    const statusName = document.getElementById('current-player-name');
    const statusToken = document.getElementById('current-token');
    const resetBtn = document.getElementById('reset-btn');
    const playAgainBtn = document.getElementById('play-again-btn');
    const overlay = document.getElementById('game-over-overlay');
    const winnerText = document.getElementById('winner-text');

    // 初始化：如果 session 已有資料，前端可能需要同步（簡單起見，我們先假設首頁渲染的是空的）
    // 但為了讓體驗更好，我們可以實作一個同步函式
    const updateUI = (data) => {
        // 更新棋盤
        data.grid.forEach((column, colIdx) => {
            column.forEach((token, rowIdx) => {
                const cell = document.getElementById(`cell-${colIdx}-${rowIdx}`);
                if (token === '🔴') {
                    cell.classList.add('red');
                } else if (token === '🟡') {
                    cell.classList.add('yellow');
                }
            });
        });

        // 更新狀態文字
        statusName.textContent = data.current_player;
        statusToken.textContent = data.current_token;

        // 檢查勝負
        if (data.game_over) {
            overlay.classList.add('active');
            if (data.winner) {
                winnerText.textContent = `恭喜！${data.winner} 獲勝了！`;
            } else if (data.is_draw) {
                winnerText.textContent = "棋盤已滿，平局！";
            }
        }
    };

    const handleDrop = (colIdx) => {
        const formData = new FormData();
        formData.append('col', colIdx);

        fetch('/drop', {
            method: 'POST',
            body: formData
        })
        .then(response => {
            if (!response.ok) {
                return response.json().then(err => { throw new Error(err.error); });
            }
            return response.json();
        })
        .then(data => {
            updateUI(data);
        })
        .catch(error => {
            alert(error.message);
        });
    };

    const handleReset = () => {
        fetch('/reset', { method: 'POST' })
        .then(() => {
            window.location.reload();
        });
    };

    columns.forEach(col => {
        col.addEventListener('click', () => {
            const colIdx = col.getAttribute('data-col');
            handleDrop(colIdx);
        });
    });

    resetBtn.addEventListener('click', handleReset);
    playAgainBtn.addEventListener('click', handleReset);
});
