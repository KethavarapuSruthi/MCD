import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../themes/app_theme.dart';
import '../l10n/app_localizations.dart';
import '../widgets/app_shared.dart';
import '../widgets/app_text_field.dart';
import '../widgets/auth_link.dart';
import 'package:file_picker/file_picker.dart';
import 'package:mcddemo/generated/tokens/app_colors.g.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final _formKey = GlobalKey<FormState>();

  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _emailController = TextEditingController();
  final _formalLetterController = TextEditingController();
  final _commercialRegisterController = TextEditingController();
  final _repNameEnController = TextEditingController();
  final _repNameArController = TextEditingController();
  final _phoneController = TextEditingController();
  final _mobileController = TextEditingController();
  final _idNoController = TextEditingController();
  final _idCardController = TextEditingController();
  final _repEmailController = TextEditingController();

  String? _selectedInstrument;
  String? _selectedIdType;
  bool _isLoading = false;
  final Map<String, PlatformFile> _files = {};

  static const _instrumentOptions = ['Instrument 1', 'Instrument 2', 'Instrument 3'];
  static const _idTypeOptions = ['National ID', 'Passport', 'Resident Card'];

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _emailController.dispose();
    _formalLetterController.dispose();
    _commercialRegisterController.dispose();
    _repNameEnController.dispose();
    _repNameArController.dispose();
    _phoneController.dispose();
    _mobileController.dispose();
    _idNoController.dispose();
    _idCardController.dispose();
    _repEmailController.dispose();
    super.dispose();
  }

  String? _required(String? value) =>
      (value == null || value.trim().isEmpty) ? 'Required' : null;

  String? _validEmail(String? value) =>
      (value == null || !value.contains('@')) ? 'Enter a valid email' : null;

  Future<void> _pickFile(String key, TextEditingController controller) async {
    final result = await FilePicker.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'jpg', 'jpeg', 'png'],
    );

    if (result == null || result.isEmpty) return;
    if (!mounted) return;

    final file = result.first;
    setState(() {
      _files[key] = file;
      controller.text = file.name;
    });
  }

  Future<void> _register() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);
    await Future.delayed(const Duration(seconds: 2));
    if (!mounted) return;
    setState(() => _isLoading = false);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Registration Successful')),
    );
  }

  Widget _buildDropdown({
    required String label,
    required String hint,
    required String? value,
    required ValueChanged<String?> onChanged,
    required List<String> items,
    IconData? icon,
  }) {
    final cs = Theme.of(context).colorScheme;
    final c = Theme.of(context).extension<AppColorsExtension>()!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        DropdownButtonFormField2<String>(
          isExpanded: true,
          value: value,
          hint: Text(
            hint,
            style: TextStyle(
              fontSize: AppTextStyles.hintSize,
              fontWeight: AppTextStyles.labelWeight,
              color: c.appTextVariant,
            ),
          ),
          decoration: InputDecoration(
            prefixIcon: icon != null
                ? Icon(icon, color: cs.primary, size: 18)
                : null,
            prefixIconConstraints: icon != null
                ? const BoxConstraints(minWidth: 38, minHeight: 36)
                : null,
          ),
          items: items
              .map(
                (item) => DropdownMenuItem<String>(
                  value: item,
                  child: Text(item),
                ),
              )
              .toList(),
          onChanged: onChanged,
          validator: (v) => v == null ? '$label is required' : null,
          buttonStyleData: const ButtonStyleData(
            padding: EdgeInsets.only(right: 4),
          ),
          iconStyleData: IconStyleData(
            icon: Icon(Icons.keyboard_arrow_down, color: c.appTextVariant),
            iconSize: 20,
          ),
          dropdownStyleData: DropdownStyleData(
            decoration: BoxDecoration(
              color: cs.surface,
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final c = theme.extension<AppColorsExtension>()!;

    return AppScaffold(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            loc.createAccount,
            style: theme.textTheme.headlineSmall?.copyWith(
              color: cs.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            loc.registerDescription,
            style: TextStyle(color: c.appTextVariant, height: 1.4),
          ),
          const SizedBox(height: 20),

          Theme(
            data: theme.copyWith(
              textTheme: theme.textTheme.copyWith(
                bodyLarge: theme.textTheme.bodyLarge?.copyWith(
                  fontSize: AppTextStyles.inputSize,
                  fontWeight: AppTextStyles.labelWeight,
                ),
                bodyMedium: theme.textTheme.bodyMedium?.copyWith(
                  fontSize: AppTextStyles.labelSize,
                  fontWeight: AppTextStyles.labelWeight,
                ),
              ),
              inputDecorationTheme: theme.inputDecorationTheme.copyWith(
                isDense: true,
                contentPadding: const EdgeInsets.symmetric(
                  vertical: 10,
                  horizontal: 12,
                ),
                hintStyle: TextStyle(
                  fontSize: AppTextStyles.hintSize,
                  fontWeight: AppTextStyles.labelWeight,
                  color: c.appTextVariant,
                ),
              ),
            ),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildDropdown(
                    label: loc.instrumentName,
                    hint: loc.instrumentName,
                    icon: Icons.apartment_outlined,
                    value: _selectedInstrument,
                    onChanged: (val) => setState(() => _selectedInstrument = val),
                    items: _instrumentOptions,
                  ),
                  const SizedBox(height: 14),

                  AppTextField(
                    controller: _usernameController,
                    label: loc.username,
                    hint: loc.enterUsername,
                    icon: Icons.person_outline,
                    validator: _required,
                  ),
                  const SizedBox(height: 14),

                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: AppTextField(
                          controller: _passwordController,
                          label: loc.password,
                          hint: loc.password,
                          icon: Icons.lock_outline,
                          isPassword: true,
                          validator: (v) => (v == null || v.length < 8)
                              ? loc.passwordMinLengthError
                              : null,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: AppTextField(
                          controller: _confirmPasswordController,
                          label: loc.confirmPassword,
                          hint: loc.confirmPassword,
                          icon: Icons.lock_outline,
                          isPassword: true,
                          validator: (v) {
                            if (v == null || v.isEmpty) return 'Required';
                            if (v != _passwordController.text) {
                              return 'Passwords do not match';
                            }
                            return null;
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),

                  AppTextField(
                    controller: _emailController,
                    label: loc.email,
                    hint: loc.enterEmailAddress,
                    icon: Icons.email_outlined,
                    keyboardType: TextInputType.emailAddress,
                    validator: _validEmail,
                  ),
                  const SizedBox(height: 14),

                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: AppTextField(
                          controller: _formalLetterController,
                          label: loc.formalLetter,
                          hint: loc.attachLetter,
                          icon: Icons.attach_file,
                          readOnly: true,
                          onTap: () =>
                              _pickFile('formalLetter', _formalLetterController),
                          validator: _required,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: AppTextField(
                          controller: _commercialRegisterController,
                          label: loc.commercialRegister,
                          hint: loc.attachRegister,
                          icon: Icons.attach_file,
                          readOnly: true,
                          onTap: () => _pickFile(
                              'commercialRegister', _commercialRegisterController),
                          validator: _required,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),

                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: AppTextField(
                          controller: _repNameEnController,
                          label: loc.reqNameEn,
                          hint: loc.reqNameEnHint,
                          icon: Icons.person_outline,
                          validator: _required,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: AppTextField(
                          controller: _repNameArController,
                          label: loc.reqNameAr,
                          hint: loc.reqNameArHint,
                          icon: Icons.person_outline,
                          validator: _required,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),

                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: AppTextField(
                          controller: _phoneController,
                          label: loc.phoneNumber,
                          hint: loc.phoneNumber,
                          icon: Icons.phone_outlined,
                          keyboardType: TextInputType.phone,
                          validator: _required,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: AppTextField(
                          controller: _mobileController,
                          label: loc.mobileNumber,
                          hint: loc.mobileNumber,
                          icon: Icons.smartphone_outlined,
                          keyboardType: TextInputType.phone,
                          validator: _required,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),

                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: AppTextField(
                          controller: _idNoController,
                          label: loc.idNo,
                          hint: loc.idNoHint,
                          icon: Icons.badge_outlined,
                          validator: _required,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: AppTextField(
                          controller: _idCardController,
                          label: loc.idCard,
                          hint: loc.idCardHint,
                          icon: Icons.attach_file,
                          readOnly: true,
                          onTap: () => _pickFile('idCard', _idCardController),
                          validator: _required,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),

                  _buildDropdown(
                    label: loc.idType,
                    hint: loc.idTypeHint,
                    value: _selectedIdType,
                    onChanged: (val) => setState(() => _selectedIdType = val),
                    items: _idTypeOptions,
                  ),
                  const SizedBox(height: 14),

                  AppTextField(
                    controller: _repEmailController,
                    label: loc.email,
                    hint: loc.enterEmailAddress,
                    icon: Icons.email_outlined,
                    keyboardType: TextInputType.emailAddress,
                    validator: _validEmail,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 22),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _isLoading ? null : _register,
              child: _isLoading
                  ? SizedBox(
                      height: 22,
                      width: 22,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.5,
                        color: cs.onPrimary,
                      ),
                    )
                  : Text(loc.register),
            ),
          ),
          const SizedBox(height: 16),

          Center(
            child: AuthLink(
              text: loc.alreadyHaveAnAcc,
              linkText: loc.loginButton,
              onTap: () => context.pop(),
            ),
          ),
        ],
      ),
    );
  }
}