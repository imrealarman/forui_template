// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Base Flutter';

  @override
  String get homeTitle => 'Home';

  @override
  String get productsTitle => 'Products';

  @override
  String countLabel(int count) {
    return 'Count: $count';
  }

  @override
  String get increase => 'Increase';

  @override
  String get viewProducts => 'View products';

  @override
  String get loading => 'Loading…';

  @override
  String get retry => 'Retry';

  @override
  String get emptyProductsTitle => 'No products yet';

  @override
  String get emptyProductsMessage =>
      'Products will appear here once available.';

  @override
  String get errorGeneric => 'Something went wrong';

  @override
  String get errorNetwork => 'Network error. Check your connection.';

  @override
  String productPrice(String price) {
    return '$price Toman';
  }
}
