%% getHint.m
% ارائه راهنمایی به کاربر - پر کردن یک خانه خالی
%
% ورودی:
%   board    - جدول 9×9 فعلی کاربر
%   solution - جدول 9×9 راه‌حل صحیح
%
% خروجی:
%   hintRow - ردیف خانه راهنمایی ([] اگر خانه خالی وجود نداشته باشد)
%   hintCol - ستون خانه راهنمایی
%   hintVal - مقدار صحیح

function [hintRow, hintCol, hintVal] = getHint(board, solution)
    hintRow = [];
    hintCol = [];
    hintVal = [];
    
    % پیدا کردن تمام خانه‌های خالی یا اشتباه
    emptyCells = [];
    for r = 1:9
        for c = 1:9
            if board(r, c) == 0 || board(r, c) ~= solution(r, c)
                emptyCells = [emptyCells; r, c];
            end
        end
    end
    
    if isempty(emptyCells)
        return;  % هیچ خانه خالی‌ای وجود ندارد
    end
    
    % انتخاب تصادفی یک خانه
    idx = randi(size(emptyCells, 1));
    hintRow = emptyCells(idx, 1);
    hintCol = emptyCells(idx, 2);
    hintVal = solution(hintRow, hintCol);
end
