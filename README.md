# موقع استديو هارو: ملف تسليم للمبرمج / Handoff

موقع ثابت (ملف `index.html` واحد، من غير build) + Supabase للدخول وقاعدة البيانات.

## الموجود
- `index.html`: الموقع كله. مضبوط على مشروع Supabase الحالي:
  - `SB_URL` = https://gcqewpmcgrtocelnrmay.supabase.co
  - `SB_KEY` = publishable key (عام، آمن في المتصفح، الحماية بـ RLS)
  - `OWNER`  = studio.haro.eg.1.1@gmail.com
- `supabase.sql`: الجداول والـRLS. **اتنفذ بالفعل** على المشروع الحالي، ينفذ بس لو مشروع جديد.

## المطلوب
1. استضافة `index.html` على أي استضافة ثابتة (Netlify / Vercel / Cloudflare Pages / GitHub Pages).
   - على Netlify: لازم Project يكون **Public** (مش Private).
2. في Supabase: Authentication ← URL Configuration ← Site URL = رابط الموقع النهائي، وضيفه في Redirect URLs.
3. تسجيل حساب بإيميل OWNER من الموقع (دخول ← حساب جديد) وتأكيد الإيميل. بعدها تظهر "لوحة التحكم".
4. (اختياري) دومين مخصص + جوجل أدسنس: عدّل `ADS_CLIENT` و`ADS_SLOT` في أول سكريبت.

## ملاحظات تقنية
- الصلاحيات: owner (إيميل في جدول settings) ← كل حاجة. admin (جدول admins) ← نشر أنمي/مواسم/حلقات وحذف تعليقات. زائر مسجل ← تعليق وتقديم.
- مشاريع Supabase المجانية بتتوقف بعد أسبوع من عدم الاستخدام.
- ممنوع استخدام مفتاح service_role في الواجهة.
- Netlify أعطى ERR_CONNECTION_TIMED_OUT من شبكة المستخدم (مصر)، لو استمر جرّب استضافة تانية أو شبكة مختلفة.
