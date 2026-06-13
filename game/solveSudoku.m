%% solveSudoku.m
% حل جدول سودوکو با الگوریتم Backtracking
%
% ورودی:
%   puzzle - جدول 9×9 (0 = خانه خالی)
%
% خروجی:
%   solution - جدول حل‌شده (یا [] در صورت عدم وجود راه‌حل)
%   solved   - true اگر راه‌حل پیدا شد

function [solution, solved] = solveSudoku(puzzle)
    solution = puzzle;
    [solution, solved] = backtrack(solution);
    if ~solved
        solution = [];
    end
end

%% ---- توابع کمکی ----

function [board, success] = backtrack(board)
    success = false;
    emptyCell = findEmpty(board);
    
    if isempty(emptyCell)
        success = true;
        return;
    end
    
    r = emptyCell(1);
    c = emptyCell(2);
    
    for num = 1:9
        if isValidMove(board, r, c, num)
            board(r, c) = num;
            [board, success] = backtrack(board);
            if success
                return;
            end
            board(r, c) = 0;
        end
    end
end

function cell = findEmpty(board)
    cell = [];
    for r = 1:9
        for c = 1:9
            if board(r, c) == 0
                cell = [r, c];
                return;
            end
        end
    end
end

function valid = isValidMove(board, row, col, num)
    if any(board(row, :) == num)
        valid = false; return;
    end
    if any(board(:, col) == num)
        valid = false; return;
    end
    br = floor((row-1)/3)*3 + 1;
    bc = floor((col-1)/3)*3 + 1;
    if any(any(board(br:br+2, bc:bc+2) == num))
        valid = false; return;
    end
    valid = true;
end
