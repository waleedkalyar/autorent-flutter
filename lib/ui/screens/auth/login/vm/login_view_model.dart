import 'package:data/lib.dart';
import 'package:domain/lib.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';

class LoginViewModel extends ChangeNotifier {
  final AuthRepo _authRepo;

  LoginViewModel({required AuthRepo authRepo}) : _authRepo = authRepo;

  Future<void> loginWithEmailAndPassword(
      String email, String password, bool remember) async {

    try {
      var result = await _authRepo.loginWithEmailPassword(email: email, password: password, rememberMe: remember, fcmToken:  await FirebaseMessaging.instance.getToken() ?? "");
      if (result is NetworkSuccess) {
        LoginResponse response =
        LoginResponse.fromJson((result as NetworkSuccess).data);
        SessionModel sessionModel = response.toSession();
       // debugPrint(" token -> ${response.plainTextToken}");
      //  debugPrint(" expire -> ${sessionModel.expiresAt}");
       // debugPrint(" isVerified -> ${sessionModel.isVerified}");
        PreferenceManager.getInstance().saveUserSessionInPref(sessionModel);
       // debugPrint(" valid session -> ${sessionModel.isValidSession()}");
      }else if (result is NetworkError) {
       // print("error -> ${(result as NetworkError).message}");
        return Future.error((result as NetworkError).message);
      }
    }catch(e){
      return Future.error("Something Went Wrong, $e");
    }
  }
}
