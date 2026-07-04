import 'package:flutter/material.dart';

import 'package:base_flutter/core/config/app_config.dart';
import 'package:base_flutter/core/locale/fpn.dart';

/// Text that automatically converts digits to Persian when locale is `fa`.
class AppText extends StatelessWidget {
  const AppText(
    this.data, {
    super.key,
    this.style,
    this.textAlign,
    this.maxLines,
    this.overflow,
  });

  final String data;
  final TextStyle? style;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;

  static String localize(BuildContext context, String data) {
    if (!AppConfig.usePersianNumbers) return data;

    final isPersian = Localizations.localeOf(context).languageCode == 'fa';
    return isPersian ? fpn(data) : data;
  }

  @override
  Widget build(BuildContext context) {
    return Text(
      localize(context, data),
      style: style,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
    );
  }
}
