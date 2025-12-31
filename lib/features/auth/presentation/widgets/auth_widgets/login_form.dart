// ignore_for_file: avoid_print

import 'package:amltha_ablak/core/theme/color_palette.dart';
import 'package:amltha_ablak/core/utils/validators.dart';
import 'package:amltha_ablak/features/auth/presentation/widgets/auth_widgets/password_reset_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_scalify/responsive_scale/responsive_extensions.dart';
import 'auth_text_field.dart';
import 'auth_button.dart';
import 'divider_text.dart';
import 'social_login_button.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();



  @override
  void initState() {
    super.initState();
    _clearForm();
  }
  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }


  void _clearForm() {
    _emailController.clear();
    _passwordController.clear();
  }

  void _handleLogin() {
    if (_formKey.currentState!.validate()) {
      // ✅ كل الفانكشنات valid
      print('Login successful:');
      print('Email: ${_emailController.text}');
      // هنا ممكن تستدعي LoginCubit
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: SingleChildScrollView(
        child: Column(
          children: [
            // Email Field
            AuthTextField(
              prefixIcon: Icon(
                Icons.email,
                fontWeight: FontWeight.w400,
                color: ColorPalette.logoBackground,
                size: 20.iz,
              ),
              isPassword: false,
              label: 'البريد الإلكتروني',
              hint: 'مثال : username123@gmail.com',
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              validator: Validators.validateEmail,  // ✅ استخدام الفاليديتور
            ),
            const SizedBox(height: 24),

            // Password Field
            AuthTextField(
              prefixIcon: Icon(
                Icons.lock,
                fontWeight: FontWeight.w400,
                color: ColorPalette.logoBackground,
                size: 20.iz,
              ),
              isPassword: true,
              label: 'كلمة المرور',
              hint: 'مثال: User1234@',
              controller: _passwordController,
              validator: Validators.validatePassword,  // ✅ استخدام الفاليديتور
            ),
            const SizedBox(height: 16),

            // Forgot Password Link
            ForgotPasswordLink(
              onTap: () {
                // Navigate to forgot password screen
              },
            ),
            const SizedBox(height: 24),

            // Login Button
            AuthButton(
              text: 'تسجيل الدخول',
              onPressed: _handleLogin,
            ),
            const SizedBox(height: 24),

            // Divider
            const DividerText(),
            const SizedBox(height: 24),

            // Social Buttons
            SocialLoginButton(
              label: 'فيس بوك',
              icon: Image.asset(
                'assets/images/facebook.png',
                width: 20,
                height: 20,
              ),
              onPressed: () {},
            ),
            const SizedBox(height: 20),
            SocialLoginButton(
              label: 'جوجل',
              icon: Image.asset(
                'assets/images/google.png',
                width: 20,
                height: 20,
              ),
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }
}
