%% main.m
% نقطه ورودی اصلی پروژه سودوکو
% Sudoku Game - Main Entry Point
% 
% نحوه اجرا: در MATLAB دستور "main" را تایپ کنید
% Usage: Type "main" in MATLAB Command Window

function main()
    % اضافه کردن تمام پوشه‌های پروژه به مسیر MATLAB
    projectRoot = fileparts(mfilename('fullpath'));
    addpath(genpath(projectRoot));
    
    % نمایش پنجره اصلی (انتخاب سطح بازی)
    showMainMenu();
end
