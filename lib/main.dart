import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'ds/app_theme.dart';
import 'l10n/app_localizations.dart';
import 'screens/splash_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  runApp(const GameFlapBirdApp());
}

class GameFlapBirdApp extends StatelessWidget {
  const GameFlapBirdApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'Flap Bird',
        theme: AppTheme.dark,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const SplashScreen(),
        debugShowCheckedModeBanner: false,
      );
}
