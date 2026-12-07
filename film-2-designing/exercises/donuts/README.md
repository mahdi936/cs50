# Union Square Donuts

دیتابیس یک قنادی را طراحی کن. [صورت تمرین رسمی](https://cs50.harvard.edu/sql/2023/psets/2/donuts/)

- هر دونات نام، قیمت و وضعیت بدون گلوتن دارد و می‌تواند از چند ماده تشکیل شود.
- برای هر ماده نام، واحد و قیمت هر واحد را نگه دار. یک ماده ممکن است در چند محصول استفاده شود.
- سفارش به یک مشتری وصل می‌شود و می‌تواند چند نوع دونات با تعدادهای متفاوت داشته باشد.
- در دادهٔ نمونه، سفارش Luis Singh شامل سه دونات Belgian Dark Chocolate و دو دونات Back-To-School Sprinkles است. قیمت‌های نمونه با واحد سنت ذخیره می‌شوند. [طرح جدول‌ها](schema.sql) · [دادهٔ نمونه](sample.sql)

```powershell
sqlite3 -bail ':memory:' ".read schema.sql" ".read sample.sql" ".tables"
```
