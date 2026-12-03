import 'package:flutter/material.dart';

import '../app_theme.dart';

class AppTextFieldBorder extends StatefulWidget {
  final TextEditingController controller;
  final String hint;
  final IconData icon;
  final String? Function(String?)? validator;
  final TextInputType? keyboardType;
  final String label;
  final bool isPassword;

  const AppTextFieldBorder({
    super.key,
    required this.controller,
    required this.hint,
    required this.icon,
    this.validator,
    this.keyboardType,
    this.label = '',
    this.isPassword = false,
  });

  @override
  State<AppTextFieldBorder> createState() => _AppTextFieldBorderState();
}

class _AppTextFieldBorderState extends State<AppTextFieldBorder> {
  late bool _obscure;

  @override
  void initState() {
    super.initState();
    _obscure = widget.isPassword;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.label,
          style: const TextStyle(
            fontSize: AppTextStyles.labelSize,
            fontWeight: AppTextStyles.labelWeight,
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: widget.controller,
          validator: widget.validator,
          obscureText: _obscure,
          keyboardType: widget.keyboardType,
          style: const TextStyle(
            fontSize: AppTextStyles.labelSize,
            fontWeight: AppTextStyles.labelWeight,
          ),
          decoration: InputDecoration(
            isDense: true,
            contentPadding: const EdgeInsets.symmetric(
              vertical: 8,
              horizontal: 12,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.0),
            ),
            hintText: widget.hint,
            hintStyle: const TextStyle(
              fontSize: AppTextStyles.labelSize,
              fontWeight: AppTextStyles.labelWeight,
            ),
            prefixIcon: Icon(widget.icon, color: AppColors.primary, size: 18),
            prefixIconConstraints: const BoxConstraints(
              minWidth: 40,
              minHeight: 36,
            ),
            suffixIcon: widget.isPassword
                ? IconButton(
                    constraints: const BoxConstraints(
                      minWidth: 36,
                      minHeight: 30,
                    ),
                    padding: EdgeInsets.zero,
                    onPressed: () {
                      setState(() {
                        _obscure = !_obscure;
                      });
                    },
                    icon: Icon(
                      _obscure ? Icons.visibility : Icons.visibility_off,
                      size: 18,
                    ),
                  )
                : null,
            suffixIconConstraints: const BoxConstraints(
              minWidth: 40,
              minHeight: 30,
            ),
          ),
        ),
      ],
    );
  }
}

class AppDropdownField extends StatelessWidget {
  final String label;
  final String hint;
  final IconData icon;
  final String? value;
  final List<String> items;
  final String? Function(String?)? validator;
  final ValueChanged<String?> onChanged;

  const AppDropdownField({
    super.key,
    required this.label,
    required this.hint,
    required this.icon,
    required this.value,
    required this.items,
    required this.onChanged,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: AppTextStyles.labelSize,
            fontWeight: AppTextStyles.labelWeight,
          ),
        ),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          value: value,
          isExpanded: true,
          style: const TextStyle(
            fontSize: AppTextStyles.inputSize,
            fontWeight: AppTextStyles.labelWeight,
          ),
          decoration: InputDecoration(
            isDense: true,
            contentPadding: const EdgeInsets.symmetric(
              vertical: 8,
              horizontal: 12,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.0),
            ),
            hintText: hint,
            hintStyle: const TextStyle(
              fontSize: AppTextStyles.hintSize,
              fontWeight: AppTextStyles.labelWeight,
            ),
            prefixIcon: Icon(icon, color: AppColors.primary, size: 18),
            prefixIconConstraints: const BoxConstraints(
              minWidth: 40,
              minHeight: 36,
            ),
          ),
          items: items.map((item) {
            return DropdownMenuItem<String>(
              value: item,
              child: Text(item, style: const TextStyle(fontSize: 13)),
            );
          }).toList(),
          onChanged: onChanged,
          validator: validator,
        ),
      ],
    );
  }
}
