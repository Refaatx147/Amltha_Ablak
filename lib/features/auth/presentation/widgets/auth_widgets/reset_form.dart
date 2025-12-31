import 'package:amltha_ablak/core/theme/app_textStyles.dart';
import 'package:amltha_ablak/core/theme/color_palette.dart';
import 'package:amltha_ablak/core/utils/validators.dart';
import 'package:amltha_ablak/features/auth/presentation/widgets/auth_widgets/auth_text_field.dart';
import 'package:amltha_ablak/features/auth/presentation/widgets/auth_widgets/reset_pass_text.dart';
import 'package:amltha_ablak/features/auth/presentation/widgets/auth_widgets/sucess_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_scalify/responsive_scale/responsive_extensions.dart';
import 'auth_button.dart';      // Reusing existing widget

class ResetPassForm extends StatefulWidget {
  const ResetPassForm({super.key});

  @override
  State<ResetPassForm> createState() => _ResetPassFormState();
}

class _ResetPassFormState extends State<ResetPassForm> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _handleSubmit() {
  if (_formKey.currentState!.validate()) {
    // Call API or handle logic here
 
    // Show Success Dialog
    showGeneralDialog(
  context: context,
  barrierDismissible: false,
  barrierLabel: 'Close',
  transitionDuration: const Duration(milliseconds: 400),
  pageBuilder: (context, animation, secondaryAnimation) => SuccessDialog(
    title: '! تم إرسال الرابط',
    message: 'لقد تم إرسال رابط تغيير كلمة السر إلى بريدك الإلكتروني الخاص بك',
    email: _emailController.text,
    onRetryTap: () 
    {
Navigator.pop(context);
      FocusScope.of(context).unfocus(); // تأكيد أن مفيش فوكس على أي TextField
    },
    onCloseTap: () 
    {

    Navigator.pop(context);
      FocusScope.of(context).unfocus(); // تأكيد أن مفيش فوكس على أي TextField
    }
  ),
  transitionBuilder: (context, animation, secondaryAnimation, child) {
    return ScaleTransition(
      scale:TweenSequence(  
        [
          TweenSequenceItem(tween: Tween(begin: 0.8, end: 1.05).chain(CurveTween(curve: Curves.easeOut)), weight: 70),
          TweenSequenceItem(tween: Tween(begin: 1.05, end: 1.0).chain(CurveTween(curve: Curves.easeIn)), weight: 30),
        ]
      ).animate(animation),
      child: FadeTransition(
        
        opacity: animation,
        child: child,
      ),

    );
  },
);

  }
}


  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child:Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [

                    // Tab Bar
                  ResetPassText(),
                  SizedBox(height: 50.h),
                  Text('قم بادخال البريد الالكتروني الخاص بك \n لارسال رابط تغيير كلمة السر', textAlign: TextAlign.center, style: AppTextStyles(
                    color: ColorPalette.logoBackground, size: 14.fz, weight: FontWeight.w500,
                  ).appTextStyle),
                              SizedBox(height: 50.h),
             AuthTextField(

              prefixIcon: Icon(Icons.email,fontWeight: FontWeight.w400,color: ColorPalette.logoBackground,size: 20.iz),
              isPassword: false,
              label: 'البريد الإلكتروني',
              controller: _emailController,
              
              hint: 'مثال : username123@gmail.com',
              keyboardType: TextInputType.emailAddress,
              validator:Validators.validateEmail,
            ),                    
           
                                         SizedBox(height: 50.h),
AuthButton(
                      text: 'تأكيد',
                      onPressed: (){
                        _handleSubmit();
                      }
                    ),
                  ],
                ),
      
    );
  }
}
