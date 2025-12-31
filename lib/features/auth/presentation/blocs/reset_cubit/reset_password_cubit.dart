// features/auth/presentation/cubit/reset_password/reset_password_cubit.dart

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:amltha_ablak/features/auth/domain/usecases/reset_password_use_case.dart';

part 'reset_password_state.dart';

class ResetPasswordCubit extends Cubit<ResetPasswordState> {
  final ResetPasswordUseCase _resetPasswordUseCase;

  ResetPasswordCubit(this._resetPasswordUseCase)
      : super(const ResetPasswordInitial());

  /// يرسل إيميل reset password للمستخدم
  Future<void> resetPassword({required String email}) async {
    emit(const ResetPasswordLoading());

    final result = await _resetPasswordUseCase(
      email: email,
    );

    result.fold(
      (failure) => emit(ResetPasswordFailure(message: failure.message)),
      (_) => emit(const ResetPasswordSuccess()),
    );
  }

  /// لإرجاع الحالة للبداية (لو حابب تستخدمها لما تخرج من الشاشة)
  void reset() => emit(const ResetPasswordInitial());
}
