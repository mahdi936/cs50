# CS50 SQL 2023

مجموعهٔ کد و تمرین برای یک ویدیوی معرفی و هفت جلسهٔ شماره‌دار. ترتیب پوشه‌ها مطابق [پلی‌لیست رسمی CS50 SQL](https://www.youtube.com/playlist?list=PLhQjrBD2T382v1MBjNOhPu9SiJ1fsD4C0) است.

| ویدیو | راهنمای جلسه | تمرین‌ها |
| --- | --- | --- |
| معرفی | [Introduction](film-intro/README.md) | معرفی مسیر دوره |
| ۰ | [Querying](film-0-querying/README.md) | Cyberchase، 36 Views، Normals، Players |
| ۱ | [Relating](film-1-relating/README.md) | Packages, Please، DESE، Moneyball |
| ۲ | [Designing](film-2-designing/README.md) | ATL، Happy to Connect، Union Square Donuts |
| ۳ | [Writing](film-3-writing/README.md) | Meteorite Cleaning و نسخهٔ دفاعی Don’t Panic! |
| ۴ | [Viewing](film-4-viewing/README.md) | Census Taker، The Private Eye، Bed and Breakfast |
| ۵ | [Optimizing](film-5-optimizing/README.md) | your.harvard و مقایسهٔ برنامهٔ اجرا |
| ۶ | [Scaling](film-6-scaling/README.md) | Happy to Connect با MySQL، نسخهٔ دفاعی Don’t Panic! با Python و Java و نمونهٔ پروژهٔ نهایی |

در هر جلسه، `video-code` مثال‌های کلاس را دارد و `exercises` صورت سؤال فارسی، پاسخ و دادهٔ تمرین‌ها را در دسترس می‌گذارد. برای پیدا کردن فایل هر سؤال، از راهنمای جلسه وارد پوشهٔ تمرین شو.

تمرین‌ها و پرسش‌های داخل ویدیو در پوشهٔ `exercises/in-class` جلسه‌های ۰ تا ۶ آمده‌اند.

## اولین اجرا در PowerShell

```powershell
Set-Location 'D:\cs\film-0-querying\exercises\cyberchase'
sqlite3 -readonly cyberchase.db ".read 1.sql"
```

برای جلسه‌های ۰ تا ۵ از SQLite 3.39 یا جدیدتر استفاده کن. دستورهای `.read` و `.import` به محیط خط فرمان SQLite تعلق دارند. جلسهٔ ۶ از MySQL 8.4 یا جدیدتر، PostgreSQL، Python 3 و Java 17 استفاده می‌کند.

## منابع و دامنهٔ بررسی

محتوا با متن زمان‌دار ویدیوها، یادداشت‌ها، بسته‌های کد جلسه‌ها و صورت‌مسئله‌های نسخهٔ ۲۰۲۳ تطبیق داده شده است. متن معرفی و هر هفت جلسه از نسخهٔ یوتیوب بررسی شده و تصویر بخش‌های منتخب هر هشت ویدیو هم بازبینی شده است. بازبینی تصویری پیوسته و کامل انجام نشده است.

مثال‌های بهره‌برداری امنیتی به‌صورت دفاعی پیاده شده‌اند. جلسهٔ ۳ ثبت تغییر مجاز رمز را با Trigger نشان می‌دهد. جلسهٔ ۶ همان فرایند را در Python و Java و نمونهٔ Prepared Statement را در MySQL دارد. [راهنمای جلسهٔ ۳](film-3-writing/README.md) · [راهنمای جلسهٔ ۶](film-6-scaling/README.md)

هر ۳۶ فایل دیتابیس و CSV همراه مجموعه از نظر محتوای فایل با نسخه‌های داخل بسته‌های رسمی مطابقت داده شد.

کد و داده‌های اقتباس‌شده از دورهٔ **CS50’s Introduction to Databases with SQL**، هاروارد، با تدریس Carter Zenke و David J. Malan است. قالب‌بندی، سازمان‌دهی و برخی دستورها برای اجرای محلی تغییر کرده‌اند. مطالب اقتباس‌شده تحت مجوز **CC BY-NC-SA 4.0** هستند. [دورهٔ ۲۰۲۳](https://cs50.harvard.edu/sql/2023/) · [مجوز دوره](https://cs50.harvard.edu/sql/2023/license/) · [متن مجوز](https://creativecommons.org/licenses/by-nc-sa/4.0/)

## نتیجهٔ آزمون

در اجرای آفلاین `check50` نسخهٔ ۳٫۵٫۱ با SQLite ۳٫۴۰٫۱، ۱۲۴ مورد از ۱۲۶ مورد در ۱۶ مجموعه‌تمرین قبول شد. دو نتیجهٔ باقی‌مانده با معیارهای صورت‌مسئله جداگانه بررسی شدند. نمونه‌های برنامه‌نویسی دفاعی با تست محلی اجرا شدند و تمرین‌ها برای نمره ارسال نشدند. [نسخهٔ آزمون‌های CS50 SQL](https://github.com/cs50/problems/tree/14fa0f0307857971ba10df542acae057cc64ba36)

- [DESE، سؤال ۳](film-1-relating/README.md) با SQLite ۳٫۴۰٫۱ قبول شد. آخرین رقم‌های مقدار اعشاری در SQLite جدیدتر متفاوت است.
- [Meteorite Cleaning](film-3-writing/exercises/meteorites/README.md) شناسهٔ ۱ به قدیمی‌ترین سال معلوم می‌رسد. هر ۴۵٬۶۴۱ ردیف با محاسبه و مرتب‌سازی مستقل بررسی شد. آزمون رسمی ردیف‌های سال نامعلوم را در ابتدا انتظار دارد. [صورت تمرین](https://cs50.harvard.edu/sql/2023/psets/3/meteorites/#specification)
- [Bed and Breakfast، نمای June Vacancies](film-4-viewing/exercises/bnb/README.md) نما طبق صورت‌مسئله همهٔ اقامتگاه‌ها را نگه می‌دارد. شمارش مستقل تعداد روزهای آزاد هر ۳٬۹۷۳ اقامتگاه را تأیید کرد. آزمون رسمی روی دیتاست پنج‌ردیفی، دو ردیف در نما انتظار دارد. [صورت تمرین](https://cs50.harvard.edu/sql/2023/psets/4/bnb/#june-vacancies)

دستورهای SQLite جلسه‌های ۰ تا ۴ از پوشه‌های مربوطه اجرا شدند. در جلسهٔ ۳ هر دو روش Import پنج اثر را وارد کردند و چهار شمارش پایانی برای ۲۰ رأی با تصویر ترمینال مدرس مطابق بود. در جلسهٔ ۴، شش میانگین سالانه از View موقت و CTE یکسان بود و اتصال تازه View موقت را در دسترس نداشت.
