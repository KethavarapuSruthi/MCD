import 'package:flutter/material.dart';

import '../app_theme.dart';

class AppTextField extends StatefulWidget {
  final TextEditingController controller;
  final String hint;
  final IconData icon;
  final String? Function(String?)? validator;
  final TextInputType? keyboardType;
  final String label;
  final bool isPassword;

  const AppTextField({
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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(widget.label),
        const SizedBox(height: 8),
        TextFormField(
          controller: widget.controller,
          validator: widget.validator,
          obscureText: _obscure,
          keyboardType: widget.keyboardType,
          decoration: InputDecoration(            
            hintText: widget.hint,
            prefixIcon: Icon(widget.icon, color: AppColors.primary),
            suffixIcon: widget.isPassword ? IconButton(
              onPressed: () {
                setState(() {
                  _obscure = !_obscure;
                });
              }, 
              icon: Icon(_obscure ? Icons.visibility : Icons.visibility_off)
            ) : null,
          ),
        ),
      ],
    );
  }
}
