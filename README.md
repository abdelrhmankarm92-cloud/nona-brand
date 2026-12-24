# نونا براند · Nona Brand

متجر كتالوج لبراند ملابس حريمي محتشم: متجر (`index.html`) ولوحة إدارة (`dashboard.html`) على Vercel.

## المعمارية
- **Firebase Auth**: تسجيل دخول العملاء (إيميل/باسورد + Google). العملاء لازم يعملوا حساب قبل ما يشوفوا المتجر.
- **Firestore**: `customers/{uid}` (ملف العميل + اللون المختار)، `orders` (الطلبات)، `settings/brand` (اسم البراند والرقم والأقسام).
- **Supabase**: جدول `public.products` (المنتجات والصور). القراءة عامة، والكتابة بـ Firebase token عن طريق Third-Party Auth ومربوطة بـ uid المالكة.
- الصور بتتصغّر في المتصفح (900px, JPEG) وبتتخزن base64 جوه صف المنتج.

## الملفات
- `index.html` — المتجر: بوابة حساب، 4 ألوان، منتجات من Supabase، سلة وطلب على واتساب + تسجيل الطلب في Firestore.
- `dashboard.html` — لوحة المالكة: الطلبات، المنتجات (رفع/تعديل/حذف)، العملاء، الإعدادات.
- `fb-config.js` — مفاتيح Firebase العامة وإعدادات Supabase (publishable key بس).
- `firestore.rules` — القواعد المنشورة فعليًا على المشروع. أي تعديل هنا لازم يتنشر من Firebase Console.
- `001_init.sql` — سكيما Supabase كاملة (جدول + RLS + سياسات + grants + عينات). تشغيلها في SQL Editor تعيد بناء الجدول من الصفر.
- `sw.js` — service worker (cache: `nona-brand-v5`).
- `backup-README.md` + `export-products.sh` + `firestore-export-console.js` — النسخ الاحتياطي الأسبوعي.

## الحالة المعروفة
- مفيش نسخ احتياطي تلقائي على الخطط المجانية: لازم تصدير أسبوعي (شوف `backup-README.md`).
- صور المنتجات لسه جوه الصف (مش Storage)، فكتالوج كبير بياكل من حد الـ egress المجاني.
