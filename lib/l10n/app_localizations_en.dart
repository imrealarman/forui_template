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

  @override
  String get toastDemoTitle => 'Open a real toast';

  @override
  String get toastDemoSubtitle =>
      'Toasts render fixed on the screen. Change position to open a toast from that edge.';

  @override
  String get toastPromise => 'Promise';

  @override
  String get toastSuccess => 'Success';

  @override
  String get toastError => 'Error';

  @override
  String get toastClear => 'Clear';

  @override
  String get toastPromiseTitle => 'Publishing component';

  @override
  String get toastPromiseDescription =>
      'Bundling source, preview, and registry metadata.';

  @override
  String get toastPromiseCompleteTitle => 'Publish complete';

  @override
  String get toastPromiseCompleteDescription =>
      'Toast updated in-place from loading to success.';

  @override
  String get toastSuccessTitle => 'Component published';

  @override
  String get toastSuccessDescription =>
      'Registry endpoint and raw source are available.';

  @override
  String get toastErrorTitle => 'Snapshot failed';

  @override
  String get toastErrorDescription => 'Retry after the browser target settles.';

  @override
  String get toastPositionChangedTitle => 'Position changed';

  @override
  String toastPositionChangedDescription(String position) {
    return 'New toasts open from $position.';
  }

  @override
  String get overflowActionsDemoTitle => 'Overflow actions';

  @override
  String get overflowActionsDemoSubtitle =>
      'Primary actions stay visible. Tap the toggle to spring open extra controls.';

  @override
  String get overflowActionsOpen => 'Open action rail';

  @override
  String get overflowActionsClose => 'Collapse action rail';

  @override
  String get overflowActionPreview => 'Preview';

  @override
  String get overflowActionPin => 'Pin';

  @override
  String get overflowActionBranch => 'Branch';

  @override
  String get overflowActionSchedule => 'Schedule';

  @override
  String get shineBorderDemoTitle => 'Shine border';

  @override
  String get shineBorderDemoSubtitle =>
      'Animated gradient border overlay with configurable colors and speed.';

  @override
  String get shineBorderCardTitle => 'Shine Border';

  @override
  String get shineBorderCardDescription =>
      'A moving radial highlight travels around the card edge.';

  @override
  String get buttonColorfulDemoTitle => 'Colorful button';

  @override
  String get buttonColorfulDemoSubtitle =>
      'Vivid orange gradient fill with a thin animated border and smooth hover motion.';

  @override
  String get buttonColorfulLabel => 'Get started';
}
