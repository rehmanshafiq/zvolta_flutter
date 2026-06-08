import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:zvolta_flutter/core/constants/app_colors.dart';
import 'package:zvolta_flutter/core/constants/route_constants.dart';
import 'package:zvolta_flutter/presentation/widgets/auth/auth_bolt_logo.dart';
import 'package:zvolta_flutter/presentation/widgets/auth/auth_primary_button.dart';
import 'package:zvolta_flutter/presentation/widgets/auth/auth_scaffold.dart';
import 'package:zvolta_flutter/presentation/widgets/auth/auth_text_field.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _fullNameController = TextEditingController(text: 'Demo User');
  final _usernameController = TextEditingController(text: 'demo_user');
  final _emailController = TextEditingController(text: 'demo@zvolta.com');
  final _passwordController = TextEditingController(text: 'Demo@1234');
  final _confirmPasswordController =
      TextEditingController(text: 'Demo@1234');
  late final TapGestureRecognizer _signInTap;

  @override
  void initState() {
    super.initState();
    _signInTap = TapGestureRecognizer()
      ..onTap = () => context.go(RouteConstants.login);
  }

  @override
  void dispose() {
    _fullNameController.dispose();
    _usernameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _signInTap.dispose();
    super.dispose();
  }

  void _onSignUp() => context.go(RouteConstants.home);

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Center(child: AuthBoltLogo()),
          const SizedBox(height: 18),
          const Text(
            'Create Account',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'Lexend',
              fontSize: 26,
              fontWeight: FontWeight.w700,
              color: AppColors.primaryDarkColor,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Sign up to get started with ZVolta EV',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'Lexend',
              fontSize: 14,
              color: AppColors.greyColor,
            ),
          ),
          const SizedBox(height: 28),
          AuthTextField(
            label: 'Full Name',
            hint: 'Enter your full name',
            icon: Icons.person_outline_rounded,
            controller: _fullNameController,
            keyboardType: TextInputType.name,
          ),
          const SizedBox(height: 16),
          AuthTextField(
            label: 'Username',
            hint: 'Choose a username',
            icon: Icons.alternate_email_rounded,
            controller: _usernameController,
          ),
          const SizedBox(height: 16),
          AuthTextField(
            label: 'Email',
            hint: 'Enter your email',
            icon: Icons.mail_outline_rounded,
            controller: _emailController,
            keyboardType: TextInputType.emailAddress,
          ),
          const SizedBox(height: 16),
          AuthTextField(
            label: 'Password',
            hint: 'Create a strong password',
            icon: Icons.lock_outline_rounded,
            controller: _passwordController,
            obscureToggle: true,
          ),
          const SizedBox(height: 16),
          AuthTextField(
            label: 'Confirm Password',
            hint: 'Confirm your password',
            icon: Icons.lock_outline_rounded,
            controller: _confirmPasswordController,
            obscureToggle: true,
            textInputAction: TextInputAction.done,
          ),
          const SizedBox(height: 24),
          AuthPrimaryButton(label: 'Sign Up', onPressed: _onSignUp),
          const SizedBox(height: 18),
          Center(
            child: RichText(
              text: TextSpan(
                style: const TextStyle(
                  fontFamily: 'Lexend',
                  fontSize: 13,
                  color: AppColors.greyColor,
                ),
                children: [
                  const TextSpan(text: 'Already have an account? '),
                  TextSpan(
                    text: 'Sign In',
                    style: const TextStyle(
                      color: AppColors.primaryDarkColor,
                      fontWeight: FontWeight.w700,
                    ),
                    recognizer: _signInTap,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
