import 'package:bloc/bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:meta/meta.dart';

import '../../data/signUp_remote_datasource/sign_up_remote_data_source.dart';

part 'sign_up_state.dart';

class SignUpCubit extends Cubit<SignUpState> {
  final SignUpRemoteDataSource _signUpRemoteDataSource;
  SignUpCubit(this._signUpRemoteDataSource) : super(SignUpState(status: SignUpStateStatus.initial));

  Future<void> signUp({required String email, required String password,required String name}) async {
    emit(SignUpState(status: SignUpStateStatus.loading));
    try {
     await _signUpRemoteDataSource.signUp(email: email, password: password, name: name);
    } on FirebaseAuthException catch (e) {
      if (e.code == "email-already-in-use") {
        emit(SignUpState(
            status: SignUpStateStatus.error, error: "Email already in use"));
      }
      else if (e.code == "invalid-email") {
        emit(SignUpState(
            status: SignUpStateStatus.error, error: "Invalid email"));
      }
      else if (e.code == "weak-password") {
        emit(SignUpState(
            status: SignUpStateStatus.error, error: "Weak password"));
      }
      else {
        emit(SignUpState(
            status: SignUpStateStatus.error, error: "Something went wrong"));
      }
    }
  }
}
