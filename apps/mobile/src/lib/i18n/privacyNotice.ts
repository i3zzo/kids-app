// The privacy notice parents agree to when they create a family.
// DRAFT: must be reviewed by a lawyer against Egypt's Personal Data Protection
// Law (No. 151 of 2020) and its Executive Regulations before launch. Text in [brackets] is for Ezzo to fill in.
// When the wording changes in a way that matters, publish a new version in
// public.privacy_versions and update PRIVACY_VERSION in lib/api.ts.
import { APP_NAME } from '../brand';

export type NoticeSection = { title: string; body: string };

export const privacyNotice: Record<'ar' | 'en', NoticeSection[]> = {
  ar: [
    { title: 'إحنا مين', body: `${APP_NAME.ar} تطبيق لتنظيم حياة العيلة مع الأطفال في القاهرة الكبرى، بتديره [الاسم القانوني للشركة]. للتواصل بخصوص الخصوصية: [بريد الخصوصية].` },
    {
      title: 'بنحفظ إيه',
      body: 'رقم موبايلك (لتسجيل الدخول بس). اسم العيلة. عن كل طفل: الاسم الأول وتاريخ الميلاد والنوع، والجنسية بشكل عام (مصري / عربي / تانية) لو اخترتها. واللي بتضيفه بنفسك: مواعيد النتيجة، وسجل التطعيمات، والطلبات، وتقدمك في الإجراءات الحكومية. وإعدادات التنبيهات ورمز الإشعارات بتاع موبايلك. وسجلات أمان قصيرة (أوقات محاولات أكواد الدعوة واستخدام الذكاء الاصطناعي) عشان نمنع سوء الاستخدام.\nعمرنا ما بنطلب الرقم القومي ولا رقم الباسبور ولا صور الأطفال.',
    },
    {
      title: 'الاحتياجات الخاصة (بيانات حساسة)',
      body: `لو حبيت، تقدر تحفظ احتياجات طفلك الخاصة وملاحظة قصيرة ومعاه كارت إعاقة ولا لأ. دي بيانات صحية حساسة: أبو الطفل وأمه في العيلة بس اللي بيشوفوها، وعمرها ما بتتبعت للذكاء الاصطناعي، ولا بتتكتب في الإشعارات، وفريق ${APP_NAME.ar} مايقدرش يشوفها. تقدر تمسحها في أي وقت من صفحة الطفل.`,
    },
    { title: 'ليه', body: 'عشان نعرضلك النتيجة والتطعيمات والطلبات والنصايح المناسبة لسن طفلك، ونبعتلك التذكيرات اللي بتختارها. ومفيش أي سبب تاني.' },
    {
      title: 'مين بيشوف بياناتك',
      body: `إنت والأب أو الأم اللي بتدعوه بس. فريق ${APP_NAME.ar} مايقدرش يشوف بيانات العائلات. مش بنبيع البيانات، ومش بنعرض إعلانات مبنية على بيانات أطفالك.`,
    },
    {
      title: 'بتتحفظ فين',
      body: 'على سيرفرات في [بلد الخوادم]. كود الدخول بيتبعت في رسالة SMS عن طريق [اسم المزوّد]. وقت تسجيل الدخول، Cloudflare Turnstile بيتأكد إنك مش برنامج آلي، باستخدام عنوان IP ومعلومات المتصفح في الجهاز. التذكيرات بتعدي على خدمة الإشعارات بتاعة Expo وApple وGoogle، وممكن يكون فيها اسم طفلك الأول واسم الميعاد.',
    },
    {
      title: 'الذكاء الاصطناعي',
      body: 'لما تستخدم «خلّي النصايح على مقاس طفلك» بنبعت لمزوّد الذكاء الاصطناعي سن طفلك بالشهور ونوعه بس، من غير الاسم ولا أي حاجة تانية. ممكن يكون المزوّد بره مصر، ومش بيستخدم البيانات دي في تدريب نماذجه.',
    },
    {
      title: 'حقوقك',
      body: 'في أي وقت، من «العيلة ← الخصوصية وبياناتك»، تقدر تنزّل نسخة من كل بياناتك أو تمسح حسابك نهائي. المسح بيحصل فوراً. النسخ الاحتياطية على السيرفر بتتمسح لوحدها خلال [عدد] يوم.',
    },
    { title: 'التغييرات', body: 'لو غيّرنا الإشعار ده تغيير مهم، هنطلب موافقتك من جديد جوه التطبيق.' },
  ],
  en: [
    { title: 'Who we are', body: `${APP_NAME.en} is an app for organising family life with children in Greater Cairo, run by [company legal name]. Privacy contact: [privacy email].` },
    {
      title: 'What we keep',
      body: "Your phone number (for sign-in only). Your family name. For each child: first name, birth date, gender, and a broad nationality group (Egyptian / Arab / other) if you choose one. What you add yourself: calendar events, vaccination records, supplies, and your progress in government guides. Your reminder settings and your phone's notification token. Short security logs (times of invite-code attempts and AI requests) to stop abuse.\nWe never ask for national ID or passport numbers, or photos of children.",
    },
    {
      title: 'Special needs (sensitive data)',
      body: `If you choose to, you can save your child's special needs, a short note and whether they have a disability card. This is sensitive health data: only the child's parents in your family can see it. It is never sent to the AI, never written into notification text, and the ${APP_NAME.en} team cannot see it. You can clear it at any time from the child's page.`,
    },
    { title: 'Why', body: "To show you the calendar, vaccinations, supplies and tips that fit your child's age, and to send the reminders you choose. Nothing else." },
    {
      title: 'Who can see it',
      body: `Only you and the other parent you invite. The ${APP_NAME.en} team cannot see family data. We don't sell data, and we don't show ads based on your children's data.`,
    },
    {
      title: 'Where it is kept',
      body: "On servers in [country of the servers]. Your sign-in code is sent by SMS through [SMS provider]. At sign-in, Cloudflare Turnstile checks that you are not a bot, using your IP address and browser information from the device. Reminders pass through the Expo, Apple and Google notification services and can include your child's first name and the event name.",
    },
    {
      title: 'AI',
      body: "When you use \"Personalise with AI\", we send the AI provider only your child's age in months and gender, never the name or anything else. The provider may be outside Egypt and does not train its models on this data.",
    },
    {
      title: 'Your rights',
      body: 'At any time, from Family > Privacy and your data, you can download a copy of all your data or permanently delete your account. Deletion is immediate. Server backups are erased automatically within [number] days.',
    },
    { title: 'Changes', body: "If we change this notice in a way that matters, we'll ask for your agreement again in the app." },
  ],
};
