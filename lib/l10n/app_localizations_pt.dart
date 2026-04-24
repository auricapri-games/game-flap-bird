// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'Flap Bird';

  @override
  String get buttonPlay => 'Jogar';

  @override
  String get buttonPlayAgain => 'Jogar Novamente';

  @override
  String get buttonHome => 'Início';

  @override
  String get buttonSettings => 'Configurações';

  @override
  String get buttonRemoveAds => 'Remover Anúncios';

  @override
  String get buttonLegal => 'Legal';

  @override
  String get buttonContinue => 'Continuar';

  @override
  String get labelScore => 'Pontos';

  @override
  String get labelBestScore => 'Melhor';

  @override
  String labelLevel(int level) {
    return 'Fase $level';
  }

  @override
  String get labelTapToStart => 'Toque para Começar';

  @override
  String get labelGameOver => 'Fim de Jogo';

  @override
  String get labelLevelComplete => 'Fase Completa!';

  @override
  String get titleSettings => 'Configurações';

  @override
  String get titleRemoveAds => 'Remover Anúncios';

  @override
  String get titleLegal => 'Legal';

  @override
  String get settingSound => 'Som';

  @override
  String get settingMusic => 'Música';

  @override
  String get removeAdsDescription => 'Jogue sem interrupções';

  @override
  String get removeAdsMonthly => 'Mensal — R\$9,90';

  @override
  String get removeAdsAnnual => 'Anual — R\$59,90';

  @override
  String get removeAdsTrial => '3 dias grátis';

  @override
  String get legalPrivacyPolicy => 'Política de Privacidade';

  @override
  String get legalTermsOfService => 'Termos de Serviço';

  @override
  String get legalOpenSource => 'Licenças Open Source';

  @override
  String get selectLevel => 'Selecionar Fase';
}
