# فیلم ۱ · Relating

فایل `longlist.db` این جلسه نسخهٔ رابطه‌ای فهرست کتاب‌هاست. برای مثال Join در کلاس، `sea_lions.db` استفاده می‌شود. [صفحهٔ جلسه](https://cs50.harvard.edu/sql/2023/weeks/1/) · [یادداشت رسمی](https://cs50.harvard.edu/sql/2023/notes/1/)

| زمان | فایل یا منبع |
| --- | --- |
| [۰۲:۲۱](https://www.youtube.com/watch?v=_2t18Hy9Z0Y&t=141s) | دیدن فهرست جدول‌های نسخهٔ رابطه‌ای با `.tables` |
| [۸:۲۳](https://www.youtube.com/watch?v=_2t18Hy9Z0Y&t=503s) | نمودار رابطه‌ها در یادداشت رسمی |
| [۱۳:۳۵](https://www.youtube.com/watch?v=_2t18Hy9Z0Y&t=815s) | کلیدها و جدول‌های میانی در `.schema` دیتابیس |
| [۲۶:۳۵](https://www.youtube.com/watch?v=_2t18Hy9Z0Y&t=1595s) | [زیرپرس‌وجو و IN](video-code/nested.sql) |
| [۳۰:۲۴](https://www.youtube.com/watch?v=_2t18Hy9Z0Y&t=1824s) و [۳۷:۴۰](https://www.youtube.com/watch?v=_2t18Hy9Z0Y&t=2260s) | [پیدا کردن ناشر و امتیازهای کتاب با شناسه و سپس زیرپرس‌وجو](video-code/nested.sql) |
| [۳۴:۲۰](https://www.youtube.com/watch?v=_2t18Hy9Z0Y&t=2060s) | [خطای نام جدول و پیدا کردن شناسهٔ صحیح ناشر](video-code/publisher-table-error.sql) |
| [۵۵:۴۷](https://www.youtube.com/watch?v=_2t18Hy9Z0Y&t=3347s) | [JOIN](video-code/joins.sql) |
| [۱:۱۶:۵۹](https://www.youtube.com/watch?v=_2t18Hy9Z0Y&t=4619s) | [مجموعه‌ها](video-code/sets.sql) |
| [۱:۳۰:۲۹](https://www.youtube.com/watch?v=_2t18Hy9Z0Y&t=5429s) | [گروه‌بندی](video-code/groups.sql) و [مثال‌های مرور](video-code/review.sql) |
| [۱:۳۲:۲۷](https://www.youtube.com/watch?v=_2t18Hy9Z0Y&t=5547s)، [۱:۳۷:۲۳](https://www.youtube.com/watch?v=_2t18Hy9Z0Y&t=5843s) و [۱:۳۸:۲۴](https://www.youtube.com/watch?v=_2t18Hy9Z0Y&t=5904s) | [میانگین کل، فیلتر گروه‌ها و شمارش امتیازهای هر کتاب](video-code/groups.sql) |

از پوشهٔ `video-code` اجرا کن.

```powershell
sqlite3 -readonly longlist.db ".tables" ".schema"
sqlite3 -readonly longlist.db ".read nested.sql"
sqlite3 -readonly longlist.db ".read publisher-table-error.sql"
sqlite3 -readonly sea_lions.db ".tables" ".read joins.sql"
sqlite3 -readonly longlist.db ".read sets.sql" ".read groups.sql"
```

روی دیتابیس دوره، دو روش جست‌وجوی Fitzcarraldo Editions همان ۱۲ عنوان را برگرداندند و دو روش انتخاب امتیازهای کتاب `In Memory of Memory` همان ۱٬۵۵۴ امتیاز را پیدا کردند. میانگین کل امتیازها حدود ۳٫۸۳۶۴۴ است. گروه‌بندی ۷۸ کتاب را برمی‌گرداند و ۱۳ کتاب پس از گردکردن میانگین، امتیاز بالاتر از ۴ دارند.

در `publisher-table-error.sql` تلاش اول عمداً پیام `no such table: publisher` می‌دهد. دستور بعدی از جدول `publishers` شناسهٔ ۱۲ را برمی‌گرداند.

## تمرین‌ها

- [Packages, Please](exercises/packages/README.md) شامل سه پرونده است. مسیر حل در [log.sql](exercises/packages/log.sql) و جواب‌ها در [answers.txt](exercises/packages/answers.txt) هستند.
- [DESE](exercises/dese/README.md) شامل سیزده پرس‌وجو روی دادهٔ مدارس، بخش‌ها، هزینه‌ها و نرخ فارغ‌التحصیلی است.
- [Moneyball](exercises/moneyball/README.md) شامل دوازده پرس‌وجو دربارهٔ حقوق و عملکرد بازیکنان است. اتصال حقوق و عملکرد سالانه روی شناسهٔ بازیکن و سال انجام می‌شود.

نمونهٔ اجرای تمرین از `exercises/packages` با `sqlite3 -readonly packages.db ".read log.sql"` است. در DESE و Moneyball فایل‌های شماره‌دار مستقل‌اند.

در سؤال ۳ DESE، میانگین دقیق ۳۹۶ مقدار `19528.990025252525…` است. همان پرس‌وجوی `AVG` در SQLite ۳٫۴۰٫۱ مقدار `19528.99002525252` را برگرداند و آزمون رسمی قبول شد. مقدار عددی در SQLite ۳٫۵۰٫۴ برابر `19528.990025252526` بود. آزمون، تبدیل مقدار به رشته را با مقدار ثابت مقایسه می‌کند. [آزمون رسمی DESE](https://github.com/cs50/problems/blob/14fa0f0307857971ba10df542acae057cc64ba36/dese/__init__.py) · [تغییر روش جمع در SQLite ۳٫۴۳](https://sqlite.org/forum/forumpost/23b8688ef4)

### تمرین‌های داخل ویدیو

- [تغییر کلید اصلیِ دارای ارجاع](exercises/in-class/update-parent-key.sql) رفتار پیش‌فرض را با `ON UPDATE CASCADE` مقایسه می‌کند. تلاش اول عمداً خطا می‌دهد و رابطهٔ دوم همراه با تغییر شناسه به‌روز می‌شود. [پرسش در ۲۵:۲۱](https://www.youtube.com/watch?v=_2t18Hy9Z0Y&t=1521s)
- [زیرپرس‌وجوی بدون نتیجه](exercises/in-class/missing-subquery.sql) نشان می‌دهد که جست‌وجوی ناشر ناموجود در جای یک مقدار، `NULL` برمی‌گرداند و پرس‌وجوی بیرونی عنوانی پیدا نمی‌کند. [پرسش در ۳۳:۰۶](https://www.youtube.com/watch?v=_2t18Hy9Z0Y&t=1986s)
- [افراد با دقیقاً یک حرفه](exercises/in-class/either-profession.sql) با تفاضل دوطرفهٔ مجموعه‌ها. [طرح تکلیف در ۱:۲۰:۰۳](https://www.youtube.com/watch?v=_2t18Hy9Z0Y&t=4803s)
- [مقایسهٔ انواع JOIN](exercises/in-class/compare-joins.sql) برای مشاهدهٔ ردیف‌های بدون جفت. [تمرین در ۱:۲۹:۰۷](https://www.youtube.com/watch?v=_2t18Hy9Z0Y&t=5347s)
- [اشتراک سه مجموعه](exercises/in-class/intersect-three-sets.sql) کتاب‌ها را هم‌زمان با سال، ناشر و مترجم فیلتر می‌کند. تنها نتیجهٔ نمونه `Paradais` است. [پرسش در ۱:۳۰:۱۸](https://www.youtube.com/watch?v=_2t18Hy9Z0Y&t=5418s)

از پوشهٔ `video-code` اجرا کن.

```powershell
sqlite3 ':memory:' ".read ../exercises/in-class/update-parent-key.sql"
sqlite3 -readonly longlist.db ".read ../exercises/in-class/missing-subquery.sql"
sqlite3 -readonly longlist.db ".read ../exercises/in-class/either-profession.sql"
sqlite3 -readonly sea_lions.db ".read ../exercises/in-class/compare-joins.sql"
sqlite3 -readonly longlist.db ".read ../exercises/in-class/intersect-three-sets.sql"
```
