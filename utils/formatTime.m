%% formatTime.m
% تبدیل ثانیه به فرمت MM:SS
function str = formatTime(totalSeconds)
    totalSeconds = floor(totalSeconds);
    minutes = floor(totalSeconds / 60);
    seconds = mod(totalSeconds, 60);
    str = sprintf('%02d:%02d', minutes, seconds);
end
