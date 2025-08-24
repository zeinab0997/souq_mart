import 'package:souq_mart/features/auth/data/data_sources/local/auth_local_ds.dart';
import 'package:souq_mart/features/auth/data/models/auth_model.dart';
import 'package:souq_mart/features/auth/data/models/signup_request_model.dart';

class AuthLocalDsImpl implements AuthLocalDs{
  @override
  Future<AuthModel> signUp(SignupRequestModel request) {
    // TODO: local database
    throw UnimplementedError();
  }

}