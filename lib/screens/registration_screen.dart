import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../widgets/app_shared.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.registrationTitle),
        actions: const [
          LanguageToggleButton(),
        ],
      ),
    );
  }
}