import 'package:injectable/injectable.dart';
import 'package:souq_mart/core/api/api_manager.dart';
import 'package:souq_mart/core/api/end_points.dart';
import 'package:souq_mart/features/auth/data/data_sources/remote/auth_ds.dart';
import 'package:souq_mart/features/auth/data/models/auth_model.dart';
import 'package:souq_mart/features/auth/data/models/signup_request_model.dart';

@Injectable(as: AuthDs)
class AuthDsImpl implements AuthDs {
  ApiManager apiManager;

  AuthDsImpl(this.apiManager);

  @override
  Future<AuthModel> signUp(SignupRequestModel request) async {
    var response = await apiManager.postData(
      endPoint: EndPoints.signUp,
      body: request.toJson(),
    );

    AuthModel signupModel = AuthModel.fromJson(response.data);

    return signupModel;
  }

  @override
  Future<AuthModel> login({
    required String email,
    required String password,
  }) async {
    var response = await apiManager.postData(
      endPoint: EndPoints.login,
      body: {"email": email, "password": password},
    );

    AuthModel loginModel = AuthModel.fromJson(response.data);

    return loginModel;
  }

  @override
  Future<AuthModel> forgetPass({required String email}) async {
    var response = await apiManager.postData(
      endPoint: EndPoints.forgetPass,
      body: {"email": email},
    );

    AuthModel forgetPass = AuthModel.fromJson(response.data);

    return forgetPass;
  }

  @override
  Future<AuthModel> resetCode({required String code}) async {
    var response = await apiManager.postData(
      endPoint: EndPoints.verCode,
      body: {"resetCode": code},
    );

    AuthModel authModel = AuthModel.fromJson(response.data);

    return authModel;
  }

  @override
  Future<AuthModel> resetPass({required String email, required String newPass}) async{
    var response = await apiManager.putData(
      endPoint: EndPoints.resetPassword,
      body: {"email": email, "newPassword": newPass},
    );

    AuthModel authModel = AuthModel.fromJson(response.data);

    return authModel;
  }
}
