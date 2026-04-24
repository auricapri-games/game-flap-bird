// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Flap Bird';

  @override
  String get buttonPlay => 'Jugar';

  @override
  String get buttonPlayAgain => 'Jugar de Nuevo';

  @override
  String get buttonHome => 'Inicio';

  @override
  String get buttonSettings => 'Ajustes';

  @override
  String get buttonRemoveAds => 'Quitar Anuncios';

  @override
  String get buttonLegal => 'Legal';

  @override
  String get buttonContinue => 'Continuar';

  @override
  String get labelScore => 'Puntos';

  @override
  String get labelBestScore => 'Récord';

  @override
  String labelLevel(int level) {
    return 'Nivel $level';
  }

  @override
  String get labelTapToStart => 'Toca para Comenzar';

  @override
  String get labelGameOver => 'Juego Terminado';

  @override
  String get labelLevelComplete => '¡Nivel Completado!';

  @override
  String get titleSettings => 'Ajustes';

  @override
  String get titleRemoveAds => 'Quitar Anuncios';

  @override
  String get titleLegal => 'Legal';

  @override
  String get settingSound => 'Sonido';

  @override
  String get settingMusic => 'Música';

  @override
  String get removeAdsDescription => 'Juega sin interrupciones';

  @override
  String get removeAdsMonthly => 'Mensual — R\$9,90';

  @override
  String get removeAdsAnnual => 'Anual — R\$59,90';

  @override
  String get removeAdsTrial => '3 días gratis';

  @override
  String get legalPrivacyPolicy => 'Política de Privacidad';

  @override
  String get legalTermsOfService => 'Términos de Servicio';

  @override
  String get legalOpenSource => 'Licencias Open Source';

  @override
  String get selectLevel => 'Seleccionar Nivel';
}
