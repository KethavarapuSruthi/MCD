import 'package:flutter/material.dart';
import 'package:mcddemo/l10n/app_localizations.dart';
import 'package:mcddemo/widgets/app_shared.dart';
import 'package:mcddemo/widgets/inner_widgets.dart';

import '../app_theme.dart';

//import '../widgets/info_box.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _emailController = TextEditingController();
  final _formalLetterController = TextEditingController();
  final _commercialRegisterController = TextEditingController();
  final _phoneController = TextEditingController();
  final _mobileController = TextEditingController();

  String? _selectedInstrument;

  final List<String> _instrumentOptions = [
    'Instrument 1',
    'Instrument 2',
    'Instrument 3',
  ];
  final _formKey = GlobalKey<FormState>();

  bool _isLoading = false;

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _emailController.dispose();
    _formalLetterController.dispose();
    _commercialRegisterController.dispose();
    _phoneController.dispose();
    _mobileController.dispose();
    super.dispose();
  }

  Future<void> _sendResetLink() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;
    setState(() => _isLoading = false);

    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Reset instructions sent')));
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: false, // Centers the image; omit to keep it left-aligned
        title: Image.asset(
          'assets/images/mcd_logo.png',
          height: 36,
          fit: BoxFit.contain,
        ),
        actions: const [LanguageToggleButton()],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : SafeArea(
              bottom: false,
              child: Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 24,
                              vertical: 10,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  loc.createAccount,
                                  style: textTheme.headlineSmall?.copyWith(
                                    color: AppColors.primary,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  loc.registerDescription,
                                  style: TextStyle(
                                    color: Colors.black54,
                                    height: 1.4,
                                  ),
                                ),
                                const SizedBox(height: 24),

                                Form(
                                  key: _formKey,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      AppDropdownField(
                                        label: loc.instrumentName,
                                        hint: loc.instrumentName,
                                        icon: Icons.category_outlined,
                                        value: _selectedInstrument,
                                        items: _instrumentOptions,
                                        onChanged: (value) {
                                          setState(() {
                                            _selectedInstrument = value;
                                          });
                                        },
                                        validator: (value) {
                                          if (value == null) {
                                            return loc.instrumentName +
                                                ' is required';
                                          }
                                          return null;
                                        },
                                      ),
                                      const SizedBox(height: 14),

                                      // 2. Username
                                      AppTextFieldBorder(
                                        controller: _usernameController,
                                        label: loc.username,
                                        hint: loc.enterUsername,
                                        icon: Icons.person_outline,
                                        validator: (value) {
                                          if (value == null ||
                                              value.trim().isEmpty) {
                                            return loc.enterUsername;
                                          }
                                          return null;
                                        },
                                      ),

                                      const SizedBox(height: 14),

                                      // 3. Password and Confirm Password
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Expanded(
                                            child: AppTextFieldBorder(
                                              controller: _passwordController,
                                              label: loc.password,
                                              hint: loc.password,
                                              icon: Icons.lock_outline,
                                              isPassword: true,
                                            ),
                                          ),
                                          const SizedBox(width: 12),
                                          Expanded(
                                            child: AppTextFieldBorder(
                                              controller:
                                                  _confirmPasswordController,
                                              label: loc.confirmPassword,
                                              hint: loc.confirmPassword,
                                              icon: Icons.lock_outline,
                                              isPassword: true,
                                              validator: (value) {
                                                if (value !=
                                                    _passwordController.text) {
                                                  return 'passwords does not match';
                                                }
                                                return null;
                                              },
                                            ),
                                          ),
                                        ],
                                      ),

                                      const SizedBox(height: 14),

                                      // 4. Email
                                      AppTextFieldBorder(
                                        controller: _emailController,
                                        label: loc.email,
                                        hint: loc.enterEmailAddress,
                                        icon: Icons.email_outlined,
                                        keyboardType:
                                            TextInputType.emailAddress,
                                      ),

                                      const SizedBox(height: 14),

                                      // 5. Formal Letter and Commercial Register
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Expanded(
                                            child: AppTextFieldBorder(
                                              controller:
                                                  _formalLetterController,
                                              label: loc.formalLetter,
                                              hint: loc.attachLetter,
                                              icon: Icons.attach_file,
                                            ),
                                          ),
                                          const SizedBox(width: 12),
                                          Expanded(
                                            child: AppTextFieldBorder(
                                              controller:
                                                  _commercialRegisterController,
                                              label: loc.commercialRegister,
                                              hint: loc.attachRegister,
                                              icon: Icons.attach_file,
                                            ),
                                          ),
                                        ],
                                      ),

                                      const SizedBox(height: 14),

                                      // Rep name eng and arabic
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Expanded(
                                            child: AppTextFieldBorder(
                                              controller:
                                                  _formalLetterController,
                                              label: loc.formalLetter,
                                              hint: loc.attachLetter,
                                              icon: Icons.attach_file,
                                            ),
                                          ),
                                          const SizedBox(width: 12),
                                          Expanded(
                                            child: AppTextFieldBorder(
                                              controller:
                                                  _commercialRegisterController,
                                              label: loc.commercialRegister,
                                              hint: loc.attachRegister,
                                              icon: Icons.attach_file,
                                            ),
                                          ),
                                        ],
                                      ),

                                      const SizedBox(height: 14),

                                      // 6. Phone Number and Mobile Number
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Expanded(
                                            child: AppTextFieldBorder(
                                              controller: _phoneController,
                                              label: loc.phoneNumber,
                                              hint: loc.phoneNumber,
                                              icon: Icons.phone_outlined,
                                              keyboardType: TextInputType.phone,
                                            ),
                                          ),
                                          const SizedBox(width: 12),
                                          Expanded(
                                            child: AppTextFieldBorder(
                                              controller: _mobileController,
                                              label: loc.mobileNumber,
                                              hint: loc.mobileNumber,
                                              icon: Icons.smartphone_outlined,
                                              keyboardType: TextInputType.phone,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),

                                const SizedBox(height: 14),

                                // Id num and card
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      child: AppTextFieldBorder(
                                        controller: _formalLetterController,
                                        label: loc.formalLetter,
                                        hint: loc.attachLetter,
                                        icon: Icons.attach_file,
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: AppTextFieldBorder(
                                        controller:
                                            _commercialRegisterController,
                                        label: loc.commercialRegister,
                                        hint: loc.attachRegister,
                                        icon: Icons.attach_file,
                                      ),
                                    ),
                                  ],
                                ),

                                const SizedBox(height: 14),

                                AppDropdownField(
                                  label: loc.instrumentName,
                                  hint: loc.instrumentName,
                                  icon: Icons.category_outlined,
                                  value: _selectedInstrument,
                                  items: _instrumentOptions,
                                  onChanged: (value) {
                                    setState(() {
                                      _selectedInstrument = value;
                                    });
                                  },
                                  validator: (value) {
                                    if (value == null) {
                                      return loc.instrumentName +
                                          ' is required';
                                    }
                                    return null;
                                  },
                                ),
                                const SizedBox(height: 14),

                                FilledButton(
                                  style: FilledButton.styleFrom(
                                    minimumSize: const Size.fromHeight(34),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8), // Adjust (e.g., 4 or 6) for sharper corners
                                    ),
                                  ),
                                  onPressed: () {
                                    // Action to run when tapped
                                  },
                                  child: Text(loc.register),
                                ),

                                const SizedBox(height: 14),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
      bottomNavigationBar: SizedBox(
        height: 60,
        child: Image.asset(
          'assets/images/skyline.png',
          width: double.infinity,
          fit: BoxFit.fitWidth,
        ),
      ),
    );
  }
}
