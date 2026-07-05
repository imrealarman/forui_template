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

  @override
  String get toastDemoTitle => 'نمایش اعلان';

  @override
  String get toastDemoSubtitle =>
      'اعلان‌ها روی صفحه ثابت نمایش داده می‌شوند. موقعیت را تغییر دهید تا از همان لبه باز شوند.';

  @override
  String get toastPromise => 'وعده';

  @override
  String get toastSuccess => 'موفق';

  @override
  String get toastError => 'خطا';

  @override
  String get toastClear => 'پاک کردن';

  @override
  String get toastPromiseTitle => 'در حال انتشار کامپوننت';

  @override
  String get toastPromiseDescription => 'بسته‌بندی سورس، پیش‌نمایش و متادیتا .';

  @override
  String get toastPromiseCompleteTitle => 'انتشار کامل شد';

  @override
  String get toastPromiseCompleteDescription =>
      'اعلان از loading به success به‌روزرسانی شد.';

  @override
  String get toastSuccessTitle => 'کامپوننت منتشر شد';

  @override
  String get toastSuccessDescription =>
      'endpoint رجیstry و سورس خام در دسترس است.';

  @override
  String get toastErrorTitle => 'اسnapshot ناموفق';

  @override
  String get toastErrorDescription =>
      'پس از آماده شدن target مرورگر دوباره تلاش کنید.';

  @override
  String get toastPositionChangedTitle => 'موقعیت تغییر کرد';

  @override
  String toastPositionChangedDescription(String position) {
    return 'اعلان‌های جدید از $position باز می‌شوند.';
  }

  @override
  String get overflowActionsDemoTitle => 'عملیات سرریز';

  @override
  String get overflowActionsDemoSubtitle =>
      'عملیات اصلی همیشه نمایان هستند. برای باز کردن کنترل‌های بیشتر، دکمه را بزنید.';

  @override
  String get overflowActionsOpen => 'باز کردن نوار عملیات';

  @override
  String get overflowActionsClose => 'بستن نوار عملیات';

  @override
  String get overflowActionPreview => 'پیش‌نمایش';

  @override
  String get overflowActionPin => 'سنجاق';

  @override
  String get overflowActionBranch => 'شاخه';

  @override
  String get overflowActionSchedule => 'زمان‌بندی';

  @override
  String get shineBorderDemoTitle => 'حاشیه درخشان';

  @override
  String get shineBorderDemoSubtitle =>
      'حاشیه گرادیانی متحرک با رنگ و سرعت قابل تنظیم.';

  @override
  String get shineBorderCardTitle => 'Shine Border';

  @override
  String get shineBorderCardDescription =>
      'یک هایلایت شعاعی متحرک دور لبه کارت حرکت می‌کند.';

  @override
  String get buttonColorfulDemoTitle => 'دکمه رنگی';

  @override
  String get buttonColorfulDemoSubtitle =>
      'پر کردن گرادیانی نارنجی با حاشیه نازک متحرک و انیمیشن نرم هنگام هاور.';

  @override
  String get buttonColorfulLabel => 'شروع کنید';
}
