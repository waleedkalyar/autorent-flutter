import 'package:domain/lib.dart';

abstract class AuthRepo {
  Future<NetworkResult<LoginResponse>> loginWithEmailPassword(
      {required String email,
      required String password,
      required bool rememberMe,
      required String fcmToken});

  Future<NetworkResult<LoginResponse>> signupWithEmailAndPassword(
      {required SignUpRequest request});


  Future<NetworkResult<BaseResponse<Map<String,dynamic>?>>> sendForgotPasswordOtp(String email);

  Future<NetworkResult<BaseResponse<String?>>> verifyOtpForgotPassword(String email, String otp);

  Future<NetworkResult<BaseResponse<String?>>> verifyEmail(String otp);

  Future<NetworkResult<BaseResponse<Map<String,dynamic>?>>> resendOtpOnEmail(String email);

  Future<NetworkResult<String?>> resetPassword(String email, String password, String confirmPassword);
}
