// features/auth/presentation/cubit/reset_password/reset_password_state.dart

part of 'reset_password_cubit.dart';

abstract class ResetPasswordState {
  const ResetPasswordState();
}

/// الحالة الابتدائية
class ResetPasswordInitial extends ResetPasswordState {
  const ResetPasswordInitial();
}

/// أثناء إرسال طلب reset
class ResetPasswordLoading extends ResetPasswordState {
  const ResetPasswordLoading();
}

/// تم إرسال لينك/كود reset بنجاح
class ResetPasswordSuccess extends ResetPasswordState {
  const ResetPasswordSuccess();
}

/// حصل Error (مثلاً إيميل غير موجود)
class ResetPasswordFailure extends ResetPasswordState {
  final String message;
  const ResetPasswordFailure({required this.message});
}
