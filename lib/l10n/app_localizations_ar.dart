// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'تطبيقي';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get anErrorOccurred => 'حدث خطأ.';

  @override
  String get noResultsFound => 'لا توجد نتائج.';

  @override
  String get search => 'بحث…';
}
