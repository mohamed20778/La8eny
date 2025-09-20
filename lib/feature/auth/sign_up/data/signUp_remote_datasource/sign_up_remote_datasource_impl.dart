import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart' show FirebaseAuth;
import 'package:injectable/injectable.dart';
import 'package:la8eny/feature/auth/sign_up/data/signUp_remote_datasource/sign_up_remote_data_source.dart';
import 'package:la8eny/utils/app-logger.dart';

@LazySingleton(as: SignUpRemoteDataSource)
class SignUpRemoteDataSourceImpl implements SignUpRemoteDataSource {
  final FirebaseAuth _firebaseAuth;
  final FirebaseFirestore _firestore;
SignUpRemoteDataSourceImpl(this._firebaseAuth,this._firestore);
  @override
  Future<void> signUp({required String email, required String password, required String name}) async{
    try{
      final userCredential=await _firebaseAuth.createUserWithEmailAndPassword(email: email, password: password);
      final userId=userCredential.user!.uid;

      await _firestore.collection("users").doc(userId).set({
        "name":name,
        "email":email,
        "uid":userId,
        "profileImage":"",
        "createdAt":Timestamp.now(),
      });
    }catch(e)
    {
      AppLogger().error("SignUpRemoteDataSourceImpl signUp error:$e");
    }
    throw UnimplementedError();
  }
}