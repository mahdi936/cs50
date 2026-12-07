# Happy to Connect · MySQL

مدل شبکهٔ حرفه‌ای جلسهٔ ۲ را با انواع MySQL بساز. کاربر، مدرسه و شرکت و سه رابطهٔ ارتباط متقابل، تحصیل و اشتغال را نگه دار. [صورت تمرین رسمی](https://cs50.harvard.edu/sql/2023/psets/6/connect/) · [نسخهٔ SQLite](../../../film-2-designing/exercises/connect/README.md)

- نوع مدرسه یکی از `Primary`، `Secondary` یا `Higher Education` باشد.
- صنعت شرکت یکی از `Technology`، `Education` یا `Business` باشد.
- تاریخ‌های شروع و پایان وابستگی با نوع `DATE` ذخیره شوند. پایان می‌تواند خالی باشد.
- رابطهٔ متقابل هر دو کاربر یک بار ذخیره شود. [طرح جدول‌ها](schema.sql) · [دادهٔ نمونه](sample.sql)

از همین پوشه، روی یک دیتابیس محلی تازه اجرا کن.

```powershell
mysql -u root -p -e "CREATE DATABASE cs50_connect_demo;"
mysql -u root -p -D cs50_connect_demo -e "source schema.sql"
mysql -u root -p -D cs50_connect_demo -e "source sample.sql"
```
