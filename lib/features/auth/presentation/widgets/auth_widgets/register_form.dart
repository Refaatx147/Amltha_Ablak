// ignore_for_file: avoid_print

import 'package:amltha_ablak/core/theme/color_palette.dart';
import 'package:amltha_ablak/core/utils/validators.dart';
import 'package:flutter/material.dart';
import 'package:flutter_scalify/responsive_scale/responsive_extensions.dart';
import 'auth_text_field.dart';
import 'auth_button.dart';
import 'divider_text.dart';
import 'social_login_button.dart';

class SignupForm extends StatefulWidget {
  const SignupForm({super.key});

  @override
  State<SignupForm> createState() => _SignupFormState();
}

class _SignupFormState extends State<SignupForm> {
  final _formKey = GlobalKey<FormState>();
  final _fullNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneNumberController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();


  @override
  void initState() {
    super.initState();
    _clearForm();
}

  void _clearForm() {
    _fullNameController.clear();
    _emailController.clear();
    _phoneNumberController.clear();
    _passwordController.clear();
    _confirmPasswordController.clear();
  }
  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _phoneNumberController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _handleSignup() {
    if (_formKey.currentState!.validate()) {
      // ✅ كل الفانكشنات valid
      print('Signup successful:');
      print('Full Name: ${_fullNameController.text}');
      print('Email: ${_emailController.text}');
      print('Phone: ${_phoneNumberController.text}');
      // هنا ممكن تستدعي RegisterCubit
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: SingleChildScrollView(
        child: Column(
          children: [
            // Full Name Field
            AuthTextField(
              prefixIcon: Icon(
                Icons.person,
                fontWeight: FontWeight.w400,
                color: ColorPalette.logoBackground,
                size: 20.iz,
              ),
              isPassword: false,
              label: 'الاسم بالكامل',
              hint: '  مثال : أحمد رفعت فتحي',
              controller: _fullNameController,
              validator: Validators.validateFullName,  // ✅ استخدام الفاليديتور
            ),
            const SizedBox(height: 24),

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

            // Phone Number Field
            AuthTextField(
              prefixIcon: Icon(
                Icons.phone,
                fontWeight: FontWeight.w400,
                color: ColorPalette.logoBackground,
                size: 20.iz,
              ),
              isPassword: false,
              label: ' رقم الهاتف',
              hint: 'مثال : 01012345678',
              controller: _phoneNumberController,
              keyboardType: TextInputType.phone,
              validator: Validators.validatePhoneNumber,  // ✅ استخدام الفاليديتور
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
            const SizedBox(height: 24),

            // Signup Button
            AuthButton(
              text: 'إنشاء حساب',
              onPressed: _handleSignup,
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
