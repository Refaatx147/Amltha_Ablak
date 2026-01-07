// features/auth/presentation/widgets/auth_widgets/login_form.dart

// ignore_for_file: avoid_print

import 'package:amltha_ablak/core/constants/app_constants.dart';
import 'package:amltha_ablak/core/theme/color_palette.dart';
import 'package:amltha_ablak/core/utils/validators.dart';
import 'package:amltha_ablak/features/auth/presentation/blocs/login_cubit/login_cubit.dart';
import 'package:amltha_ablak/features/auth/presentation/widgets/auth_widgets/password_reset_text.dart';
import 'package:amltha_ablak/shared/widgets/snackbar_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_scalify/responsive_scale/responsive_extensions.dart';
import 'package:go_router/go_router.dart';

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
      context.read<LoginCubit>().login(
            email: _emailController.text.trim(),
            password: _passwordController.text.trim(),
          );
    }
  }

  void _handleGoogleLogin() {
    context.read<LoginCubit>().signInWithGoogle();
  }

  void _handleFacebookLogin() {
    context.read<LoginCubit>().signInWithFacebook();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<LoginCubit, LoginState>(
      listener: (context, state) {
        if (state is LoginFailure) {
          
          showAuthSnackBar(context, type: SnackType.error, title: state.message);
        } else if (state is LoginSuccess) {
          // مثال: إظهار رسالة أو التنقل بعد تسجيل الدخول
          showAuthSnackBar(context, type: SnackType.success, title: ' ${state.user.name} مرحبًا ');
        context.go(AppRoutes.home);

        }
      },
      child: BlocBuilder<LoginCubit, LoginState>(
        builder: (context, state) {
          final isLoading = state is LoginLoading;

          return Form(
            key: _formKey,
            child: SingleChildScrollView(
              child: Column(
                children: [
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
                  const SizedBox(height: 16),

                  ForgotPasswordLink(
                    onTap: () {
                      // TODO: Navigate to forgot password screen
                    },
                  ),
                  const SizedBox(height: 24),

                  AuthButton(
                    text: isLoading ? '... جار تسجيل الدخول'  : 'تسجيل الدخول',
                    onPressed:  _handleLogin,
                  ),
                  const SizedBox(height: 24),

                  const DividerText(),
                  const SizedBox(height: 24),

                  SocialLoginButton(
                    label: 'فيس بوك',
                    icon: Image.asset(
                      'assets/images/facebook.png',
                      width: 20,
                      height: 20,
                    ),
                    onPressed: () {
                      
                    },
                  ),
                  const SizedBox(height: 20),
                  SocialLoginButton(
                    label: 'جوجل',
                    icon: Image.asset(
                      'assets/images/google.png',
                      width: 20,
                      height: 20,
                    ),
                    onPressed: () {
                      
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
