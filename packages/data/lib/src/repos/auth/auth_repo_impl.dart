import 'package:data/lib.dart';
import 'package:data/src/network/base/base_request_handler.dart';
import 'package:domain/src/requests/signup/sign_up_request.dart';
import 'package:domain/src/responses/base/base_response.dart';
import 'package:domain/src/responses/login/login_response.dart';
import 'package:domain/src/sealed/network_result.dart';
import 'package:http/http.dart' as http;

class AuthRepoImpl with BaseRequestHandler implements AuthRepo {
  @override
  Future<NetworkResult<LoginResponse>> loginWithEmailPassword(
      {required String email,
      required String password,
      required bool rememberMe,
      required String fcmToken}) async {
    return handleApiFuture(
        endPoint: USER_LOGIN_ENDPOINT,
        methodFunction: http.post,
        formData: {
          "email": email,
          "password": password,
          "remember_me": rememberMe ? "1" : "0",
          "fcmToken": fcmToken
        });
  }

  @override
  Future<NetworkResult<LoginResponse>> signupWithEmailAndPassword(
      {required SignUpRequest request}) async {
    // print("body -> ${request.toJson()}");
    return handleApiFutureWithBase(
        endPoint: USER_SIGNUP_ENDPOINT,
        methodFunction: http.post,
        formData: request.toJson());
  }

  @override
  Future<NetworkResult<BaseResponse<Map<String,dynamic>?>>> sendForgotPasswordOtp(
      String email) async {
    return handleApiFutureWithBase(
        endPoint: FORGOT_PASSWORD_ENDPOINT,
        methodFunction: http.post,
        formData: {"email": email});
  }

  @override
  Future<NetworkResult<BaseResponse<String?>>> verifyOtpForgotPassword(
      String email, String otp) async {
    return handleApiFutureWithBase(
        endPoint: VERIFY_FORGOT_PASSWORD_ENDPOINT,
        methodFunction: http.post,
        formData: {"email": email, "token": otp});
  }

  @override
  Future<NetworkResult<BaseResponse<String?>>> verifyEmail(String otp) async {
    return handleApiFutureWithBase(
        endPoint: SUBMIT_VERIFY_EMAIL_ENDPOINT,
        methodFunction: http.post,
        authorizationToken: PreferenceManager.getInstance().getSession().plainTextToken,
        formData: {"token": otp});
  }

  @override
  Future<NetworkResult<BaseResponse<Map<String,dynamic>?>>> resendOtpOnEmail(
      String email) async {
    return handleApiFutureWithBase(
        endPoint: RESEND_VERIFY_EMAIL_ENDPOINT,
        methodFunction: http.post,
        formData: {"email": email},
        authorizationToken: "${PreferenceManager.getInstance().getSession().plainTextToken}");
  }

  @override
  Future<NetworkResult<String?>> resetPassword(
      String email, String password, String confirmPassword) async {
    return handleApiFutureWithBase(
        endPoint: RESET_PASSWORD_ENDPOINT, methodFunction: http.post, formData: {"email":email,"password":password,"c_password":confirmPassword});
  }
}
