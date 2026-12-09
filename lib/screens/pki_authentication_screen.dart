import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../l10n/app_localizations.dart';

import '../widgets/app_shared.dart';
import '../app_theme.dart';

class _PkiCard extends StatelessWidget {
  final Widget child;

  const _PkiCard({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: child,
    );
  }
}

class RegisterWithCard extends StatelessWidget {
  const RegisterWithCard({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return _PkiCard(
      child: Column(
        children: [
          Row(
            children: [
              ShaderMask(
                blendMode: BlendMode.srcIn,
                shaderCallback: (bounds) => const LinearGradient(
                  colors: [AppColors.tealStart, AppColors.greenEnd],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ).createShader(bounds),
                child: const Icon(
                  Icons.badge_outlined,
                  size: 64,
                  color: Colors.white,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.registerIdCard,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppColors.tealStart,
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      l10n.registerIdDescription,
                      style: TextStyle(fontSize: 12, color: Colors.black54),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          GradientButton(
            label: l10n.pkiRegister,
            width: 160,
            onPressed: () {
              // TODO: register with ID card
            },
          ),
        ],
      ),
    );
  }
}

class RegisterWithMobile extends StatefulWidget {
  const RegisterWithMobile({super.key});

  @override
  State<RegisterWithMobile> createState() => _RegisterWithMobileState();
}

class _RegisterWithMobileState extends State<RegisterWithMobile> {
  final _phoneController = TextEditingController();

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return _PkiCard(
      child: Column(
        children: [
          Row(
            children: [
              ShaderMask(
                blendMode: BlendMode.srcIn,
                shaderCallback: (bounds) => const LinearGradient(
                  colors: [AppColors.tealStart, AppColors.greenEnd],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ).createShader(bounds),
                child: const Icon(
                  Icons.phone_android,
                  size: 64,
                  color: Colors.white,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.registerMbl,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppColors.tealStart,
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      l10n.registerMblDescription,
                      style: TextStyle(fontSize: 12, color: Colors.black54),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _phoneController,
                  keyboardType: TextInputType.phone,
                  style: const TextStyle(fontSize: 14),
                  decoration: InputDecoration(
                    hintText: l10n.pkiPhoneHint,
                    isDense: true,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              GradientButton(
                label: l10n.pkiSubmit,
                width: 160,
                onPressed: () {
                  // TODO: register with ID card
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class PkiAuthenticationScreen extends StatelessWidget {

  const PkiAuthenticationScreen({super.key});

  @override
  Widget build(BuildContext context) {
  final l10n = AppLocalizations.of(context)!;
    return AppScaffold(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.pkiTitle,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: AppColors.primary,
            ),
          ),
          SizedBox(height: 8),
          Text(
            '${l10n.pkiSubtitleLine1}\n${l10n.pkiSubtitleLine2}',
            style: TextStyle(fontSize: 12, height: 1.5),
          ),
          const SizedBox(height: 20),
          const RegisterWithCard(),
          const SizedBox(height: 16),
          const RegisterWithMobile(),
          const SizedBox(height: 16),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppColors.border),
            ),
            child: Row(
              children: [
                Icon(Icons.info_outline, color: AppColors.primary),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    l10n.pkiMethodNote,
                    style: TextStyle(fontSize: 12),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => context.pop(),
                  icon: const Icon(Icons.chevron_left),
                  label: Text(l10n.pkiBack),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(0, 52),
                    foregroundColor: AppColors.primary,
                    side: const BorderSide(color: AppColors.primary),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    
                  },
                  child: Text(l10n.pkiContinue),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}