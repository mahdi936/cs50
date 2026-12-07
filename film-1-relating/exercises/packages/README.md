# Packages, Please

با `packages.db` از مسیر نشانی‌ها، بسته‌ها، اسکن‌ها و راننده‌ها عبور کن. برای هر سرنخ، پرس‌وجو و دلیلش را در [log.sql](log.sql) بنویس. پاسخ نهایی سه پرونده در [answers.txt](answers.txt) قرار دارد. [صورت تمرین رسمی](https://cs50.harvard.edu/sql/2023/psets/1/packages/)

| پرونده | سرنخ و نتیجهٔ خواسته‌شده |
| --- | --- |
| The Lost Letter | نامه‌ای از 900 Somerville Avenue به نشانی شبیه 2 Finnegan Street رفته است. نوع و نشانی محل تحویل را پیدا کن. |
| The Devious Delivery | یک بسته نشانی فرستنده ندارد. محتوای بسته و نوع محل تحویل را پیدا کن. |
| The Forgotten Gift | هدیه از 109 Tileston Street به مقصد 728 Maple Place فرستاده شده است. محتوا و راننده‌ای را که اکنون بسته را دارد مشخص کن. |

```powershell
sqlite3 -readonly packages.db ".read log.sql"
```
