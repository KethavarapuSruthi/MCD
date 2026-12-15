import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../widgets/app_shared.dart';
import '../widgets/app_text_field.dart';
import '../widgets/auth_link.dart';
import '../l10n/app_localizations.dart';
import 'package:mcddemo/notifiers/theme_controller.dart';
import 'package:mcddemo/generated/tokens/app_colors.g.dart';

class LoginBanner extends StatefulWidget {
  const LoginBanner({super.key});

  @override
  State<LoginBanner> createState() => _LoginBannerState();
}

class _LoginBannerState extends State<LoginBanner> {
  final _controller = PageController();
  int _current = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Column(
      children: [
        SizedBox(
          height: 180,
          child: PageView.builder(
            controller: _controller,
            itemCount: 3,
            onPageChanged: (index) {
              setState(() {
                _current = index;
              });
            },
            itemBuilder: (context, index) => const _BannerSlide(),
          ),
        ),
        const SizedBox(height: 6),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(3, (index) {
            final isActive = index == _current;
            return AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              margin: const EdgeInsets.symmetric(horizontal: 4),
              height: 6,
              width: isActive ? 24 : 12,
              decoration: BoxDecoration(
                color: isActive ? cs.primary : cs.outline,
                borderRadius: BorderRadius.circular(3),
              ),
            );
          }),
        ),
      ],
    );
  }
}

class _BannerSlide extends StatelessWidget {
  const _BannerSlide();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final cs = Theme.of(context).colorScheme;
    final c = Theme.of(context).extension<AppColorsExtension>()!;

    return Row(
      children: [
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.bannerTitleLine1,
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
              ),
              Text(
                l10n.bannerTitleLine2,
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
              ),
              Text(
                l10n.bannerTitleLine3,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: cs.primary,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                l10n.bannerSubtitle,
                style: TextStyle(fontSize: 12, color: c.appTextVariant),
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        Container(
          width: 110,
          height: 140,
          decoration: BoxDecoration(
            color: cs.primary.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Icon(
            Icons.phone_android,
            size: 48,
            color: cs.primary,
          ),
        ),
      ],
    );
  }
}

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _userIdController = TextEditingController();
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _rememberMe = true;
  bool _isLoading = false;

  @override
  void dispose() {
    _userIdController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isLoading = true;
    });

    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;

    setState(() {
      _isLoading = false;
    });

    final l10n = AppLocalizations.of(context)!;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(l10n.loginSuccess)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return AppScaffold(
      centerLogo: true,
      child: Column(
        children: [
          const LoginBanner(),
          const SizedBox(height: 24),
          Form(
            key: _formKey,
            child: Column(
              children: [
                AppTextField(
                  controller: _userIdController,
                  hint: l10n.userIdHint,
                  label: l10n.userIdLabel,
                  icon: Icons.person_outline,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return l10n.userIdRequiredError;
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 10),
                AppTextField(
                  controller: _passwordController,
                  hint: l10n.passwordHint,
                  icon: Icons.lock_outline,
                  label: l10n.passwordLabel,
                  isPassword: true,
                  validator: (value) {
                    if (value == null || value.length < 8) {
                      return l10n.passwordMinLengthError;
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Checkbox(
                          value: _rememberMe,
                          onChanged: (bool? value) {
                            setState(() {
                              _rememberMe = value ?? false;
                            });
                          },
                        ),
                        Text(l10n.rememberMe),
                      ],
                    ),
                    TextButton(
                      onPressed: () => context.push('/forgotpassword'),
                      child: Text(l10n.forgotPassword),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _isLoading ? null : _login,
                    child: _isLoading
                        ? SizedBox(
                            height: 22,
                            width: 22,
                            child: CircularProgressIndicator(
                              strokeWidth: 2.5,
                              color: Theme.of(context).colorScheme.onPrimary,
                            ),
                          )
                        : Text(l10n.loginButton),
                  ),
                ),
                const SizedBox(height: 24),
                AuthLink(
                  text: l10n.newToMcd,
                  linkText: l10n.registerNow,
                  onTap: () => context.push('/registration'),
                ),
                const SizedBox(height: 12),
                AuthLink(
                  text: l10n.needHelp,
                  linkText: l10n.contactUs,
                  onTap: () {},
                ),
                const SizedBox(height: 12),
                AuthLink(
                  text: l10n.pkiAuthentication,
                  linkText: l10n.pkiAuth,
                  onTap: () => context.push('/pkiauth'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}