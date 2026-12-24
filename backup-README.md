# نسخ احتياطي لنونا براند

الخطة المجانية مفيهاش نسخ احتياطي تلقائي: Supabase Free مفيهاش backups، وFirestore على Spark مفيهوش تصدير.
عشان كده بنعمل تصدير يدوي **كل أسبوع** ونحفظ الملفات في جوجل درايف أو على الجهاز.

## اللي بيتصدّر
1. `products.json` — جدول المنتجات من Supabase (بيتصدّر بـ سطر أوامر، مفتاح القراءة عام).
2. `customers.json` — حسابات العملاء من Firestore.
3. `orders.json` — الطلبات من Firestore.
4. `settings-brand.json` — اسم البراند والرقم والأقسام.

## طريقة التصدير (5 دقايق)

### أ) المنتجات (أي جهاز فيه bash)
```bash
bash export-products.sh            # بيعمل products.json في نفس المجلد
```

### ب) Firestore (حسابات + طلبات + إعدادات)
1. افتح https://nona-brand.vercel.app/dashboard.html وسجّلي دخول.
2. افتح Console المتصفح (F12 → Console).
3. الصق محتوى `firestore-export-console.js` وادوس Enter.
4. هيتنزّل ملف `nona-firestore-YYYY-MM-DD.json` فيه كل البيانات.

## استرجاع
- المنتجات: من Supabase → Table Editor → products → Import data من `products.json` (أو SQL Editor).
- Firestore: مفيش استرجاع تلقائي. الاسترجاع اليدوي من الملف معناه إعادة كتابة المستندات واحد واحد من Console أو من سكريبت. الملفات دي هي الحماية الوحيدة، فخليها في مكانين.

## ملاحظة
النسخة دي مش بتشمل الصور المرفوعة في Firebase Storage (مفيش صور هناك) — صور المنتجات محفوظة جوه صف المنتج، فهي جوه `products.json` تلقائيًا.
