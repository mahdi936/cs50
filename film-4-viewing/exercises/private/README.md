# The Private Eye

`private.db` حاوی جمله‌های The Adventures of Sherlock Holmes است. سه عدد هر سرنخ به‌ترتیب شناسهٔ جمله، جایگاه شروع از یک و طول قطعه را مشخص می‌کنند. با `SUBSTR` قطعه‌ها را استخراج کن و به ترتیب سرنخ‌ها در نمای `message` قرار بده. نما فقط ستون `phrase` را داشته باشد. [سرنخ‌ها و صورت تمرین رسمی](https://cs50.harvard.edu/sql/2023/psets/4/private/)

[private.sql](private.sql) همهٔ سرنخ‌ها را از نو در یک CTE تعریف می‌کند و نمای نهایی را می‌سازد.

```powershell
Copy-Item private.db private-demo.db
sqlite3 -bail private-demo.db ".read private.sql" "SELECT phrase FROM message;"
```
