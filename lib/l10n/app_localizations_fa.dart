// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Persian (`fa`).
class AppLocalizationsFa extends AppLocalizations {
  AppLocalizationsFa([String locale = 'fa']) : super(locale);

  @override
  String get appTitle => 'بیس فلاتر';

  @override
  String get homeTitle => 'خانه';

  @override
  String get productsTitle => 'محصولات';

  @override
  String countLabel(int count) {
    return 'تعداد: $count';
  }

  @override
  String get increase => 'افزایش';

  @override
  String get viewProducts => 'مشاهده محصولات';

  @override
  String get loading => 'در حال بارگذاری…';

  @override
  String get retry => 'تلاش مجدد';

  @override
  String get emptyProductsTitle => 'محصولی وجود ندارد';

  @override
  String get emptyProductsMessage =>
      'محصولات پس از در دسترس بودن اینجا نمایش داده می‌شوند.';

  @override
  String get errorGeneric => 'خطایی رخ داد';

  @override
  String get errorNetwork => 'خطای شبکه. اتصال خود را بررسی کنید.';

  @override
  String productPrice(String price) {
    return '$price تومان';
  }
}
