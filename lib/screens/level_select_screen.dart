import 'package:flutter/material.dart';

import '../ds/app_colors.dart';
import '../l10n/app_localizations.dart';
import 'gameplay_screen.dart';

class LevelSelectScreen extends StatelessWidget {
  const LevelSelectScreen({super.key});

  static const int _totalLevels = 10;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        title: Text(l10n.selectLevel, style: const TextStyle(color: AppColors.text)),
        iconTheme: const IconThemeData(color: AppColors.text),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(24),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4,
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
        ),
        itemCount: _totalLevels,
        itemBuilder: (context, index) {
          final phase = index + 1;
          return _LevelTile(phase: phase);
        },
      ),
    );
  }
}

class _LevelTile extends StatelessWidget {
  const _LevelTile({required this.phase});

  final int phase;

  @override
  Widget build(BuildContext context) => GestureDetector(
        onTap: () => Navigator.pushReplacement<void, void>(
          context,
          MaterialPageRoute<void>(builder: (_) => GameplayScreen(phase: phase)),
        ),
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.primary.withAlpha(40),
            border: Border.all(color: AppColors.secondary.withAlpha(100)),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Center(
            child: Text(
              '$phase',
              style: const TextStyle(
                color: AppColors.text,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      );
}
