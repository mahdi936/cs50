# Don’t Panic! · تغییر مجاز رمز

این نمونهٔ دفاعی اکانت آزمایشی خودش را دارد. Python برای ساخت اکانت نمونه و هر دو زبان برای تغییر رمز استفاده می‌شوند. تغییر رمز با بررسی رمز قبلی، ذخیرهٔ هش جدید و ثبت رخداد در جدول `password_changes` انجام می‌شود.

از پوشهٔ همین تمرین، روی فایل تازه اجرا کن.

```powershell
sqlite3 credentials-demo.db ".read schema.sql"
python python/rotate_password.py credentials-demo.db init demo
python python/rotate_password.py credentials-demo.db rotate demo
javac -d java -cp 'java/lib/*' java/RotatePassword.java
java -cp 'java;java/lib/*' RotatePassword credentials-demo.db demo
sqlite3 -readonly credentials-demo.db "SELECT username, changed_at FROM password_changes;"
```

برنامه رمزها را در ترمینال به‌صورت تعاملی می‌گیرد. Python و Java از قالب مشترک هش استفاده می‌کنند و می‌توان تغییر رمز را در هر دو جهت روی یک حساب آزمایشی ادامه داد. هر تغییر موفق یک ردیف ثبت می‌کند. رمز فعلی نادرست یا هش ذخیره‌شدهٔ خراب با پیام رد اعتبار مواجه می‌شود و حساب یا گزارش تغییر نمی‌کند. اگر دو درخواست با یک رمز فعلی هم‌زمان برسند، فقط یک تغییر ثبت می‌شود. JAR در پوشهٔ `java/lib` از بستهٔ توزیع رسمی تمرین Java آمده و برای اجرا لازم است.
