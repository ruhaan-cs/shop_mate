import 'package:flutter/widgets.dart';
import 'package:shop_mate/l10n/gen/app_localizations.dart';

export 'package:shop_mate/l10n/gen/app_localizations.dart';

extension AppLocalizationsX on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}
