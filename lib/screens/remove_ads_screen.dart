import 'package:flutter/material.dart';

import '../ds/app_colors.dart';
import '../l10n/app_localizations.dart';
import '../widgets/primary_button.dart';

class RemoveAdsScreen extends StatelessWidget {
  const RemoveAdsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        title: Text(l10n.titleRemoveAds, style: const TextStyle(color: AppColors.text)),
        iconTheme: const IconThemeData(color: AppColors.text),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 32),
            Text(
              l10n.removeAdsDescription,
              textAlign: TextAlign.center,
              style: const TextStyle(color: AppColors.text, fontSize: 18),
            ),
            const SizedBox(height: 8),
            Text(
              l10n.removeAdsTrial,
              textAlign: TextAlign.center,
              style: const TextStyle(color: AppColors.secondary, fontSize: 14),
            ),
            const Spacer(),
            PrimaryButton(
              label: l10n.removeAdsAnnual,
              onPressed: () {/* RevenueCat purchase */},
            ),
            const SizedBox(height: 16),
            PrimaryButton(
              label: l10n.removeAdsMonthly,
              small: true,
              onPressed: () {/* RevenueCat purchase */},
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}
