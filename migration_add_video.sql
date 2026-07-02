-- ============================================================
-- 🔄 ترحيل: إضافة دعم الفيديو للدروس
-- شغّل هذا الملف فقط إذا كنت قد نفّذت schema.sql من قبل بالفعل.
-- (إن كنت تبدأ مشروعاً جديداً من الصفر، تجاهل هذا الملف
--  لأن video_url أصبح موجوداً مباشرة داخل schema.sql المحدّث)
-- ============================================================

ALTER TABLE contents
    ADD COLUMN IF NOT EXISTS video_url TEXT;

COMMENT ON COLUMN contents.video_url IS 'رابط يوتيوب اختياري لعرض الدرس كفيديو، مثال: https://www.youtube.com/watch?v=xxxxxxxxxxx';
