import 'package:flutter/material.dart';

import '../app_theme.dart';
import '../l10n/app_localizations.dart';
import '../locale_controller.dart';

class AppAssets {
  static const String logo_path = 'assets/images/mcd_logo.png';
  static const String skyline_path = 'assets/images/skyline.png';
}

class LanguageToggleButton extends StatelessWidget {
  const LanguageToggleButton({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isEnglish = Localizations.localeOf(context).languageCode == 'en';
    return TextButton(
      onPressed: toggleLocale,
      child: Text(isEnglish ? l10n.arabic : l10n.english),
    );
  }
}

class BrandAppBar extends StatelessWidget implements PreferredSizeWidget {
  final bool centerLogo;

  const BrandAppBar({super.key, this.centerLogo = false});

  @override
  Size get preferredSize => const Size.fromHeight(70);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      actions: const [
        LanguageToggleButton(),
      ],
      toolbarHeight: 70,
      centerTitle: centerLogo,
      title: Image.asset(AppAssets.logo_path, height: 40),
    );
  }
}

class AppScaffold extends StatelessWidget {
  final Widget child;
  final bool centerLogo;

  const AppScaffold({
    super.key,
    required this.child,
    this.centerLogo = false
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BrandAppBar(centerLogo: centerLogo,),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(24),
              child: child,
            ),
            Image.asset(
              AppAssets.skyline_path,
              width: double.infinity,
              fit: BoxFit.fitWidth,
            )
          ],
        ),
      ),
    );
  }
}

class GradientButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final double height;
  final double? width;

  const GradientButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.height = 44,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        gradient: AppColors.pkiGradient,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(22),
          onTap: onPressed,
          child: Center(
            child: Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
    );
  }
}