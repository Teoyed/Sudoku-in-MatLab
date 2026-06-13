%% generatePuzzle.m
% تولید جدول سودوکوی معتبر بر اساس سطح دشواری
%
% ورودی:
%   difficulty - سطح دشواری: 'Easy' | 'Medium' | 'Hard'
%
% خروجی:
%   puzzle    - جدول 9×9 با خانه‌های خالی (0 = خالی)
%   solution  - جدول 9×9 کامل (راه‌حل)

function [puzzle, solution] = generatePuzzle(difficulty)
    switch difficulty
        case 'Easy'
            cluesToRemove = 30;
        case 'Medium'
            cluesToRemove = 45;
        case 'Hard'
            cluesToRemove = 55;
        otherwise
            cluesToRemove = 40;
    end
    
    solution = generateFullBoard();
    puzzle   = createPuzzle(solution, cluesToRemove);
end

%% ---- توابع داخلی ----

function board = generateFullBoard()
    board = zeros(9, 9);
    
    % پر کردن قطر بلوک‌های 3×3 (مستقل از هم)
    for box = 0:2
        nums = randperm(9);
        idx = 1;
        for r = 1:3
            for c = 1:3
                board(box*3 + r, box*3 + c) = nums(idx);
                idx = idx + 1;
            end
        end
    end
    
    % پر کردن بقیه با Backtracking
    [board, ~] = fillRemaining(board);
end

function [board, success] = fillRemaining(board)
    success = false;
    
    % پیدا کردن اولین خانه خالی
    for r = 1:9
        for c = 1:9
            if board(r, c) == 0
                nums = randperm(9);
                for i = 1:9
                    num = nums(i);
                    if isValidPlacement(board, r, c, num)
                        board(r, c) = num;
                        [board, success] = fillRemaining(board);
                        if success
                            return;
                        end
                        board(r, c) = 0;
                    end
                end
                return;  % Backtrack
            end
        end
    end
    success = true;  % جدول کامل شد
end

function valid = isValidPlacement(board, row, col, num)
    if any(board(row, :) == num)
        valid = false; return;
    end
    if any(board(:, col) == num)
        valid = false; return;
    end
    br = floor((row-1)/3)*3 + 1;
    bc = floor((col-1)/3)*3 + 1;
    box = board(br:br+2, bc:bc+2);
    if any(box(:) == num)
        valid = false; return;
    end
    valid = true;
end

function puzzle = createPuzzle(solution, numToRemove)
    puzzle = solution;
    cells = randperm(81, numToRemove);
    for i = 1:length(cells)
        r = floor((cells(i)-1)/9) + 1;
        c = mod(cells(i)-1, 9) + 1;
        puzzle(r, c) = 0;
    end
end
