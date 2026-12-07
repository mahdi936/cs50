# فیلم ۲ · Designing

مدل نمونه برای متروی بوستون است. `schema0.sql` تا `schema7.sql` مراحل کامل و مستقل طراحی هستند. هر کدام را روی دیتابیس آزمایشی خالی اجرا کن. این فایل‌ها جدول‌های آزمایشی مراحل قبل را به ترتیب وابستگی بازسازی می‌کنند. [صفحهٔ جلسه](https://cs50.harvard.edu/sql/2023/weeks/2/) · [یادداشت رسمی](https://cs50.harvard.edu/sql/2023/notes/2/)

| زمان | نمونهٔ قابل اجرا |
| --- | --- |
| [۰۲:۰۷](https://www.youtube.com/watch?v=QzRW6bfv3Fo&t=127s) | [داده‌ها و ساختار فهرست تک‌جدولی](video-code/inspect-longlist.sql) |
| [۰۴:۲۶](https://www.youtube.com/watch?v=QzRW6bfv3Fo&t=266s) | [جدول‌های نویسندگان و کتاب‌ها و ساختار نسخهٔ رابطه‌ای](video-code/inspect-relational-longlist.sql) |
| [۰۶:۴۸](https://www.youtube.com/watch?v=QzRW6bfv3Fo&t=408s) | مدل مفهومی MBTA و نرمال‌سازی |
| [۲۰:۲۴](https://www.youtube.com/watch?v=QzRW6bfv3Fo&t=1224s) | [ساخت جدول‌ها](video-code/schema/schema0.sql) |
| [۲۷:۲۵](https://www.youtube.com/watch?v=QzRW6bfv3Fo&t=1645s) | [Affinity](video-code/schema/affinity.sql) و [نوع ستون‌ها](video-code/schema/schema1.sql) |
| [۴۵:۲۷](https://www.youtube.com/watch?v=QzRW6bfv3Fo&t=2727s) | [کلید اصلی و خارجی](video-code/schema/schema2.sql) |
| [۴۸:۲۰](https://www.youtube.com/watch?v=QzRW6bfv3Fo&t=2900s) | [کلید ترکیبی برای زوج مسافر و ایستگاه](video-code/schema/visit-pair-key.sql) |
| [۵۲:۲۵](https://www.youtube.com/watch?v=QzRW6bfv3Fo&t=3145s) | [کلید اصلی مستقل برای هر مراجعه](video-code/schema/visit-id-key.sql) |
| [۵۳:۳۴](https://www.youtube.com/watch?v=QzRW6bfv3Fo&t=3214s) | [UNIQUE و NOT NULL](video-code/schema/schema3.sql)، [مدل کارت](video-code/schema/schema4.sql)، [NOT NULL](video-code/schema/schema5.sql)، [DEFAULT](video-code/schema/schema6.sql) و [CHECK](video-code/schema/schema7.sql) |
| [۱:۰۰:۴۵](https://www.youtube.com/watch?v=QzRW6bfv3Fo&t=3645s) | [توالی ALTER](video-code/alter/sequence.sql)، [پاک‌کردن مدل آزمایشی پیش از بازطراحی](video-code/alter/reset.sql) و مثال‌های جداگانه در `video-code/alter` |

برای مقایسهٔ دو نسخهٔ `longlist.db`، این دستورها را از `video-code` اجرا کن. `.schema` ساختار کل دیتابیس را چاپ می‌کند و `.schema books` ساختار جدول کتاب‌ها را نشان می‌دهد.

```powershell
sqlite3 -bail -readonly ../../film-0-querying/video-code/longlist.db ".mode table" ".read inspect-longlist.sql"
sqlite3 -bail -readonly ../../film-1-relating/video-code/longlist.db ".mode table" ".read inspect-relational-longlist.sql"
```

نمونه‌های طراحی مترو را هم از `video-code` اجرا کن. `mbta-demo.db` باید فایل تازه باشد. توالی ALTER با مدل اولیهٔ جلسه کار می‌کند و مرحلهٔ حذف جدول مسافران را هم دارد.

```powershell
sqlite3 mbta-demo.db ".read schema/schema1.sql" ".read alter/sequence.sql"
sqlite3 mbta-demo.db ".read alter/reset.sql" ".read schema/schema4.sql" ".tables"
sqlite3 ':memory:' ".read schema/affinity.sql"
sqlite3 ':memory:' ".read schema/visit-pair-key.sql"
```

در پاسخ ویدیو به پرسش ستون بدون نوع، مدرس از `NUMERIC` نام می‌برد. در SQLite، ستون بدون نوع اعلام‌شده در جدول عادی affinity از نوع `BLOB` دارد. در نمونهٔ بالا، ورودی متنی `'25.50'` در ستون بدون نوع به‌صورت متن می‌ماند و در ستون `NUMERIC` عدد حقیقی می‌شود. [پرسش در ۱:۱۸:۲۳](https://www.youtube.com/watch?v=QzRW6bfv3Fo&t=4703s) · [قواعد affinity در SQLite](https://www.sqlite.org/datatype3.html#determination_of_column_affinity)

## تمرین‌ها

- [ATL](exercises/atl/README.md) مسافر، شرکت هواپیمایی، سالن، پرواز و ثبت Check-in را پوشش می‌دهد. زمان‌های پرواز نمونه به UTC ذخیره می‌شوند.
- [Happy to Connect](exercises/connect/README.md) برای کاربر، مدرسه، شرکت، ارتباط دوطرفه، تحصیل و شغل.
- [Union Square Donuts](exercises/donuts/README.md) برای مواد، مشتری و اقلام سفارش با مبلغ بر حسب سنت.

در هر پوشه با `sqlite3 ':memory:' ".read schema.sql" ".read sample.sql" ".tables"` ساخت جدول و دادهٔ نمونه را با هم اجرا کن.

### پرسش‌های داخل ویدیو

- [شناسهٔ هم‌شماره و ایستگاه بدون مراجعه](exercises/in-class/rider-station-keys.sql) نشان می‌دهد که شناسهٔ ۱ در دو جدول مستقل به Charlie و Harvard اشاره می‌کند. شمارش مراجعه‌کنندگان با `LEFT JOIN` ایستگاه Park Street را که در نمونه مراجعه ندارد، با مقدار صفر نگه می‌دارد. [پرسش شناسه در ۱۷:۵۹](https://www.youtube.com/watch?v=QzRW6bfv3Fo&t=1079s) · [پرسش ایستگاه در ۱۹:۱۰](https://www.youtube.com/watch?v=QzRW6bfv3Fo&t=1150s)
- [مقدارهای Boolean در SQLite](exercises/in-class/boolean-in-sqlite.sql) نشان می‌دهد که `TRUE` و `FALSE` به‌شکل عدد صحیح ذخیره می‌شوند. برای محدود کردن مقدار به ۰ و ۱ به قیدی مانند `CHECK` نیاز است. [پرسش در ۴۴:۲۵](https://www.youtube.com/watch?v=QzRW6bfv3Fo&t=2665s)
- [مراجعهٔ تکراری به یک ایستگاه](exercises/in-class/repeated-visits.sql) نشان می‌دهد که کلید مستقل برای همان مسافر و ایستگاه دو مراجعه با شناسه‌های متفاوت ثبت می‌کند. [پرسش در ۵۲:۲۵](https://www.youtube.com/watch?v=QzRW6bfv3Fo&t=3145s)
- [NULL و کلید اصلی](exercises/in-class/primary-key-nullability.sql) در جدول عادی SQLite سه تعریف را مقایسه می‌کند. `INTEGER PRIMARY KEY` به ورودی `NULL` شناسه می‌دهد. `TEXT PRIMARY KEY` در جدول عادیِ دارای rowid می‌تواند `NULL` بپذیرد. افزودن `NOT NULL` جلوی آن را می‌گیرد. [پرسش در ۵۸:۵۵](https://www.youtube.com/watch?v=QzRW6bfv3Fo&t=3535s) · [مستند کلید اصلی SQLite](https://www.sqlite.org/quirks.html#primary_keys_can_sometimes_contain_nulls)
- [حذف جدولِ مرجع](exercises/in-class/drop-referenced-table.sql) با فعال بودن کلید خارجی، خطای حذف جدول مسافران را نشان می‌دهد. برای حذف یک مسافر، ابتدا مراجعه‌های او حذف می‌شوند. هنگام کنارگذاشتن هر دو جدول، `visits` پیش از `riders` حذف می‌شود. [پرسش در ۱:۱۶:۴۷](https://www.youtube.com/watch?v=QzRW6bfv3Fo&t=4607s) · [مستند کلید خارجی SQLite](https://www.sqlite.org/foreignkeys.html#fk_schemacommands)

از پوشهٔ `video-code` اجرا کن. در نمونه‌های Boolean، کلید اصلی و حذف جدول، خطای قید عمدی است و نتیجهٔ پس از خطا هم چاپ می‌شود.

```powershell
sqlite3 -bail ':memory:' ".read schema/schema2.sql" ".read ../exercises/in-class/rider-station-keys.sql"
sqlite3 ':memory:' ".read ../exercises/in-class/boolean-in-sqlite.sql"
sqlite3 -bail ':memory:' ".read schema/schema2.sql" ".read schema/visit-id-key.sql" ".read ../exercises/in-class/repeated-visits.sql"
sqlite3 ':memory:' ".read ../exercises/in-class/primary-key-nullability.sql"
sqlite3 ':memory:' ".read schema/schema2.sql" ".read ../exercises/in-class/drop-referenced-table.sql"
```
