import 'package:flutter/material.dart';

import '../themes/app_theme.dart';
import 'package:mcddemo/generated/tokens/app_colors.g.dart';

class AppTextField extends StatefulWidget {
  final TextEditingController controller;
  final String hint;
  final IconData icon;
  final String? Function(String?)? validator;
  final TextInputType? keyboardType;
  final String label;
  final bool isPassword;
  final bool readOnly;
  final VoidCallback? onTap;

  const AppTextField({
    super.key,
    required this.controller,
    required this.hint,
    required this.icon,
    this.validator,
    this.keyboardType,
    this.label = '',
    this.isPassword = false,
    this.readOnly = false,
    this.onTap,
  });

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  late bool _obscure;

  @override
  void initState() {
    super.initState();
    _obscure = widget.isPassword;
  }

  @override
  Widget build(BuildContext context) {
    final isDense = Theme.of(context).inputDecorationTheme.isDense;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.label,
          style: TextStyle(fontWeight: FontWeight.bold),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: widget.controller,
          validator: widget.validator,
          obscureText: _obscure,
          keyboardType: widget.keyboardType,
          readOnly: widget.readOnly,
          onTap: widget.onTap,
          decoration: InputDecoration(
            hintText: widget.hint,
            prefixIcon: Icon(
              widget.icon,
              color: Theme.of(context).colorScheme.primary,
              size: isDense ? 18 : null,
            ),
            prefixIconConstraints: isDense
                ? const BoxConstraints(minWidth: 38, minHeight: 36)
                : null,
            suffixIcon: widget.isPassword
                ? IconButton(
                    padding: isDense ? EdgeInsets.zero : null,
                    constraints: isDense
                        ? const BoxConstraints(minWidth: 36, minHeight: 30)
                        : null,
                    onPressed: () => setState(() => _obscure = !_obscure),
                    icon: Icon(
                      _obscure ? Icons.visibility_off : Icons.visibility,
                      size: isDense ? 18 : null,
                    ),
                  )
                : null,
            suffixIconConstraints: isDense
                ? const BoxConstraints(minWidth: 38, minHeight: 30)
                : null,
          ),
        ),
      ],
    );
  }
}
