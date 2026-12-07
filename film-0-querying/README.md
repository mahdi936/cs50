# فیلم ۰ · Querying

مثال‌های این جلسه روی فهرست اولیهٔ کتاب‌ها در `video-code/longlist.db` اجرا می‌شوند. [صفحهٔ جلسه](https://cs50.harvard.edu/sql/2023/weeks/0/) · [یادداشت رسمی](https://cs50.harvard.edu/sql/2023/notes/0/)

| زمان | فایل‌های اصلی |
| --- | --- |
| [۱۲:۲۸](https://www.youtube.com/watch?v=vHYeChEf2lA&t=748s) | باز کردن SQLite و `longlist.db` |
| [۱۳:۵۶](https://www.youtube.com/watch?v=vHYeChEf2lA&t=836s) | [SELECT](video-code/0-select.sql) |
| [۱۹:۳۶](https://www.youtube.com/watch?v=vHYeChEf2lA&t=1176s) | [LIMIT](video-code/1-limit.sql) |
| [۲۱:۳۴](https://www.youtube.com/watch?v=vHYeChEf2lA&t=1294s) | [WHERE](video-code/2-where.sql) و [شرط‌های ترکیبی](video-code/5-compound.sql) |
| [۳۱:۴۵](https://www.youtube.com/watch?v=vHYeChEf2lA&t=1905s) | [NULL](video-code/3-null.sql) |
| [۳۴:۲۳](https://www.youtube.com/watch?v=vHYeChEf2lA&t=2063s) | [LIKE](video-code/4-like.sql) |
| [۴۳:۳۷](https://www.youtube.com/watch?v=vHYeChEf2lA&t=2617s) | [الگوی عنوان کوتاه و الگوی بدون نتیجه](video-code/4-like.sql) |
| [۴۵:۳۱](https://www.youtube.com/watch?v=vHYeChEf2lA&t=2731s) | [چهار شرط OR و بازنویسی آن‌ها به شرط بازه](video-code/6-range.sql) و [تاریخ](video-code/7-dates.sql) |
| [۴۹:۱۷](https://www.youtube.com/watch?v=vHYeChEf2lA&t=2957s) و [۵۲:۰۲](https://www.youtube.com/watch?v=vHYeChEf2lA&t=3122s) | [فیلتر امتیاز و تعداد رأی](video-code/6-range.sql) و [مقایسهٔ `LIKE` و `=` برای `pyre`](video-code/4-like.sql) |
| [۵۳:۱۰](https://www.youtube.com/watch?v=vHYeChEf2lA&t=3190s) | [ORDER BY](video-code/8-order-by.sql) |
| [۵۹:۳۹](https://www.youtube.com/watch?v=vHYeChEf2lA&t=3579s) | [جست‌وجوی امتیاز دقیق ۴٫۹۳۲](video-code/8-order-by.sql) |
| [۱:۰۲:۰۰](https://www.youtube.com/watch?v=vHYeChEf2lA&t=3720s) | [توابع تجمیعی و DISTINCT](video-code/9-aggregate.sql) |
| [۱:۱۵:۱۲](https://www.youtube.com/watch?v=vHYeChEf2lA&t=4512s) | [رفتار SQLite با غلط املایی در نام ستون](video-code/11-quoted-identifiers.sql) |
| مرور | [نمونه‌های تکمیلی جلسه](video-code/10-review.sql) |

از پوشهٔ `video-code` اجرا کن. فرمان اول محیط تعاملی SQLite را باز می‌کند. در اعلان `sqlite>` دستور `.quit` را بزن و سپس فرمان دوم را در PowerShell اجرا کن.

```powershell
sqlite3 -readonly longlist.db
sqlite3 -readonly longlist.db ".read 0-select.sql"
```

نمونهٔ غلط املایی را در یک اجرای جداگانه با `sqlite3 -readonly longlist.db ".read 11-quoted-identifiers.sql"` ببین. گزینهٔ سازگاری برای همان اتصال فعال می‌شود تا `"pubsliher"` مانند ویدیو به‌صورت متن برگردد. سپس گزینه غیرفعال می‌شود و ستون درست `publisher` خوانده می‌شود. [مستند رفتار نقل‌قول در SQLite](https://www.sqlite.org/quirks.html#double_quoted_string_literals_are_accepted)

## تمرین‌ها

- [Cyberchase](exercises/cyberchase/README.md) برای قسمت‌های سریال، ۱۳ پرس‌وجو و دو سؤال اختیاری دربارهٔ تاریخ‌ها.
- [36 Views](exercises/views/README.md) برای مقایسهٔ چاپ‌های ژاپنی، ۱۰ پرس‌وجو.
- [Normals](exercises/normals/README.md) برای دمای آب در مختصات و عمق‌های مختلف، ۱۰ پرس‌وجو.
- [Players](exercises/players/README.md) برای دادهٔ بیسبال، ۱۰ پرس‌وجو و سؤال اختیاری قد بالاتر از میانگین.

هر فایل شماره‌دار مستقلاً اجرا می‌شود. از پوشهٔ همان تمرین، `sqlite3 -readonly NAME.db ".read 1.sql"` را با نام دیتابیس همان پوشه اجرا کن.

### پرسش‌های داخل ویدیو

- [کتاب‌های سال ۲۰۲۱ یا ۲۰۲۲](exercises/in-class/filter-two-years.sql) با ترکیب شرط‌ها. [پرسش در ۲۴:۴۰](https://www.youtube.com/watch?v=vHYeChEf2lA&t=1480s)
- [کوتاه‌ترین و بلندترین عنوان‌ها](exercises/in-class/title-length.sql) با `LENGTH` و حفظ تساوی‌ها. مدرس در [مثال توابع تجمیعی](video-code/9-aggregate.sql) نتیجهٔ `MAX(title)` و `MIN(title)` را برای ترتیب الفبایی نشان می‌دهد. [پرسش در ۱:۱۱:۲۳](https://www.youtube.com/watch?v=vHYeChEf2lA&t=4283s)

از پوشهٔ `video-code` اجرا کن.

```powershell
sqlite3 -readonly longlist.db ".read ../exercises/in-class/filter-two-years.sql"
sqlite3 -readonly longlist.db ".read ../exercises/in-class/title-length.sql"
```

روی دیتابیس دوره، پرس‌وجوی اول ۲۶ کتاب نشان می‌دهد. در پرس‌وجوی دوم، `Pyre` و `Tyll` هر کدام ۴ نویسه دارند و `Drive Your Plow Over the Bones of the Dead` با ۴۲ نویسه بلندترین عنوان است.
