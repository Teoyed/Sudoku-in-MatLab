%% checkWin.m
% بررسی شرط پیروزی - آیا جدول به‌درستی کامل شده است؟
%
% ورودی:
%   board    - جدول 9×9 فعلی
%   solution - جدول 9×9 راه‌حل صحیح
%
% خروجی:
%   won      - true اگر کاربر برنده شده باشد
%   isComplete - true اگر جدول کامل باشد (بدون خانه خالی)

function [won, isComplete] = checkWin(board, solution)
    % بررسی آیا خانه خالی وجود دارد
    isComplete = ~any(board(:) == 0);
    
    if ~isComplete
        won = false;
        return;
    end
    
    % مقایسه با راه‌حل
    won = isequal(board, solution);
end
