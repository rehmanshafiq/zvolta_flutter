import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:zvolta_flutter/core/constants/app_colors.dart';
import 'package:zvolta_flutter/core/constants/route_constants.dart';
import 'package:zvolta_flutter/presentation/widgets/auth/auth_bolt_logo.dart';
import 'package:zvolta_flutter/presentation/widgets/auth/auth_primary_button.dart';
import 'package:zvolta_flutter/presentation/widgets/auth/auth_scaffold.dart';
import 'package:zvolta_flutter/presentation/widgets/auth/auth_text_field.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController(text: 'demo@zvolta.com');
  final _passwordController = TextEditingController(text: 'Demo@1234');
  late final TapGestureRecognizer _signUpTap;

  @override
  void initState() {
    super.initState();
    _signUpTap = TapGestureRecognizer()
      ..onTap = () => context.go(RouteConstants.signup);
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _signUpTap.dispose();
    super.dispose();
  }

  void _onSignIn() => context.go(RouteConstants.home);

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Center(child: AuthBoltLogo()),
          const SizedBox(height: 18),
          const Text(
            'Welcome Back',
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
            'Sign in to continue your journey',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'Lexend',
              fontSize: 14,
              color: AppColors.greyColor,
            ),
          ),
          const SizedBox(height: 28),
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
            hint: 'Enter your password',
            icon: Icons.lock_outline_rounded,
            controller: _passwordController,
            obscureToggle: true,
            textInputAction: TextInputAction.done,
          ),
          const SizedBox(height: 10),
          Align(
            alignment: Alignment.centerRight,
            child: GestureDetector(
              onTap: () {},
              child: const Text(
                'Forget Password',
                style: TextStyle(
                  fontFamily: 'Lexend',
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF3C5FE0),
                  decoration: TextDecoration.underline,
                  decorationColor: Color(0xFF3C5FE0),
                ),
              ),
            ),
          ),
          const SizedBox(height: 18),
          AuthPrimaryButton(label: 'Sign In', onPressed: _onSignIn),
          // const SizedBox(height: 18),
          // const _OrContinueWith(),
          // const SizedBox(height: 16),
          // const _FacebookButton(),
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
                  const TextSpan(text: "Don't have an account? "),
                  TextSpan(
                    text: 'Sign Up',
                    style: const TextStyle(
                      color: AppColors.primaryDarkColor,
                      fontWeight: FontWeight.w700,
                    ),
                    recognizer: _signUpTap,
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

class _OrContinueWith extends StatelessWidget {
  const _OrContinueWith();

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        Expanded(child: Divider(color: AppColors.colorsOutlineColor)),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 12),
          child: Text(
            'OR CONTINUE WITH',
            style: TextStyle(
              fontFamily: 'Lexend',
              fontSize: 11,
              fontWeight: FontWeight.w500,
              letterSpacing: 0.8,
              color: AppColors.greyColor,
            ),
          ),
        ),
        Expanded(child: Divider(color: AppColors.colorsOutlineColor)),
      ],
    );
  }
}

class _FacebookButton extends StatelessWidget {
  const _FacebookButton();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: OutlinedButton.icon(
        onPressed: () {},
        style: OutlinedButton.styleFrom(
          backgroundColor: AppColors.whiteColor,
          side: const BorderSide(color: AppColors.colorsOutlineColor),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        icon: const Icon(
          Icons.facebook_rounded,
          color: Color(0xFF1877F2),
          size: 22,
        ),
        label: const Text(
          'Continue with Facebook',
          style: TextStyle(
            fontFamily: 'Lexend',
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: AppColors.blackColor,
          ),
        ),
      ),
    );
  }
}
