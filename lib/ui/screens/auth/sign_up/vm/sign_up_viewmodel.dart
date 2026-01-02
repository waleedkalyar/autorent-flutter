import 'package:data/lib.dart';
import 'package:domain/lib.dart';
import 'package:flutter/foundation.dart';

class SignUpViewModel extends ChangeNotifier {
  final AuthRepo _authRepo;

  SignUpViewModel({required AuthRepo authRepo}) : _authRepo = authRepo;


  Future<Map<String,String>?> signUpWithEmailAndPassword(SignUpRequest request) async {
    try {
      var result = await _authRepo.signupWithEmailAndPassword(request: request);
      if (result is NetworkSuccess) {
        BaseResponse baseResponse = (result as NetworkSuccess).data as BaseResponse;
        LoginResponse response =
        LoginResponse.fromJson(baseResponse.data);
        SessionModel sessionModel = response.toSession();
        if(sessionModel.name.isEmpty) {
          sessionModel.name = "${request.firstName} ${request.lastName}";
          sessionModel.email = request.email;
          sessionModel.phone = request.phone;
        }

        //debugPrint(" token -> ${sessionModel.plainTextToken}");
       // debugPrint(" expire -> ${sessionModel.expiresAt}");
        //debugPrint(" name -> ${sessionModel.name}");
        PreferenceManager.getInstance().saveUserSessionInPref(sessionModel);

       // debugPrint("res pin -> ${response.pinCode}");
       return Future.value({"message":baseResponse.message.toString()});
      } else if (result is NetworkError) {
        debugPrint(((result as NetworkError).message));
        return Future.error((result as NetworkError).message);

      } else {
        return Future.error("Something Went Wrong");
      }
    } catch (e) {
      debugPrint(e.toString());
      return Future.error("Something Went Wrong, $e");
    }
    return null;
  }
}
