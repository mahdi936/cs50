# Bed and Breakfast

پنج نمای مستقل برای بررسی اقامتگاه‌ها بساز. [صورت تمرین رسمی](https://cs50.harvard.edu/sql/2023/psets/4/bnb/)

| فایل | صورت سؤال |
| --- | --- |
| [no_descriptions.sql](no_descriptions.sql) | همهٔ ستون‌های اقامتگاه‌ها را به‌جز `description` نشان بده. |
| [one_bedrooms.sql](one_bedrooms.sql) | شناسه، نوع، نام میزبان و ظرفیت اقامتگاه‌های دقیقاً یک‌خوابه را نشان بده. |
| [available.sql](available.sql) | برای هر اقامتگاه و روزی که آزاد است، شناسه، نوع، نام میزبان و تاریخ را نشان بده. |
| [frequently_reviewed.sql](frequently_reviewed.sql) | شناسه، نوع، نام میزبان و تعداد نظر را برای صد اقامتگاه پرنظرتر نشان بده. ترتیب از تعداد نظر بیشتر به کمتر، سپس نوع و نام میزبان است. |
| [june_vacancies.sql](june_vacancies.sql) | برای هر اقامتگاه، شناسه، نوع، نام میزبان و تعداد روزهای آزاد ژوئن ۲۰۲۳ را نشان بده. |

هر تاریخ آزاد فقط یک‌بار شمرده می‌شود. علامت آزاد بودن می‌تواند مقدار متنی `TRUE` در فایل دوره یا مقدار صحیح `1` در SQLite باشد. اقامتگاه‌های بدون روز آزاد در نما با مقدار صفر می‌آیند.

```powershell
Copy-Item bnb.db bnb-demo.db
sqlite3 -bail bnb-demo.db ".read june_vacancies.sql" "SELECT COUNT(*) AS listings, SUM(days_vacant > 0) AS with_vacancy, SUM(days_vacant = 0) AS without_vacancy FROM june_vacancies;"
```

خروجی دیتابیس دوره ۳٬۹۷۳ اقامتگاه است. ۱٬۸۹۵ اقامتگاه دست‌کم یک روز آزاد دارند و ۲٬۰۷۸ اقامتگاه مقدار صفر دارند.
