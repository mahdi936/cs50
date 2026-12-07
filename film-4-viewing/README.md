# فیلم ۴ · Viewing

مثال‌ها از ساخت View برای خوانایی پرس‌وجو شروع می‌شوند و به حذف نرم با Trigger روی View می‌رسند. [صفحهٔ جلسه](https://cs50.harvard.edu/sql/2023/weeks/4/) · [یادداشت رسمی](https://cs50.harvard.edu/sql/2023/notes/4/)

| زمان | نمونه | دیتابیس |
| --- | --- | --- |
| [۶:۱۸](https://www.youtube.com/watch?v=jZwGVuA8PMI&t=378s) | [ساده‌سازی پرس‌وجو](video-code/simplifying.sql) | `longlist.db` |
| [۲۰:۱۷](https://www.youtube.com/watch?v=jZwGVuA8PMI&t=1217s) | [مرتب‌سازی نتیجهٔ View با ORDER BY](video-code/simplifying.sql) | `longlist.db` |
| [۲۱:۱۵](https://www.youtube.com/watch?v=jZwGVuA8PMI&t=1275s) | [View برای تجمیع امتیازها](video-code/aggregating.sql) | `longlist.db` |
| [۲۲:۲۵](https://www.youtube.com/watch?v=jZwGVuA8PMI&t=1345s) | [شمارش تعداد امتیازها کنار میانگین](exercises/in-class/ratings-with-count.sql) | `longlist.db` |
| [۲۴:۱۷](https://www.youtube.com/watch?v=jZwGVuA8PMI&t=1457s) | [دیدن ساختار ratings پیش از GROUP BY](video-code/aggregating.sql) | `longlist.db` |
| [۳۲:۰۹](https://www.youtube.com/watch?v=jZwGVuA8PMI&t=1929s) | [تغییر نتیجهٔ نما بعد از ثبت امتیاز در جدول اصلی](exercises/in-class/refresh-ratings-view.sql) | `longlist.db` |
| [۳۲:۵۸](https://www.youtube.com/watch?v=jZwGVuA8PMI&t=1978s) | [View موقت و عمر اتصال](video-code/temporary-views.sql) | `longlist.db` |
| [۳۸:۴۹](https://www.youtube.com/watch?v=jZwGVuA8PMI&t=2329s) | [حذف View دائمی و بازنویسی آن با CTE](video-code/cte.sql) | `longlist.db` |
| [۴۴:۲۸](https://www.youtube.com/watch?v=jZwGVuA8PMI&t=2668s) و [۵۰:۰۰](https://www.youtube.com/watch?v=jZwGVuA8PMI&t=3000s) | [View جداگانه برای هر سال، فیلتر سال و اثر تغییر جدول روی View](video-code/partitioning.sql) | `longlist.db` |
| [۵۲:۲۱](https://www.youtube.com/watch?v=jZwGVuA8PMI&t=3141s) | [رد شدن UPDATE مستقیم روی View](video-code/update-year-view.sql) | `longlist.db` |
| [۵۳:۱۰](https://www.youtube.com/watch?v=jZwGVuA8PMI&t=3190s) | [نمای تحلیلی با اطلاعات کمتر](video-code/securing.sql) | `:memory:` |
| [۱:۰۰:۲۲](https://www.youtube.com/watch?v=jZwGVuA8PMI&t=3622s) | [حذف نرم و INSTEAD OF](video-code/soft_delete.sql) | `mfa.db` |
| [۱:۰۷:۵۸](https://www.youtube.com/watch?v=jZwGVuA8PMI&t=4078s) | [رد شدن DELETE روی View وقتی Trigger وجود ندارد](video-code/delete-view-without-trigger.sql) | `mfa.db` |

از `video-code` و روی کپی دیتابیس‌ها اجرا کن.

```powershell
Copy-Item longlist.db longlist-demo.db
sqlite3 -bail longlist-demo.db ".read simplifying.sql" ".read aggregating.sql" ".read ../exercises/in-class/refresh-ratings-view.sql" ".read temporary-views.sql"
sqlite3 -readonly longlist-demo.db 'SELECT * FROM average_ratings_by_year;'
sqlite3 -bail longlist-demo.db ".read cte.sql" ".read partitioning.sql"
sqlite3 longlist-demo.db ".read update-year-view.sql"
sqlite3 -bail ':memory:' ".read securing.sql"
```

فرمان اول SQLite، تغییر امتیاز کتاب را در View و سپس میانگین هر سال را در View موقت نشان می‌دهد. خط دوم SQLite یک اتصال تازه باز می‌کند و انتظار می‌رود برای آن View پیام `no such table` بدهد. فرمان سوم ابتدا View دائمی امتیازها را حذف می‌کند، فرمول را در CTE اجرا می‌کند و سراغ مثال سال‌ها می‌رود. تلاش برای به‌روزرسانی مستقیم View سال ۲۰۲۱ هم عمداً با خطای SQLite روبه‌رو می‌شود. [مستند View در SQLite](https://www.sqlite.org/lang_createview.html)

در نمونهٔ درج امتیاز، میانگین کتاب `I Live in the Slums` از ۳٫۲۹ به ۳٫۳۱ رسید و بعد از `ROLLBACK` به ۳٫۲۹ برگشت.

View در SQLite شکل دادهٔ خروجی را کنترل می‌کند. اعمال مجوز برای کاربر جداگانه در [جلسهٔ ۶](../film-6-scaling/README.md) با MySQL آمده است.

## تمرین‌ها

- [Census Taker](exercises/census/README.md) شامل چهار View مستقل برای ردیف‌های روستایی، جمع کل، جمع هر بخش و بخش‌های پرجمعیت است.
- [The Private Eye](exercises/private/README.md) برای ساخت View به نام `message` با برش متن و ترتیب رمز.
- [Bed and Breakfast](exercises/bnb/README.md) شامل پنج View مستقل برای فهرست اقامتگاه‌ها، ظرفیت، تاریخ در دسترس، تعداد بررسی‌ها و ظرفیت خالی ژوئن است.

نمای `june_vacancies` مطابق صورت‌مسئله هر ۳٬۹۷۳ اقامتگاه را نگه می‌دارد. شرط `days_vacant > 0` روی نمای دیتاست دوره ۱٬۸۹۵ اقامتگاه برمی‌گرداند. در دیتاست کوچک آزمون، از پنج اقامتگاه دو مورد روز آزاد دارند و سه مورد مقدار صفر دارند. آزمون رسمی برای تعداد کل ردیف‌های نما مقدار ثابت ۲ را انتظار دارد. [آزمون رسمی Bed and Breakfast](https://github.com/cs50/problems/blob/14fa0f0307857971ba10df542acae057cc64ba36/bnb/__init__.py)

نمونهٔ اجرا از `exercises/bnb`.

```powershell
Copy-Item bnb.db bnb-demo.db
sqlite3 bnb-demo.db ".read one_bedrooms.sql" "SELECT COUNT(*) FROM one_bedrooms;"
```

### تمرین داخل ویدیو

[میانگین و تعداد امتیازها](exercises/in-class/ratings-with-count.sql) پیشنهاد کلاس را روی جدول اصلی اجرا می‌کند و کتاب‌ها را از بیشترین تعداد امتیاز مرتب می‌کند. از `video-code` با `sqlite3 -readonly longlist.db ".read ../exercises/in-class/ratings-with-count.sql"` اجرا کن. [پیشنهاد در ۲۲:۲۵](https://www.youtube.com/watch?v=jZwGVuA8PMI&t=1345s)

[ثبت اثر تازه و تغییر تاریخ از طریق View](exercises/in-class/modify-collection-through-view.sql) یک اثر آزمایشی را ثبت می‌کند و در همان تراکنش، تاریخ اثر قبلی را موقتاً تغییر می‌دهد. `ROLLBACK` هم تغییر داده و هم Trigger موقت تمرین را برمی‌گرداند تا بتوانی همان فایل را دوباره اجرا کنی. [طرح تکلیف در ۱:۲۲:۰۵](https://www.youtube.com/watch?v=jZwGVuA8PMI&t=4925s)

از `video-code` روی کپی تازه اجرا کن. کد ویدیو ابتدا اثر قبلی را حذف نرم و دوباره فعال می‌کند. در فرمان آخر، Trigger در یک تراکنش موقت برداشته می‌شود تا خطای حذف مستقیم بازسازی شود. `ROLLBACK` همان Trigger را بازمی‌گرداند.

```powershell
Copy-Item mfa.db mfa-demo.db
sqlite3 -bail mfa-demo.db ".read soft_delete.sql" ".read ../exercises/in-class/modify-collection-through-view.sql"
sqlite3 mfa-demo.db ".read delete-view-without-trigger.sql"
```

برای ثبت اثر تازه، قید `NOT NULL` جدول اصلی همچنان روی شمارهٔ دسترسی اثر اعمال می‌شود. درج `NULL` از مسیر View خطا می‌دهد.
