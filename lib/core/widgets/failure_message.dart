import 'package:shop_mate/core/result/app_failure.dart';
import 'package:shop_mate/l10n/l10n.dart';

extension AppFailureMessage on AppFailure {
  /// The text to show the user for this failure. `message` stays for logs.
  String localized(AppLocalizations l10n) => switch (this) {
    NetworkFailure() => l10n.errorNetwork,
    TimeoutFailure() => l10n.errorTimeout,
    UnauthorizedFailure() => l10n.errorUnauthorized,
    ServerFailure() => l10n.errorServer,
    UnknownFailure() => l10n.errorUnknown,
  };
}
