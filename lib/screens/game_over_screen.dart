import 'package:flutter/material.dart';

import '../ds/app_colors.dart';
import '../l10n/app_localizations.dart';
import '../widgets/primary_button.dart';
import '../widgets/score_display.dart';
import '../widgets/sprite_widget.dart';
import 'gameplay_screen.dart';
import 'home_screen.dart';

class GameOverScreen extends StatelessWidget {
  const GameOverScreen({super.key, required this.score, required this.phase});

  final int score;
  final int phase;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/sprites/textGameOver.png', width: 200),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(l10n.labelScore, style: const TextStyle(color: AppColors.secondary)),
                const SizedBox(width: 8),
                ScoreDisplay(score: score),
              ],
            ),
            const SizedBox(height: 32),
            PrimaryButton(
              label: l10n.buttonPlayAgain,
              onPressed: () => Navigator.pushReplacement<void, void>(
                context,
                MaterialPageRoute<void>(
                  builder: (_) => GameplayScreen(phase: phase),
                ),
              ),
            ),
            const SizedBox(height: 16),
            PrimaryButton(
              label: l10n.buttonHome,
              small: true,
              onPressed: () => Navigator.pushAndRemoveUntil<void>(
                context,
                MaterialPageRoute<void>(builder: (_) => const HomeScreen()),
                (_) => false,
              ),
            ),
            const SizedBox(height: 16),
            const SpriteWidget(assetPath: 'assets/sprites/medalSilver.png', width: 48),
          ],
        ),
      ),
    );
  }
}
