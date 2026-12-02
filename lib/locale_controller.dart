import 'package:flutter/material.dart';

final ValueNotifier<Locale> appLocale = ValueNotifier(const Locale('en'));
void toggleLocale() {
  appLocale.value = appLocale.value.languageCode == 'en'
      ? const Locale('ar')
      : const Locale('en');
}
