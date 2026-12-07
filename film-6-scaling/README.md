# فیلم ۶ · Scaling

MySQL و PostgreSQL برای مدل MBTA، رویه‌های ذخیره‌شده برای دادهٔ موزه و کنترل دسترسی روی نمای یک سرویس حمل‌ونقل. [صفحهٔ جلسه](https://cs50.harvard.edu/sql/2023/weeks/6/) · [یادداشت رسمی](https://cs50.harvard.edu/sql/2023/notes/6/)

| زمان | فایل یا موضوع |
| --- | --- |
| [۳:۲۴](https://www.youtube.com/watch?v=jXbXGkgT2Xg&t=204s) | [نوع‌های جدول‌های MBTA در MySQL](video-code/mysql/types/schema.sql) |
| [۳۸:۴۷](https://www.youtube.com/watch?v=jXbXGkgT2Xg&t=2327s) | [بازهٔ DECIMAL و مقایسه با FLOAT](video-code/mysql/types/precision.sql) |
| [۵۲:۱۵](https://www.youtube.com/watch?v=jXbXGkgT2Xg&t=3135s) | [ALTER TABLE برای اضافه کردن خط نقره‌ای](video-code/mysql/types/alter.sql) |
| [۵۶:۲۳](https://www.youtube.com/watch?v=jXbXGkgT2Xg&t=3383s) و [۱:۱۳:۲۵](https://www.youtube.com/watch?v=jXbXGkgT2Xg&t=4405s) | [Schema موزه](video-code/mysql/stored-procedures/schema.sql)، [Stored Procedure و فروش اثر Imaginative landscape](video-code/mysql/stored-procedures/procedures.sql) |
| [۱:۱۶:۲۲](https://www.youtube.com/watch?v=jXbXGkgT2Xg&t=4582s) | [ایجاد دیتابیس و اتصال در psql](video-code/postgresql/create-database.sql)، [ساخت جدول‌ها](video-code/postgresql/schema.sql)، [مشاهدهٔ Schema](video-code/postgresql/inspect.sql) و [دادهٔ نمونه](video-code/postgresql/sample.sql) |
| [۱:۲۰:۲۴](https://www.youtube.com/watch?v=jXbXGkgT2Xg&t=4824s) | [دیدن mbta در فهرست و مشاهدهٔ جدول‌های دیتابیس تازه](video-code/postgresql/create-database.sql) |
| [۱:۲۲:۵۴](https://www.youtube.com/watch?v=jXbXGkgT2Xg&t=4974s) | [تشخیص خطای دستور SQL در psql](exercises/in-class/psql-errors.sql) |
| [۱:۲۵:۳۲](https://www.youtube.com/watch?v=jXbXGkgT2Xg&t=5132s) | [تعریف مستقل swipe_type و مقادیر مجاز آن](video-code/postgresql/inspect.sql) |
| [۱:۲۹:۰۴](https://www.youtube.com/watch?v=jXbXGkgT2Xg&t=5344s) و [۱:۴۲:۵۶](https://www.youtube.com/watch?v=jXbXGkgT2Xg&t=6176s) | Replication و Sharding در یادداشت رسمی، در قالب توضیح معماری |
| [۱:۴۶:۰۴](https://www.youtube.com/watch?v=jXbXGkgT2Xg&t=6364s) | [GRANT](video-code/mysql/access-controls/grant.sql)، [اجرای پرس‌وجو با کاربر تحلیل](video-code/mysql/access-controls/as-analyst.sql) و [REVOKE](video-code/mysql/access-controls/revoke.sql) |
| [۱:۵۲:۴۶](https://www.youtube.com/watch?v=jXbXGkgT2Xg&t=6766s) | [رد خواندن جدول اصلی با کاربر تحلیل](video-code/mysql/access-controls/verify-base-table-denial.sql) |
| [۱:۵۴:۲۷](https://www.youtube.com/watch?v=jXbXGkgT2Xg&t=6867s) و [۲:۰۱:۵۹](https://www.youtube.com/watch?v=jXbXGkgT2Xg&t=7319s) | [نسخهٔ دفاعی با Prepared Statement](video-code/mysql/prepared-statements/demo.sql) |

## اجرای مثال‌های سرور

از پوشهٔ `video-code` جلسه و با سرورهای محلیِ مخصوص تمرین اجرا کن.

اگر Docker داری، [MySQL](video-code/mysql/start.cmd) و [PostgreSQL](video-code/postgresql/start.cmd) را می‌توانی با این دو فایل روی ویندوز اجرا کنی. هر کانتینر فقط از آدرس محلی `127.0.0.1` در دسترس است و گذرواژهٔ تازهٔ خودش را دارد. کلاینت‌های `mysql` و `psql` را می‌توانی جداگانه از نصب محلی اجرا کنی.

```powershell
& .\mysql\start.cmd
& .\postgresql\start.cmd
```

اسکریپت PostgreSQL گذرواژه را چاپ می‌کند. پس از آماده‌شدن MySQL، گذرواژهٔ تولیدشده را در خروجی `docker logs cs50-sql-mysql` می‌بینی. برای تغییر پورت، نام کانتینر و پورت را به‌ترتیب به اسکریپت بده. برای نمونه `& .\mysql\start.cmd cs50-sql-mysql 3307`. همین پورت را در کلاینت استفاده کن. دادهٔ این کانتینرها آزمایشی است و با `docker stop cs50-sql-mysql cs50-sql-postgres` از بین می‌رود.

```powershell
mysql -u root -p -e "source mysql/types/schema.sql"
mysql -u root -p -e "source mysql/types/alter.sql"
mysql -u root -p -e "source mysql/types/precision.sql"
mysql -u root -p -e "source mysql/stored-procedures/schema.sql"
mysql -u root -p -e "source mysql/stored-procedures/procedures.sql"
mysql -u root -p -e "source mysql/stored-procedures/sell-strict.sql"
mysql -u root -p -e "source mysql/prepared-statements/demo.sql"
psql -U postgres -d postgres -v ON_ERROR_STOP=1 -f postgresql/create-database.sql -f postgresql/schema.sql -f postgresql/inspect.sql -f postgresql/sample.sql
```

فرمان PostgreSQL یک اتصال به دیتابیس `postgres` باز می‌کند، `mbta` را می‌سازد و باقی فایل‌ها را در همان نشست روی `mbta` اجرا می‌کند. دستور اول `\dt` پیام `Did not find any relations.` را برای دیتابیس تازه می‌دهد. بعد از ساخت جدول‌ها، `inspect.sql` جدول‌ها و مقادیر `enter`، `exit` و `deposit` را نشان می‌دهد. در MySQL، خروجی `DESCRIBE` قبل و بعد از `ALTER TABLE` اضافه‌شدن `silver` به ستون `line` را نشان می‌دهد.

برای ورود ۱۸ ایستگاه از CSV، روی MySQL راه‌اندازی‌شده با Docker از `video-code` فایل CSV را به مسیر مجاز Import خود سرور کپی کن. [load-server.sql](video-code/mysql/types/load-server.sql) آن فایل را از داخل کانتینر می‌خواند.

```powershell
docker cp mysql/types/red.csv cs50-sql-mysql:/var/lib/mysql-files/red.csv
docker cp mysql/types/load-server.sql cs50-sql-mysql:/tmp/cs50-load-stations.sql
docker exec -it cs50-sql-mysql mysql -u root -p -e "source /tmp/cs50-load-stations.sql"
```

روی نصب محلی MySQL که `local_infile` در آن فعال است، [load.sql](video-code/mysql/types/load.sql) را از `video-code/mysql/types` اجرا کن.

```powershell
mysql --local-infile=1 -u root -p -e "source load.sql"
```

برای Access Control، روی نصب محلی MySQL این فرمان‌ها را از `video-code` اجرا کن. MySQL هنگام ساخت کاربر محلی تازه، گذرواژهٔ تصادفی را در خروجی فرمان دوم نشان می‌دهد. در فرمان سوم و چهارم آن گذرواژه را در اعلان کلاینت وارد کن. فرمان چهارم باید خطای `1142` بدهد. اگر می‌خواهی اعطای `CREATE VIEW` را هم آزمایش کنی، سه فایل بخش بعد را پیش از فرمان پایانی اجرا کن.

```powershell
mysql -u root -p -e "source mysql/access-controls/schema.sql"
mysql -u root -p -e "source mysql/access-controls/grant.sql"
mysql -u cs50_analyst -p -e "source mysql/access-controls/as-analyst.sql"
mysql -u cs50_analyst -p -e "source mysql/access-controls/verify-base-table-denial.sql"
mysql -u root -p -e "source mysql/access-controls/revoke.sql"
```

در نسخهٔ Docker، کاربر `cs50_analyst@localhost` از داخل کانتینر متصل می‌شود. از `video-code` فایل‌ها را وارد کانتینر کن و همان مراحل را با کلاینت داخل آن اجرا کن.

```powershell
docker cp mysql/access-controls cs50-sql-mysql:/tmp/cs50-access-controls
docker exec -it cs50-sql-mysql mysql -u root -p -e "source /tmp/cs50-access-controls/schema.sql"
docker exec -it cs50-sql-mysql mysql -u root -p -e "source /tmp/cs50-access-controls/grant.sql"
docker exec -it cs50-sql-mysql mysql -u cs50_analyst -p -e "source /tmp/cs50-access-controls/as-analyst.sql"
docker exec -it cs50-sql-mysql mysql -u cs50_analyst -p -e "source /tmp/cs50-access-controls/verify-base-table-denial.sql"
docker exec -it cs50-sql-mysql mysql -u root -p -e "source /tmp/cs50-access-controls/revoke.sql"
```

`CALL sell(...)` در نمونهٔ موزه تراکنش خودش را باز می‌کند، پس آن را بیرون از تراکنش باز فراخوانی کن. در اجرای نمونه، فروش اول یک سطر با عنوان `Imaginative landscape` و وضعیت `sold` ثبت کرد. دادهٔ نمونهٔ PostgreSQL یک شارژ `10.00` برای کارت تازه در ایستگاه Alewife ثبت می‌کند. در دیتابیس خالی، شناسهٔ این کارت ۱ است.

برای مرور تعاملی موتورهای دیتابیس، می‌توانی به نمونهٔ MySQL با `mysql -h 127.0.0.1 -P 3306 -u root -p` وصل شوی و پس از ساخت `mbta` فایل [inspect.sql](video-code/mysql/inspect.sql) را اجرا کنی. نمونهٔ PostgreSQL با `psql -h 127.0.0.1 -U postgres -d postgres` شروع می‌شود. در PostgreSQL از `\l` برای دیدن دیتابیس‌ها، `\connect mbta` برای انتخاب دیتابیس، `\dt` برای جدول‌ها و `\q` برای خروج استفاده کن.

### مثال‌های تکمیلی در بستهٔ رسمی جلسه

- [ورود فهرست ایستگاه‌ها از CSV](video-code/mysql/types/load.sql) دادهٔ خط قرمز را به جدول `stations` اضافه می‌کند.
- [خطای رویه با SIGNAL](video-code/mysql/stored-procedures/sell-strict.sql) از همان رویهٔ اتمی استفاده می‌کند و برای اثر ناموجود یا فروخته‌شده خطای `45000` می‌دهد. پس از نصب روی دیتابیس نمونه، `CALL mfa.sell_strict(4);` بار اول ثبت می‌شود و تکرار آن خطا می‌دهد.
- [اعطای CREATE VIEW](video-code/mysql/access-controls/grant-create-view.sql)، [ساخت نمای مقصدها](video-code/mysql/access-controls/create-destinations.sql) و [پس‌گرفتن مجوز](video-code/mysql/access-controls/revoke-create-view.sql) را به همین ترتیب اجرا کن. فایل ساخت نما با کاربر تحلیل‌گر و دو فایل مجوز با مدیر اجرا می‌شوند. این کار بین `grant.sql` و `revoke.sql` انجام می‌شود.

## تمرین‌ها

- [Happy to Connect · MySQL](exercises/connect/README.md) پیاده‌سازی مدل ارتباطات با InnoDB، `ENUM`، `DATE` و کلید خارجی.
- [Don’t Panic! دفاعی](exercises/dont-panic-defensive/README.md) تغییر مجاز رمز با Prepared Statement در Python و Java، بررسی رمز فعلی و ثبت تغییر. [Python](https://cs50.harvard.edu/sql/2023/psets/6/dont-panic/python/) · [Java](https://cs50.harvard.edu/sql/2023/psets/6/dont-panic/java/)
- [پروژهٔ نهایی نمونه](exercises/final-project/DESIGN.md) دیتابیس امانت کتاب برای تمرین طراحی، View، ایندکس و تراکنش. [شرح پروژهٔ نهایی دوره](https://cs50.harvard.edu/sql/2023/project/)

### تمرین‌ها و پرسش‌های داخل ویدیو

- [شناسهٔ بدون علامت](exercises/in-class/unsigned-card-ids.sql) نوع `INT UNSIGNED` و شناسه‌های خودکار ۱ و ۲ را نشان می‌دهد. [پرسش در ۱۷:۱۹](https://www.youtube.com/watch?v=jXbXGkgT2Xg&t=1039s)
- [ورودی جدولی برای ENUM](exercises/in-class/enum-subquery-error.sql) پرسش کلاس را مستقیماً امتحان می‌کند. MySQL 8.4 زیرپرس‌وجو را در تعریف `ENUM` با خطای `1064` رد می‌کند. در [مدل جدول خطوط](exercises/in-class/station-line-lookup.sql)، افزودن خط نقره‌ای با درج یک ردیف انجام می‌شود و کلید خارجی اعتبار خط را کنترل می‌کند. اجرای فایل دوم به دیتابیس آزمایشی تازه‌ای به نام `cs50_mbta_lookup` نیاز دارد که خود فایل آن را می‌سازد. [پرسش در ۳۲:۰۴](https://www.youtube.com/watch?v=jXbXGkgT2Xg&t=1924s)
- [توضیح برای جدول و ستون](exercises/in-class/table-comments.sql) پرسش کلاس را با یک جدول موقت MySQL دنبال می‌کند. دستور `SHOW CREATE TABLE` مقدار `COMMENT` ذخیره‌شده برای جدول و ستون را نشان می‌دهد. [پرسش در ۱:۰۶:۴۴](https://www.youtube.com/watch?v=jXbXGkgT2Xg&t=4004s)
- [جلوگیری از ثبت دوبارهٔ فروش](exercises/in-class/repeat-sale.sql) رویهٔ نهایی `sell` را دو بار برای یک اثر صدا می‌زند. بعد از ساخت دیتابیس تازهٔ موزه و اجرای `procedures.sql`، خروجی باید یک فروش جدید نشان دهد. [طرح تکلیف در ۱:۱۵:۳۳](https://www.youtube.com/watch?v=jXbXGkgT2Xg&t=4533s)
- [تشخیص خطای psql](exercises/in-class/psql-errors.sql) یک خطای عمدی با `SQLSTATE 42601` و سپس موفقیت دستور بعدی با `SQLSTATE 00000` را چاپ می‌کند. [پرسش در ۱:۲۲:۵۴](https://www.youtube.com/watch?v=jXbXGkgT2Xg&t=4974s) · [مستند psql](https://www.postgresql.org/docs/15/app-psql.html)

```powershell
# از پوشهٔ film-6-scaling
mysql -u root -p -e "source exercises/in-class/unsigned-card-ids.sql"
mysql -u root -p -e "source exercises/in-class/enum-subquery-error.sql"
mysql -u root -p -e "source exercises/in-class/station-line-lookup.sql"
mysql -u root -p -e "source exercises/in-class/table-comments.sql"
mysql -u root -p -e "source exercises/in-class/repeat-sale.sql"
psql -U postgres -d mbta -v ON_ERROR_STOP=0 -f exercises/in-class/psql-errors.sql
```
