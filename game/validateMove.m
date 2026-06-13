%% validateMove.m
% اعتبارسنجی حرکت کاربر در جدول سودوکو
%
% ورودی:
%   board  - جدول 9×9 فعلی
%   row    - ردیف انتخاب‌شده (1-9)
%   col    - ستون انتخاب‌شده (1-9)
%   num    - عدد وارد شده توسط کاربر (1-9)
%
% خروجی:
%   isValid   - true اگر حرکت معتبر باشد
%   conflicts - آرایه‌ای از مختصات [r,c] خانه‌های متعارض

function [isValid, conflicts] = validateMove(board, row, col, num)
    conflicts = [];
    isValid = true;
    
    % بررسی محدوده عدد
    if num < 1 || num > 9
        isValid = false;
        return;
    end
    
    % بررسی ردیف
    for c = 1:9
        if c ~= col && board(row, c) == num
            isValid = false;
            conflicts = [conflicts; row, c];
        end
    end
    
    % بررسی ستون
    for r = 1:9
        if r ~= row && board(r, col) == num
            isValid = false;
            conflicts = [conflicts; r, col];
        end
    end
    
    % بررسی بلوک 3×3
    boxRow = floor((row-1)/3)*3 + 1;
    boxCol = floor((col-1)/3)*3 + 1;
    for r = boxRow:boxRow+2
        for c = boxCol:boxCol+2
            if (r ~= row || c ~= col) && board(r, c) == num
                isValid = false;
                conflicts = [conflicts; r, c];
            end
        end
    end
end
