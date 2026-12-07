# فیلم ۵ · Optimizing

مثال‌های ایندکس با دیتاست فیلم‌ها و مثال‌های تراکنش با دیتابیس نمونهٔ بانک اجرا می‌شوند. [صفحهٔ جلسه](https://cs50.harvard.edu/sql/2023/weeks/5/) · [یادداشت رسمی](https://cs50.harvard.edu/sql/2023/notes/5/)

| زمان | فایل |
| --- | --- |
| [۳:۲۹](https://www.youtube.com/watch?v=qa5-mKVSQHQ&t=209s) | [تمرین پیدا کردن فیلم‌های Kristen Bell](exercises/in-class/kristen-bell-films.sql) با رابطهٔ سه جدول |
| [۱۲:۰۰](https://www.youtube.com/watch?v=qa5-mKVSQHQ&t=720s) و [۱۶:۵۹](https://www.youtube.com/watch?v=qa5-mKVSQHQ&t=1019s) | [ایندکس ساده و برنامهٔ اجرا](video-code/indexes/where.sql) |
| [۱۹:۲۶](https://www.youtube.com/watch?v=qa5-mKVSQHQ&t=1166s) | [مقایسهٔ جست‌وجو با کلید اصلی و با عنوان](exercises/in-class/primary-key-plan.sql) |
| [۲۷:۴۷](https://www.youtube.com/watch?v=qa5-mKVSQHQ&t=1667s) | [Covering Index](video-code/indexes/nested.sql) |
| [۳۱:۵۲](https://www.youtube.com/watch?v=qa5-mKVSQHQ&t=1912s) | شرح B-Tree در یادداشت رسمی |
| [۴۹:۱۱](https://www.youtube.com/watch?v=qa5-mKVSQHQ&t=2951s) | [Partial Index](video-code/indexes/partial.sql) |
| [۵۳:۲۹](https://www.youtube.com/watch?v=qa5-mKVSQHQ&t=3209s) | [دیدن تعریف ایندکس‌ها با دستور `.schema`](video-code/indexes/partial.sql) |
| [۵۴:۰۰](https://www.youtube.com/watch?v=qa5-mKVSQHQ&t=3240s) | [VACUUM](video-code/indexes/vacuum.sql) |
| [۱:۰۶:۰۴](https://www.youtube.com/watch?v=qa5-mKVSQHQ&t=3964s) و [۱:۰۸:۲۳](https://www.youtube.com/watch?v=qa5-mKVSQHQ&t=4103s) | [ثبت جداگانهٔ هر دستور](video-code/concurrency/autocommit.sql) و [ثبت انتقال با COMMIT](video-code/concurrency/transactions.sql) |
| [۱:۱۴:۵۴](https://www.youtube.com/watch?v=qa5-mKVSQHQ&t=4494s) | [ROLLBACK صریح بعد از خطای CHECK](video-code/concurrency/rollback.sql) و [نمونهٔ برگشت خودکار](video-code/concurrency/constraint-rollback.sql) |
| [۱:۱۶:۰۷](https://www.youtube.com/watch?v=qa5-mKVSQHQ&t=4567s) و [۱:۲۳:۰۰](https://www.youtube.com/watch?v=qa5-mKVSQHQ&t=4980s) | [انتقال با کنترل هم‌زمانی](video-code/concurrency/transfer.py)، [قفل نوشتن](video-code/concurrency/locks.sql) و [قفل انحصاری](video-code/concurrency/exclusive-lock.sql) |

از `video-code/indexes` اجرا کن. ساخت ایندکس می‌تواند روی دیتاست کامل زمان ببرد.

```powershell
Copy-Item movies.db movie-index-demo.db
sqlite3 -bail movie-index-demo.db ".read where.sql" ".read nested.sql" ".read partial.sql" ".read vacuum.sql"
```

در بخش `VACUUM`، مدرس سه بار اندازهٔ فایل را می‌سنجد. همین سه مرحله در فایل SQL با تعداد صفحه‌ها، اندازهٔ صفحه و تعداد صفحه‌های قابل‌استفادهٔ مجدد نمایش داده می‌شوند. [اندازه‌گیری در ۵۵:۰۶](https://www.youtube.com/watch?v=qa5-mKVSQHQ&t=3306s)

خروجی `.schema` در انتهای `partial.sql` ایندکس‌های `name_index`، `person_index` و `recents` را نشان می‌دهد. بعد از اجرای دستورهای حذف در `vacuum.sql`، خروجی همان دستور حذف تعریف هر سه ایندکس را نشان می‌دهد.

روی دیتابیس دوره، جست‌وجوی Tom Hanks پیش و پس از Covering Index همان ۶۲ عنوان را برگرداند. در مثال Partial Index، برنامهٔ اجرای سال ۲۰۲۳ به `SCAN movies USING COVERING INDEX recents` تغییر کرد و پرس‌وجوی ۱۹۹۸ همچنان جدول را اسکن کرد. بعد از حذف ایندکس‌ها، اندازهٔ فایل در ۱۵۸٬۹۴۹٬۳۷۶ بایت ماند و `VACUUM` آن را به ۱۰۰٬۳۸۸٬۸۶۴ بایت رساند.

جست‌وجوی فیلم‌ها را از همین پوشه روی دیتابیس اصلی و به‌شکل فقط‌خواندنی اجرا کن.

```powershell
sqlite3 -readonly movies.db ".read ../../exercises/in-class/kristen-bell-films.sql"
sqlite3 -readonly movies.db ".read ../../exercises/in-class/primary-key-plan.sql"
```

هر دو پرس‌وجوی `primary-key-plan.sql` فیلم `Cars` را برمی‌گردانند. روی فایل اصلی، شرط شناسه از جست‌وجوی `INTEGER PRIMARY KEY` استفاده می‌کند و شرط عنوان جدول را اسکن می‌کند.

### ثبت و برگشت انتقال

از `video-code/concurrency` اجرا کن. مثال اول پس از هر دستور موجودی را نشان می‌دهد و در انتها داده را به وضعیت اولیه برمی‌گرداند. مثال دوم انتقال ۱۰ واحد از Alice به Bob را ثبت می‌کند. در تلاش دوم موجودی Alice صفر است و خطای `CHECK` عمدی است. پس از `ROLLBACK` موجودی Alice، Bob و Charlie به‌ترتیب ۰، ۳۰ و ۳۰ است.

```powershell
Copy-Item bank.db atomicity-demo.db
sqlite3 -bail atomicity-demo.db ".read autocommit.sql" ".read transactions.sql"
sqlite3 atomicity-demo.db ".read rollback.sql"
```

برای دیدن همان دو اتصال ویدیو، از `bank.db` یک کپی تازه بگیر و آن را در هر دو ترمینال باز کن. در اتصال اول این سه دستور را یکی‌یکی اجرا کن.

```sql
BEGIN TRANSACTION;
UPDATE accounts SET balance = balance + 10 WHERE id = 2;
UPDATE accounts SET balance = balance - 10 WHERE id = 1;
```

در اتصال دوم بعد از هر `UPDATE` دستور `.read observe.sql` را بزن. هر دو بار موجودی‌ها ۱۰، ۲۰ و ۳۰ هستند. در اتصال اول `COMMIT;` را بزن و در اتصال دوم دوباره `.read observe.sql` را اجرا کن. بعد از ثبت، موجودی‌ها ۰، ۳۰ و ۳۰ می‌شوند. [مشاهدهٔ اتصال دوم در ۱:۰۹:۰۸](https://www.youtube.com/watch?v=qa5-mKVSQHQ&t=4148s)

نمونهٔ `UPDATE OR ROLLBACK` با دستور SQLite کل تراکنش را هنگام خطای `CHECK` لغو می‌کند. نمونهٔ Python انتقال را با قفل نوشتن و بررسی موجودی انجام می‌دهد. هر کدام را روی یک کپی تازه اجرا کن.

```powershell
Copy-Item bank.db automatic-rollback-demo.db
sqlite3 automatic-rollback-demo.db ".read constraint-rollback.sql"
Copy-Item bank.db transfer-demo.db
python transfer.py transfer-demo.db
```

### مشاهدهٔ قفل در دو ترمینال

یک کپی از `bank.db` به نام `lock-demo.db` بساز و در هر دو ترمینال با `sqlite3 lock-demo.db` باز کن. برای قفل نوشتن، در اولی `BEGIN IMMEDIATE;` را بزن و باز نگه دار. در دومی `SELECT id, name, balance FROM accounts;` اجرا می‌شود و `BEGIN IMMEDIATE;` تا آزاد شدن قفل با `database is locked` روبه‌رو می‌شود. در اولی `COMMIT;` را بزن و شروع تراکنش و `COMMIT;` را در دومی اجرا کن.

برای قفل انحصاری در ترمینال اول دستورهای زیر را اجرا کن.

```sql
PRAGMA journal_mode = DELETE;
BEGIN EXCLUSIVE;
```

در ترمینال دوم، `SELECT id, name, balance FROM accounts;` را اجرا کن. SQLite در حالت `DELETE` تا آزاد شدن قفل انحصاری خواندن را رد می‌کند. در ترمینال اول `COMMIT;` را اجرا کن و همان `SELECT` را در دومی تکرار کن. [نمایش در ۱:۲۷:۱۹](https://www.youtube.com/watch?v=qa5-mKVSQHQ&t=5239s)

## تمرین your.harvard

`indexes.sql` برای مسیرهای پرتکرار ایندکس اضافه می‌کند. `plans.sql` برنامهٔ اجرای هفت پرس‌وجوی خواندن و چهار دستور نوشتنِ صورت‌مسئله را نشان می‌دهد. دستورهای داخل `EXPLAIN QUERY PLAN` داده‌ای را تغییر نمی‌دهند. درج با مقادیر ثابت جست‌وجویی ندارد و خروجی برنامهٔ اجرای آن خالی است. هر دو فایل کنار `harvard.db` در `exercises/your.harvard` هستند. [صورت تمرین](https://cs50.harvard.edu/sql/2023/psets/5/your.harvard/)

```powershell
Copy-Item harvard.db harvard-demo.db
sqlite3 harvard-demo.db ".read plans.sql"
sqlite3 harvard-demo.db ".read indexes.sql" ".read plans.sql"
```

روی دیتابیس همراه تمرین، مرحله‌های `SCAN` در برنامهٔ اجرا از ۱۴ به صفر رسیدند. اندازهٔ فایل از حدود ۲۵٫۸ به ۷۶٫۰ مگابایت رسید. این خروجی مسیر جست‌وجو و هزینهٔ فضای ایندکس‌ها را نشان می‌دهد.
