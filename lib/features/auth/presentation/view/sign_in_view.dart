import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../sections/sign_in_form_section.dart';
import '../widgets/auth_header_decoration.dart';

/// Sign-in screen composing the decorative header and sign-in form section.
class SignInView extends StatelessWidget {
  const SignInView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: AppColors.surface,
      body: Stack(
        children: [
          AuthHeaderDecoration(),
          SignInFormSection(),
        ],
      ),
    );
  }
}
