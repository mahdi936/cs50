# Meteorite Cleaning

فایل `meteorites.csv` را وارد SQLite کن و از دادهٔ خام، جدول `meteorites` را بساز. [صورت تمرین رسمی](https://cs50.harvard.edu/sql/2023/psets/3/meteorites/)

1. در جدول نهایی فقط `id`، `name`، `class`، `mass`، `discovery`، `year`، `lat` و `long` را نگه دار.
2. مقدارهای خالی را به `NULL` تبدیل کن و جرم و مختصات را تا دو رقم اعشار گرد کن.
3. ردیف‌های دارای نوع `Relict` را کنار بگذار.
4. شناسه‌ها را از یک و به ترتیب سال، سپس نام، دوباره بساز. قدیمی‌ترین سال معلوم ابتدا قرار می‌گیرد.

[import.sql](import.sql) مراحل ورود، تبدیل و ساخت جدول را اجرا می‌کند. برای گردکردن، دو رقم اول اعشار و رقم سوم مستقیم از متن CSV خوانده می‌شوند. مقدارهای دقیقاً نیمه از صفر دور می‌شوند، برای مثال `50.775` به `50.78` و `-81.865` به `-81.87` تبدیل می‌شود. مسیر دیتابیس خروجی را برای اجرای بعدی با نام تازه انتخاب کن.

```powershell
sqlite3 -bail meteorites-demo.db ".read import.sql"
sqlite3 -readonly meteorites-demo.db "SELECT id, name, year FROM meteorites ORDER BY id LIMIT 5;"
sqlite3 -readonly meteorites-demo.db "SELECT COUNT(*) AS meteorites, SUM(year IS NULL) AS unknown_year FROM meteorites;"
```

خروجی شامل ۴۵٬۶۴۱ ردیف است. `Nogata` از سال ۸۶۰ شناسهٔ ۱ را دارد و ۲۹۰ ردیف با سال نامعلوم در انتها هستند.
