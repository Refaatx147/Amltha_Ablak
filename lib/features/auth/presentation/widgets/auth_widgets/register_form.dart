// ignore_for_file: avoid_print

import 'dart:async';

import 'package:amltha_ablak/core/theme/color_palette.dart';
import 'package:amltha_ablak/core/utils/validators.dart';
import 'package:amltha_ablak/features/auth/presentation/blocs/register_cubit/register_cubit.dart';
import 'package:amltha_ablak/shared/widgets/snackbar_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_scalify/responsive_scale/responsive_extensions.dart';
import 'auth_text_field.dart';
import 'auth_button.dart';
import 'divider_text.dart';
import 'social_login_button.dart';

class RegisterForm extends StatefulWidget {
  const RegisterForm({super.key});

  @override
  State<RegisterForm> createState() => _RegisterFormState();
}

class _RegisterFormState extends State<RegisterForm> {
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
      // ✅ استدعي الـ Cubit من GetIt
      context.read<RegisterCubit>().register(
        name: _fullNameController.text.trim(),
        email: _emailController.text.trim(),
        phoneNumber: _phoneNumberController.text.trim(),
        password: _passwordController.text,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    // ✅ BlocListener للـ error و success
    return 
BlocListener<RegisterCubit, RegisterState>(
  listener: (context, state) {
    if (state is RegisterSuccess) {

      // ✅ Email Verification message
  showAuthSnackBar(context, type: SnackType.success, title: 'مرحبا ${state.user.name}, تم إنشاء حسابك بنجاح!');


     // اختياري: مسح الحقول
      Future.delayed(const Duration(milliseconds: 500), () {
        _clearForm();
      });

      // اختياري: reset الـ Cubit بعد شوية
      Timer(
        Duration(seconds: 10),() {
          context.read<RegisterCubit>().reset();
        },
      );
    } else if (state is RegisterFailure) {
      // ❌ Error message
      showAuthSnackBar(context, type: SnackType.error, title: state.message);
    }
  },
  child:  Form(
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
                validator: Validators.validateFullName,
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
                validator: Validators.validateEmail,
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
                validator: Validators.validatePhoneNumber,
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
                validator: Validators.validatePassword,
              ),
              const SizedBox(height: 24),


              // ✅ BlocBuilder للـ Loading state
              BlocBuilder<RegisterCubit, RegisterState>(
                builder: (context, state) {
                  final isLoading = state is RegisterLoading;

                  return AuthButton(
                    text: isLoading ? 'جاري الإنشاء...' : 'إنشاء حساب',
                    onPressed: _handleSignup,
                  );
                },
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
      ),
      
  )  ;
  }
}
