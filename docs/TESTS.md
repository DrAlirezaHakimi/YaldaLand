# گزارش آزمون یلدالند ۴

آزمون‌ها با Chromium 144 در محیط Headless اجرا شدند. محدودیت محیط: پیمایش مستقیم به file:// و میزبان آزمایشی مسدود شد؛ بنابراین فایل HTML با CSS و JS واقعی پروژه و تصاویر داده‌ای در مرورگر بارگذاری شد و LocalStorage برای آزمون ذخیره‌سازی شبیه‌سازی شد. فونت جایگزین محلی استفاده شد؛ اتصال واقعی GitHub Pages و مرورگر گوشی فیزیکی آزموده نشده است. کنترل صدا از نظر تغییر حالت و نبود استثنا آزموده شد، نه شنیدن خروجی صوتی.

- ۶ اندازه نمایشگر افقی (۸۰۰×۶۰۰، ۱۰۲۴×۶۰۰، ۱۲۸۰×۷۲۰، ۱۳۶۶×۷۶۸، ۱۴۴۰×۹۰۰ و ۱۹۲۰×۱۰۸۰): ۱۳ دسته کارت با ۶۰ بازیکن؛ کنترل‌های اصلی و کارت داخل قاب، بدون اسکرول سند.
- موبایل ۳۹۰×۸۴۴: ثبت مهمان و نبود اسکرول افقی؛ پیمایش عمودی عمدی است.
- تصاویر docs از اجرای همین برنامه با داده نمونه تولید شده‌اند. داده‌ها جزو برنامه نیستند.
- ورود موفق به Fullscreen API در محیط آزمون؛ اجازه مرورگر کاربر ممکن است متفاوت باشد.

## خروجی آزمون‌ها
PASS duplicate rejected
PASS bulk registration
PASS fullscreen entered
PASS game starts
PASS wheel selects correct segment
PASS no concurrent actions
PASS cancel skip keeps turn
PASS skip logs and advances
PASS fal & interpretation
PASS new card no immediate repeat
PASS fal logged
PASS group reroll
PASS timer start pause
PASS timer duration
PASS award and advance
PASS edit guests preserves score and current
PASS pending card recovered from stored state
PASS history pagination
PASS champion
PASS audio controls
PASS 800x600 all 13 categories fit: []
PASS 800x600 no page scroll
PASS 1024x600 all 13 categories fit: []
PASS 1024x600 no page scroll
PASS 1280x720 all 13 categories fit: []
PASS 1280x720 no page scroll
PASS 1366x768 all 13 categories fit: []
PASS 1366x768 no page scroll
PASS 1440x900 all 13 categories fit: []
PASS 1440x900 no page scroll
PASS 1920x1080 all 13 categories fit: []
PASS 1920x1080 no page scroll
PASS mobile no horizontal overflow
PASS mobile registration
PASS no browser JS exceptions


### بازآزمون نسخه ۴٫۱
پس از حذف بخش انتشار از راهنمای کاربران و افزودن کپی‌رایت کوچک، آزمون مرورگر دوباره اجرا شد.

```text
PASS duplicate rejected
PASS bulk registration
PASS fullscreen entered
PASS game starts
PASS wheel selects correct segment
PASS no concurrent actions
PASS cancel skip keeps turn
PASS skip logs and advances
PASS fal & interpretation
PASS new card no immediate repeat
PASS fal logged
PASS group reroll
PASS timer start pause
PASS timer duration
PASS award and advance
PASS edit guests preserves score and current
PASS pending card recovered from stored state
PASS history pagination
PASS champion
PASS audio controls
PASS 800x600 all 13 categories fit: []
PASS 800x600 no page scroll
PASS 1024x600 all 13 categories fit: []
PASS 1024x600 no page scroll
PASS 1280x720 all 13 categories fit: []
PASS 1280x720 no page scroll
PASS 1366x768 all 13 categories fit: []
PASS 1366x768 no page scroll
PASS 1440x900 all 13 categories fit: []
PASS 1440x900 no page scroll
PASS 1920x1080 all 13 categories fit: []
PASS 1920x1080 no page scroll
PASS mobile no horizontal overflow
PASS mobile registration
PASS no browser JS exceptions
```

## بسته انتشار ۴٫۲

- آزمون مجدد مرورگر با فونت جایگزین: 35 بررسی موفق.
- بررسی نحوی JavaScript و اسکریپت Bash موفق.
- بنر WebP داخل پکیج است و در لابی، راهنما و README استفاده می‌شود.
- دریافت باینری فونت از منبع رسمی در این محیط به دلیل عدم دسترسی DNS قابل آزمون نبود. نصب واقعی فونت و انتشار GitHub Actions هنوز آزمایش نشده‌اند.
