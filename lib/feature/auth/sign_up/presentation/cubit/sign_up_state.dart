part of 'sign_up_cubit.dart';

enum SignUpStateStatus { initial, loading, success, error }

@immutable
class SignUpState {
  final SignUpStateStatus status;
  final String? error;
  const SignUpState({required this.status, this.error});

  SignUpState copyWith({SignUpStateStatus? status, String? error}) {
    return SignUpState(
      status: status ?? this.status,
      error: error ?? this.error,
    );
  }
}
