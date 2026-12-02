import 'package:flutter/widgets.dart';
import '../app_theme.dart';

class AuthLink extends StatelessWidget {
  final String text;
  final String linkText;
  final VoidCallback onTap;

  const AuthLink({
    super.key,
    required this.text,
    required this.linkText,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(text),
        const SizedBox(width: 4),
        GestureDetector(
          onTap: onTap,
          child: Text(linkText,
          style: TextStyle(
            color: AppColors.primary,
            fontWeight: FontWeight.w600
          ),),
        )
      ],
    );
  }
}
