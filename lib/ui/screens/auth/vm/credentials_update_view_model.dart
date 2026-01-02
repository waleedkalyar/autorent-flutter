import 'package:data/lib.dart';
import 'package:domain/lib.dart';
import 'package:flutter/foundation.dart';

class CredentialsUpdateViewModel extends ChangeNotifier {
  final AuthRepo _authRepo;

  CredentialsUpdateViewModel({required AuthRepo authRepo})
      : _authRepo = authRepo;

  String? _forgotPasswordEmail;

  bool forgotPasswordMode = false;

  String pinCode = "";
  String otpMessage = "";

  void setForgotPasswordEMail(String email) {
    _forgotPasswordEmail = email;
  }

  String? get forgotEmail => _forgotPasswordEmail;

  bool get isPhoneVerifiedEnabled => PreferenceManager.getInstance().getCurrentCountry().isPhoneVerifyEnabled;



  Future<String> sendForgotPasswordEmail(String email) async {
    try {
      var data = await _authRepo.sendForgotPasswordOtp(email);
      if (data is NetworkSuccess) {
        String message =
            ((data as NetworkSuccess).data as BaseResponse).message ?? "";
       // debugPrint("message: ${(data as NetworkSuccess).data.toString()}");
       // var d = (((data as NetworkSuccess).data as BaseResponse).data);
       // debugPrint("data: $d");
        //pinCode = d["pin"].toString();
        setForgotPasswordEMail(email);
        forgotPasswordMode = true;
        return Future.value(message);
      } else if (data is NetworkError) {
        return Future.error((data as NetworkError).message);
      } else {
        return Future.error("Something went wrong!");
      }
    } catch (e) {
      debugPrint("$e");
      return Future.error(e);
    }
  }

  Future<String> verifyOtp(String otp) =>
      _forgotPasswordEmail != null && _forgotPasswordEmail!.isNotEmpty == true
          ? _verifyForgotPasswordOtp(otp)
          : _verifyEmailAddress(otp);

  Future<String> _verifyForgotPasswordOtp(String otp) async {
    try {
      var data =
          await _authRepo.verifyOtpForgotPassword(forgotEmail ?? "", otp);
      if (data is NetworkSuccess) {
        String message =
            ((data as NetworkSuccess).data as BaseResponse).message ?? "";
        //_forgotPasswordEmail = null;
        return Future.value(message);
      } else if (data is NetworkError) {
        return Future.error((data as NetworkError).message);
      } else {
        return Future.error("Something went wrong!");
      }
    } catch (e) {
      return Future.error(e);
    }
  }

  Future<String> _verifyEmailAddress(String otp) async {
    try {
      var data = await _authRepo.verifyEmail(otp);
      if (data is NetworkSuccess) {
        String message =
            ((data as NetworkSuccess).data as BaseResponse).message ?? "";
        SessionModel session = PreferenceManager.getInstance().getSession();
        session.setVerified(true);
        PreferenceManager.getInstance().saveUserSessionInPref(session);
        return Future.value(message);
      } else if (data is NetworkError) {
        print((data as NetworkError).message);
        return Future.error((data as NetworkError).message);
      } else {
        return Future.error("Something went wrong!");
      }
    } catch (e) {
      return Future.error(e);
    }
  }

  Future<String> resendVerifyEmailOtp() async {
    try {
      var data = await _authRepo
          .resendOtpOnEmail(PreferenceManager.getInstance().getSession().email);
      if (data is NetworkSuccess) {
        String message =
            ((data as NetworkSuccess).data as BaseResponse).message ?? "";
       // var d = (((data as NetworkSuccess).data as BaseResponse).data);
       //pinCode = d["pin"].toString();
        forgotPasswordMode = false;
        return Future.value(message);
      } else if (data is NetworkError) {
        return Future.error((data as NetworkError).message);
      } else {
        return Future.error("Something went wrong!");
      }
    } catch (e) {
      return Future.error(e);
    }
  }

  Future<String> updatePassword(String password, String confirmPassword) async {
    try {
      var data = await _authRepo.resetPassword(
          _forgotPasswordEmail ?? PreferenceManager.getInstance().getSession().email, password, confirmPassword);
      if (data is NetworkSuccess) {
        BaseResponse base = ((data as NetworkSuccess).data) as BaseResponse;
        // LoginResponse response = LoginResponse.fromJson(base.data);
        // SessionModel session = PreferenceManager.getInstance().getSession();
        //  session.copyWith(
        //      plainTextToken: response.plainTextToken,
        //      expiresAt: response.expiresAt);
        //  PreferenceManager.getInstance().saveUserSessionInPref(session);
       // pinCode = "";
        String message = base.message ?? "";
        return Future.value(message);
      } else if (data is NetworkError) {
        return Future.error((data as NetworkError).message);
      } else {
        return Future.error("Something went wrong!");
      }
    } catch (e) {
      return Future.error(e);
    }
  }
}
