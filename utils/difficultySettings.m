%% difficultySettings.m
% تنظیمات مربوط به سطوح دشواری بازی
%
% ورودی:
%   difficulty - نام سطح: 'Easy' | 'Medium' | 'Hard'
%
% خروجی:
%   settings - ساختار حاوی تنظیمات

function settings = difficultySettings(difficulty)
    switch difficulty
        case 'Easy'
            settings.name        = 'Easy';
            settings.nameFa      = 'آسان';
            settings.cluesToRemove = 30;
            settings.maxErrors   = 10;
            settings.color       = [0.2, 0.7, 0.3];   % سبز
            
        case 'Medium'
            settings.name        = 'Medium';
            settings.nameFa      = 'متوسط';
            settings.cluesToRemove = 45;
            settings.maxErrors   = 7;
            settings.color       = [0.9, 0.6, 0.1];   % نارنجی
            
        case 'Hard'
            settings.name        = 'Hard';
            settings.nameFa      = 'سخت';
            settings.cluesToRemove = 55;
            settings.maxErrors   = 5;
            settings.color       = [0.85, 0.2, 0.2];  % قرمز
            
        otherwise
            error('difficultySettings: سطح دشواری نامعتبر: %s', difficulty);
    end
end
