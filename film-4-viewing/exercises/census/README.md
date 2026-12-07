# Census Taker

روی داده‌های سرشماری نپال چهار نمای مستقل بساز. هر نما در فایل جدا قرار دارد. [صورت تمرین رسمی](https://cs50.harvard.edu/sql/2023/psets/4/census/)

| فایل | صورت سؤال |
| --- | --- |
| [rural.sql](rural.sql) | همهٔ ستون‌ها را برای محله‌هایی نشان بده که `rural` در نامشان آمده است. |
| [total.sql](total.sql) | مجموع تعداد خانواده‌ها، خانوارها، جمعیت و جمعیت مردان و زنان را برای کل کشور حساب کن. |
| [by_district.sql](by_district.sql) | همان جمع‌ها را به تفکیک منطقه برگردان و نام منطقه را هم نشان بده. |
| [most_populated.sql](most_populated.sql) | همان خلاصهٔ منطقه‌ای را بر اساس جمعیت از بیشتر به کمتر مرتب کن. |

```powershell
Copy-Item census.db census-demo.db
sqlite3 -bail census-demo.db ".read total.sql" "SELECT * FROM total;"
```
