// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Flap Bird';

  @override
  String get buttonPlay => 'Play';

  @override
  String get buttonPlayAgain => 'Play Again';

  @override
  String get buttonHome => 'Home';

  @override
  String get buttonSettings => 'Settings';

  @override
  String get buttonRemoveAds => 'Remove Ads';

  @override
  String get buttonLegal => 'Legal';

  @override
  String get buttonContinue => 'Continue';

  @override
  String get labelScore => 'Score';

  @override
  String get labelBestScore => 'Best Score';

  @override
  String labelLevel(int level) {
    return 'Level $level';
  }

  @override
  String get labelTapToStart => 'Tap to Start';

  @override
  String get labelGameOver => 'Game Over';

  @override
  String get labelLevelComplete => 'Level Complete!';

  @override
  String get titleSettings => 'Settings';

  @override
  String get titleRemoveAds => 'Remove Ads';

  @override
  String get titleLegal => 'Legal';

  @override
  String get settingSound => 'Sound';

  @override
  String get settingMusic => 'Music';

  @override
  String get removeAdsDescription => 'Enjoy Flap Bird without interruptions';

  @override
  String get removeAdsMonthly => 'Monthly — R\$9.90';

  @override
  String get removeAdsAnnual => 'Annual — R\$59.90';

  @override
  String get removeAdsTrial => '3 days free trial';

  @override
  String get legalPrivacyPolicy => 'Privacy Policy';

  @override
  String get legalTermsOfService => 'Terms of Service';

  @override
  String get legalOpenSource => 'Open Source Licenses';

  @override
  String get selectLevel => 'Select Level';
}
