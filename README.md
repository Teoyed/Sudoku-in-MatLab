# Sudoku MATLAB Project

## نحوه اجرا
در MATLAB Command Window:
```matlab
cd('path/to/SudokuProject')
main
```

## ساختار پروژه
```
SudokuProject/
├── main.m                        ← نقطه ورود اصلی
├── gui/
│   ├── showMainMenu.m            ← پنجره انتخاب سطح دشواری
│   └── createGUI.m               ← پنجره اصلی بازی (9×9)
├── game/
│   ├── generatePuzzle.m          ← تولید پازل معتبر
│   ├── solveSudoku.m             ← حل‌کننده (Backtracking)
│   ├── validateMove.m            ← اعتبارسنجی حرکت
│   ├── checkWin.m                ← تشخیص پیروزی
│   └── getHint.m                 ← سیستم راهنمایی
└── utils/
    ├── difficultySettings.m      ← تنظیمات سطح دشواری
    └── timerFunctions.m          ← فرمت‌بندی تایمر
```

## امکانات
- سه سطح دشواری: Easy / Medium / Hard
- تایمر زنده
- شمارش خطاها با رنگ‌بندی
- دکمه Hint (راهنمایی)
- دکمه Solve (حل خودکار)
- دکمه Check (بررسی)
- دکمه Restart (شروع مجدد)
- پشتیبانی از کیبورد (حرکت با فلش، ورود عدد، Delete)
