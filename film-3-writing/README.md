# فیلم ۳ · Writing

مثال‌ها روی دادهٔ نمونهٔ موزهٔ هنرهای زیبای بوستون و فایل رأی‌گیری هستند. [ویدیوی پلی‌لیست](https://www.youtube.com/watch?v=BD08USRd2M8) · [صفحهٔ رسمی جلسه](https://cs50.harvard.edu/sql/weeks/3/)

| زمان | فایل‌ها |
| --- | --- |
| [۶:۱۳](https://www.youtube.com/watch?v=BD08USRd2M8&t=373s) | `video-code/insert` شامل `schema.sql`، `insert0.sql` و `insert1.sql` |
| [۲۱:۰۰](https://www.youtube.com/watch?v=BD08USRd2M8&t=1260s) | `video-code/insert/import`، ورود CSV با شناسه و تولید شناسه بعد از ورود |
| [۳۴:۰۴](https://www.youtube.com/watch?v=BD08USRd2M8&t=2044s) | [ترتیب ستون‌ها در INSERT](exercises/in-class/insert-column-order.sql) |
| [۳۵:۱۷](https://www.youtube.com/watch?v=BD08USRd2M8&t=2117s) | [خطای قید در درج چند ردیف](exercises/in-class/multi-row-constraint.sql) |
| [۳۵:۴۰](https://www.youtube.com/watch?v=BD08USRd2M8&t=2140s) | [تبدیل تاریخ خالی CSV به NULL](exercises/in-class/normalize-imported-date.sql) |
| [۳۷:۰۶](https://www.youtube.com/watch?v=BD08USRd2M8&t=2226s) | `video-code/delete`، حذف ساده، کلید خارجی و حذف آبشاری |
| [۵۶:۰۴](https://www.youtube.com/watch?v=BD08USRd2M8&t=3364s) | [رفتارهای ON DELETE](video-code/delete/referential-actions.sql) |
| [۱:۰۰:۰۹](https://www.youtube.com/watch?v=BD08USRd2M8&t=3609s) | [اختصاص شناسه بعد از حذف و AUTOINCREMENT](video-code/delete/rowid-allocation.sql) |
| [۱:۰۲:۰۴](https://www.youtube.com/watch?v=BD08USRd2M8&t=3724s) | `video-code/update`، تغییر انتساب اثر و پاک‌سازی رأی‌ها |
| [۱:۲۱:۵۵](https://www.youtube.com/watch?v=BD08USRd2M8&t=4915s) | [یکی‌کردن عنوان کوتاه Profusion با عنوان کامل و شمارش نهایی رأی‌ها](video-code/update/update1.sql) |
| [۱:۲۴:۴۴](https://www.youtube.com/watch?v=BD08USRd2M8&t=5084s) | `video-code/triggers` شامل Trigger ثبت خرید و فروش |
| [۱:۴۱:۲۲](https://www.youtube.com/watch?v=BD08USRd2M8&t=6082s) | [آثار فعال](video-code/delete/soft/soft_delete.sql) و [آثار علامت‌خورده برای حذف](video-code/delete/soft/inspect.sql) |

برای هر مثال یک دیتابیس تازه یا `:memory:` باز کن. برای `insert0.sql` و `insert1.sql` ابتدا `insert/schema.sql` را بخوان. برای `delete0.sql` تا `delete2.sql` ابتدا `schema` با شمارهٔ همان مثال را اجرا کن. حذف نرم با `delete/schema0.sql` آغاز می‌شود. `update0.sql` و `triggers.sql` به `schema.sql` پوشهٔ خودشان نیاز دارند.

```powershell
# از video-code
@('.read insert/schema.sql', '.read insert/insert0.sql') | sqlite3 ':memory:'
sqlite3 -bail ':memory:' ".read insert/schema.sql" ".read insert/insert1.sql" "SELECT * FROM collections;"
sqlite3 -bail ':memory:' ".read delete/schema0.sql" ".read delete/delete0.sql" "SELECT * FROM collections;"
@('PRAGMA foreign_keys=ON;', '.read delete/schema1.sql', '.read delete/delete1.sql', 'SELECT * FROM artists;') | sqlite3 ':memory:'
sqlite3 ':memory:' "PRAGMA foreign_keys=ON;" ".read delete/schema2.sql" ".read delete/delete2.sql"
sqlite3 -bail ':memory:' ".read delete/schema0.sql" ".read delete/soft/soft_delete.sql" ".read delete/soft/inspect.sql"
sqlite3 -bail ':memory:' "PRAGMA foreign_keys=ON;" ".read update/schema.sql" ".read update/update0.sql"
sqlite3 ':memory:' ".read triggers/schema.sql" ".read triggers/triggers.sql" "SELECT * FROM transactions;"
```

در نمونهٔ `insert0.sql` خطاهای `UNIQUE` و `NOT NULL` عمدی هستند. در `delete0.sql` پس از نمایش اثر حذف بدون شرط، `ROLLBACK` دو ردیف مرحلهٔ قبل را برمی‌گرداند. در `delete1.sql` با `PRAGMA foreign_keys=ON` اولین تلاش حذف عمداً رد می‌شود. در دقیقهٔ ۵۲:۵۴ مدرس در بخش `DELETE FROM` جدول `artists` را وارد می‌کند. فایل ابتدا اجرای این دستور با صفر تغییر را نشان می‌دهد و سپس تصمیم مدرس برای حذف رابطه از `created` را اجرا می‌کند. در `update0.sql` پس از دیدن نتیجهٔ تغییر همهٔ انتساب‌ها، `ROLLBACK` دادهٔ اولیه را برمی‌گرداند تا دستور بعدی فقط انتساب همان اثر را عوض کند.

در حالت معمول، درج بعد از حذف بالاترین ردیف می‌تواند همان شناسه را بگیرد. اگر شناسهٔ حذف‌شده پایین‌تر از بیشینه باشد، شناسهٔ خودکار از بیشینهٔ فعلی شروع به ادامه می‌کند. `AUTOINCREMENT` برای شناسهٔ خودکار از بزرگ‌ترین شناسهٔ ثبت‌شده عبور می‌کند. نمونه همچنین نشان می‌دهد که می‌توان شناسهٔ حذف‌شدهٔ ۲ را صریحاً دوباره درج کرد و شناسهٔ خودکار بعدی همچنان ۴ است. در نمونهٔ کلید خارجی، `NO ACTION` صحت رابطه را در زمان بررسی Constraint الزام می‌کند. [مستند AUTOINCREMENT](https://www.sqlite.org/autoinc.html) · [مستند کلید خارجی](https://www.sqlite.org/foreignkeys.html#fk_actions)

```powershell
# از video-code
sqlite3 ':memory:' ".read delete/rowid-allocation.sql"
sqlite3 ':memory:' ".read delete/referential-actions.sql"
```

برای Import، ابتدا وارد پوشهٔ `import0` یا `import1` شو تا SQLite فایل CSV را از پوشهٔ جاری بخواند. نمونهٔ رأی‌گیری `update1.sql` را هم از پوشهٔ `video-code/update` اجرا کن.

```powershell
# از video-code/insert/import/import0
sqlite3 -bail ':memory:' ".read ../../schema.sql" ".read import0.sql" "SELECT * FROM collections;"
# از video-code/insert/import/import1
sqlite3 -bail ':memory:' ".read ../../schema.sql" ".read import1.sql" "SELECT * FROM collections;"
# از video-code/update
sqlite3 -bail ':memory:' ".read update1.sql"
```

## تمرین‌ها

- [ترتیب ستون‌ها در INSERT](exercises/in-class/insert-column-order.sql) نمونه‌ای از ثبت مقادیر با ترتیب ستون‌های نوشته‌شده در دستور دارد.
- [خطای قید در درج چند ردیف](exercises/in-class/multi-row-constraint.sql) یک خطای عمدی `UNIQUE` دارد. نتیجه فقط ردیفی را نشان می‌دهد که قبل از دستور چندردیفی ثبت شده بود.
- [تاریخ خالی در CSV](exercises/in-class/normalize-imported-date.sql) مقدار خالی تاریخ اثر `56.496` را به `NULL` تبدیل و نوع ذخیره‌سازی را قبل و بعد چاپ می‌کند.
- [Meteorite Cleaning](exercises/meteorites/README.md) شامل ورود دادهٔ خام، تبدیل رشته‌های خالی به NULL، گردکردن و ساخت شناسهٔ مرتب است.
- `exercises/dont-panic-defensive` نمونهٔ دفاعی ثبت تغییر مجاز رمز در Audit با Trigger. از همان پوشه با `sqlite3 ':memory:' ".read audit.sql"` اجرا کن. [صفحهٔ تمرین اصلی](https://cs50.harvard.edu/sql/2023/psets/3/dont-panic/)

```powershell
# از video-code
sqlite3 -bail ':memory:' ".read insert/schema.sql" ".read ../exercises/in-class/insert-column-order.sql"
@('.read insert/schema.sql', '.read ../exercises/in-class/multi-row-constraint.sql') | sqlite3 ':memory:'
# از video-code/insert/import/import1
sqlite3 -bail ':memory:' ".read ../../schema.sql" ".read import1.sql" ".read ../../../../exercises/in-class/normalize-imported-date.sql"
```

در Meteorite Cleaning، صورت‌مسئله شناسهٔ ۱ را برای قدیمی‌ترین سال می‌خواهد. کد `Nogata` از سال ۸۶۰ را اول قرار می‌دهد و سال‌های نامعلوم را در انتها می‌آورد. آزمون رسمی ردیف‌های سال نامعلوم را در ابتدا انتظار دارد. [آزمون رسمی Meteorite Cleaning](https://github.com/cs50/problems/blob/14fa0f0307857971ba10df542acae057cc64ba36/meteorites/__init__.py)
