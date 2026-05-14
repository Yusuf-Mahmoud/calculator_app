# Calculator App

هذا المشروع هو تطبيق آلة حاسبة بسيط مبني باستخدام Flutter، وقد تم فصل الكود وفقًا لـ Clean Architecture.

## بنية المشروع

- `lib/main.dart`
  - نقطة الدخول إلى التطبيق.
  - ينشئ `MaterialApp` ويعرض `CalculatorPage`.

- `lib/features/calculator/presentation/pages/calculator_page.dart`
  - واجهة المستخدم (Presentation layer).
  - يعرض شاشة الآلة الحاسبة ويستجيب لأحداث الضغط على الأزرار.

- `lib/features/calculator/presentation/controllers/calculator_controller.dart`
  - منطق العرض والتعامل مع الحالة.
  - يستخدم Use Case لمعالجة بيانات الأزرار.

- `lib/features/calculator/presentation/widgets/calc_button.dart`
  - مكوّن الزر العام المستخدم في شبكات الأزرار.

- `lib/features/calculator/domain/entities/calculator_state.dart`
  - الكيان (Entity) الذي يصف حالة الآلة الحاسبة.

- `lib/features/calculator/domain/usecases/calculate_button_usecase.dart`
  - حالات الاستخدام (Use Case) التي تنفذ منطق الحساب.

## كيف تم تقسيم Clean Architecture

- Presentation: واجهة المستخدم وحالة الواجهة.
- Domain: منطق الحساب والكيانات.
- Data: لا توجد بيانات خارجية في هذا التطبيق البسيط، لذلك تم الاقتصار على Domain و Presentation.

## تشغيل المشروع

1. افتح المشروع في VS Code أو Android Studio.
2. تأكد من تثبيت Flutter SDK.
3. شغل الأمر:

```bash
flutter pub get
flutter run
```

## اختبار التطبيق

لا يوجد اختبارات مخصصة في الوقت الحالي، لكن يمكنك إضافة وحدات اختبار على الشكل التالي:

- اختبار `CalculateButtonUseCase` في `lib/features/calculator/domain/usecases/`
- اختبار `CalculatorController` في `lib/features/calculator/presentation/controllers/`

## ملاحظات

- تم فصل منطق الحساب عن واجهة المستخدم لتسهيل الصيانة.
- أي تطور لميزات جديدة يمكن إضافته في المجال (`domain`) بدون تعديل واجهة العرض مباشرة.
