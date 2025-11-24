// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'مدير العيادة';

  @override
  String get addPatient => 'إضافة مريض';

  @override
  String get editPatient => 'تعديل المريض';

  @override
  String get delete => 'حذف';

  @override
  String get cancel => 'إلغاء';

  @override
  String get save => 'حفظ';

  @override
  String get fullName => 'الاسم الكامل';

  @override
  String get age => 'العمر';

  @override
  String get gender => 'الجنس';

  @override
  String get male => 'ذكر';

  @override
  String get female => 'أنثى';

  @override
  String get other => 'آخر';

  @override
  String get phone => 'الهاتف';

  @override
  String get diagnosis => 'التشخيص/ملاحظات';

  @override
  String get patientDetails => 'تفاصيل المريض';

  @override
  String get noXraysYet => 'لا توجد أشعة حتى الآن. اضغط \"إضافة أشعة\" للرفع.';

  @override
  String get addXray => 'إضافة أشعة';

  @override
  String get xray => 'أشعة';

  @override
  String get deleteXrayTitle => 'حذف الأشعة';

  @override
  String get deleteXrayMessage => 'هل أنت متأكد أنك تريد حذف ملف الأشعة هذا؟';

  @override
  String get patients => 'المرضى';

  @override
  String get search => 'ابحث بالاسم أو الهاتف أو التاريخ';

  @override
  String get actions => 'إجراءات';

  @override
  String get edit => 'تعديل';

  @override
  String get requiredField => 'هذا الحقل مطلوب';

  @override
  String get invalidPhone => 'يجب أن يكون رقم الهاتف 10 أرقام على الأقل';

  @override
  String get invalidAge => 'يجب أن يكون العمر رقماً';

  @override
  String get language => 'اللغة';

  @override
  String get english => 'الإنجليزية';

  @override
  String get arabic => 'العربية';

  @override
  String get activation => 'التفعيل';

  @override
  String get license => 'الترخيص';

  @override
  String get activate => 'تفعيل';

  @override
  String get activationRequired => 'مطلوب التفعيل';

  @override
  String get activationSuccess => 'تم التفعيل بنجاح!';

  @override
  String get activationFailed => 'فشل التفعيل. حاول مرة أخرى.';

  @override
  String get noPatientsYet => 'لا يوجد مرضى بعد. اضغط + للإضافة.';

  @override
  String get deletePatientTitle => 'حذف المريض';

  @override
  String get deletePatientMessage => 'هل أنت متأكد أنك تريد حذف هذا المريض وجميع الأشعة؟';

  @override
  String get registrationDate => 'تاريخ التسجيل';

  @override
  String get createdAt => 'تاريخ الإنشاء';

  @override
  String get sortBy => 'ترتيب حسب';

  @override
  String get name => 'الاسم';

  @override
  String get newest => 'الأحدث';

  @override
  String get oldest => 'الأقدم';
}
