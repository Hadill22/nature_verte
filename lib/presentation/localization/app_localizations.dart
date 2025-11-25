import 'package:flutter/material.dart';

class AppLocalizations {
  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  // النصوص بالعربية
  String get welcome => 'مرحباً بك في الطبيعة الخضراء';
  String get appTitle => 'الطبيعة الخضراء';
  String get natureVerte => 'Nature Verte';
  String get login => 'تسجيل الدخول';
  String get register => 'إنشاء حساب';
  String get childName => 'اسم الطفل';
  String get age => 'العمر';
  String get startPlaying => 'ابدأ اللعب';
  String get startAdventure => 'ابدأ المغامرة';
  String get level1 => 'فرز النفايات';
  String get level2 => 'زراعة الأشجار';
  String get level3 => 'حماية الكوكب';
  String get points => 'النقاط';
  String get trees => 'الأشجار';
  String get trash => 'النفايات';
  String myStats(String name) => 'إحصائيات $name';
  String get totalPoints => 'النقاط الكلية';
  String get plantedTrees => 'الأشجار المزروعة';
  String get collectedTrash => 'النفايات المجموعة';
  String get correct => 'صحيح! 👍';
  String get wrong => 'خطأ! حاول مرة أخرى';
  String get congratulations => 'أحسنت!';
  String get youEarned => 'لقد جمعت';
  String get pointsWord => 'نقطة';
  String get backToMenu => 'العودة إلى القائمة';
  String get whereToPut => 'أين تضع هذا النوع من النفايات؟';
  String get glass => 'الزجاج';
  String get plasticMetal => 'البلاستيك والمعادن';
  String get paper => 'الورق';
  String get organic => 'العضوي';
  String get wasteSorting => 'فرز النفايات';
  String get treePlanting => 'زراعة الأشجار';
  String get planetProtection => 'حماية الكوكب';
  String get step => 'الخطوة';
  String get completeStep => 'إكمال الخطوة';
  String get finishPlanting => 'إنهاء الزراعة';
  String get plantingSteps => 'خطوات الزراعة';
  String get digHole => 'احفر حفرة';
  String get placeTree => 'ضع الشجرة';
  String get coverSoil => 'غطي بالتربة';
  String get waterTree => 'اسقي الشجرة';
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => locale.languageCode == 'ar';

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return AppLocalizations();
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}