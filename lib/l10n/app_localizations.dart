import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_fa.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('fa'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Base Flutter'**
  String get appTitle;

  /// No description provided for @homeTitle.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get homeTitle;

  /// No description provided for @productsTitle.
  ///
  /// In en, this message translates to:
  /// **'Products'**
  String get productsTitle;

  /// No description provided for @countLabel.
  ///
  /// In en, this message translates to:
  /// **'Count: {count}'**
  String countLabel(int count);

  /// No description provided for @increase.
  ///
  /// In en, this message translates to:
  /// **'Increase'**
  String get increase;

  /// No description provided for @viewProducts.
  ///
  /// In en, this message translates to:
  /// **'View products'**
  String get viewProducts;

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading…'**
  String get loading;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @emptyProductsTitle.
  ///
  /// In en, this message translates to:
  /// **'No products yet'**
  String get emptyProductsTitle;

  /// No description provided for @emptyProductsMessage.
  ///
  /// In en, this message translates to:
  /// **'Products will appear here once available.'**
  String get emptyProductsMessage;

  /// No description provided for @errorGeneric.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get errorGeneric;

  /// No description provided for @errorNetwork.
  ///
  /// In en, this message translates to:
  /// **'Network error. Check your connection.'**
  String get errorNetwork;

  /// No description provided for @productPrice.
  ///
  /// In en, this message translates to:
  /// **'{price} Toman'**
  String productPrice(String price);

  /// No description provided for @toastDemoTitle.
  ///
  /// In en, this message translates to:
  /// **'Open a real toast'**
  String get toastDemoTitle;

  /// No description provided for @toastDemoSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Toasts render fixed on the screen. Change position to open a toast from that edge.'**
  String get toastDemoSubtitle;

  /// No description provided for @toastPromise.
  ///
  /// In en, this message translates to:
  /// **'Promise'**
  String get toastPromise;

  /// No description provided for @toastSuccess.
  ///
  /// In en, this message translates to:
  /// **'Success'**
  String get toastSuccess;

  /// No description provided for @toastError.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get toastError;

  /// No description provided for @toastClear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get toastClear;

  /// No description provided for @toastPromiseTitle.
  ///
  /// In en, this message translates to:
  /// **'Publishing component'**
  String get toastPromiseTitle;

  /// No description provided for @toastPromiseDescription.
  ///
  /// In en, this message translates to:
  /// **'Bundling source, preview, and registry metadata.'**
  String get toastPromiseDescription;

  /// No description provided for @toastPromiseCompleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Publish complete'**
  String get toastPromiseCompleteTitle;

  /// No description provided for @toastPromiseCompleteDescription.
  ///
  /// In en, this message translates to:
  /// **'Toast updated in-place from loading to success.'**
  String get toastPromiseCompleteDescription;

  /// No description provided for @toastSuccessTitle.
  ///
  /// In en, this message translates to:
  /// **'Component published'**
  String get toastSuccessTitle;

  /// No description provided for @toastSuccessDescription.
  ///
  /// In en, this message translates to:
  /// **'Registry endpoint and raw source are available.'**
  String get toastSuccessDescription;

  /// No description provided for @toastErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'Snapshot failed'**
  String get toastErrorTitle;

  /// No description provided for @toastErrorDescription.
  ///
  /// In en, this message translates to:
  /// **'Retry after the browser target settles.'**
  String get toastErrorDescription;

  /// No description provided for @toastPositionChangedTitle.
  ///
  /// In en, this message translates to:
  /// **'Position changed'**
  String get toastPositionChangedTitle;

  /// No description provided for @toastPositionChangedDescription.
  ///
  /// In en, this message translates to:
  /// **'New toasts open from {position}.'**
  String toastPositionChangedDescription(String position);

  /// No description provided for @overflowActionsDemoTitle.
  ///
  /// In en, this message translates to:
  /// **'Overflow actions'**
  String get overflowActionsDemoTitle;

  /// No description provided for @overflowActionsDemoSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Primary actions stay visible. Tap the toggle to spring open extra controls.'**
  String get overflowActionsDemoSubtitle;

  /// No description provided for @overflowActionsOpen.
  ///
  /// In en, this message translates to:
  /// **'Open action rail'**
  String get overflowActionsOpen;

  /// No description provided for @overflowActionsClose.
  ///
  /// In en, this message translates to:
  /// **'Collapse action rail'**
  String get overflowActionsClose;

  /// No description provided for @overflowActionPreview.
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get overflowActionPreview;

  /// No description provided for @overflowActionPin.
  ///
  /// In en, this message translates to:
  /// **'Pin'**
  String get overflowActionPin;

  /// No description provided for @overflowActionBranch.
  ///
  /// In en, this message translates to:
  /// **'Branch'**
  String get overflowActionBranch;

  /// No description provided for @overflowActionSchedule.
  ///
  /// In en, this message translates to:
  /// **'Schedule'**
  String get overflowActionSchedule;

  /// No description provided for @shineBorderDemoTitle.
  ///
  /// In en, this message translates to:
  /// **'Shine border'**
  String get shineBorderDemoTitle;

  /// No description provided for @shineBorderDemoSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Animated gradient border overlay with configurable colors and speed.'**
  String get shineBorderDemoSubtitle;

  /// No description provided for @shineBorderCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Shine Border'**
  String get shineBorderCardTitle;

  /// No description provided for @shineBorderCardDescription.
  ///
  /// In en, this message translates to:
  /// **'A moving radial highlight travels around the card edge.'**
  String get shineBorderCardDescription;

  /// No description provided for @buttonColorfulDemoTitle.
  ///
  /// In en, this message translates to:
  /// **'Colorful button'**
  String get buttonColorfulDemoTitle;

  /// No description provided for @buttonColorfulDemoSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Vivid orange gradient fill with a thin animated border and smooth hover motion.'**
  String get buttonColorfulDemoSubtitle;

  /// No description provided for @buttonColorfulLabel.
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get buttonColorfulLabel;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'fa'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'fa':
      return AppLocalizationsFa();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
