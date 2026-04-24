import 'package:flutter/material.dart';

import '../ds/app_colors.dart';
import '../l10n/app_localizations.dart';

class LegalScreen extends StatelessWidget {
  const LegalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        title: Text(l10n.titleLegal, style: const TextStyle(color: AppColors.text)),
        iconTheme: const IconThemeData(color: AppColors.text),
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          _LegalTile(label: l10n.legalPrivacyPolicy),
          const Divider(color: AppColors.secondary),
          _LegalTile(label: l10n.legalTermsOfService),
          const Divider(color: AppColors.secondary),
          _LegalTile(label: l10n.legalOpenSource),
        ],
      ),
    );
  }
}

class _LegalTile extends StatelessWidget {
  const _LegalTile({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) => ListTile(
        title: Text(label, style: const TextStyle(color: AppColors.text)),
        trailing: const Icon(Icons.arrow_forward_ios, color: AppColors.secondary, size: 16),
        onTap: () {/* open webview */},
      );
}
