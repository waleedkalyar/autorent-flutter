import 'package:data/lib.dart';
import 'package:domain/lib.dart';
import 'package:flutter/foundation.dart';

class DeleteAccountViewModel extends ChangeNotifier {
  final ProfileRepo _profileRepo;

  DeleteAccountViewModel({required ProfileRepo profileRepo})
      : _profileRepo = profileRepo;

  AccountDelete? get deleteAccount =>
      PreferenceManager.getInstance().getCurrentCountry().accountDelete;

  Future<String> deleteUserAccount(String reason) async {
    final result = await _profileRepo.deleteAccount(reason);
    if (result.isSuccess) {
      var response = (result as NetworkSuccess).data as BaseResponse;
     await PreferenceManager.getInstance().logout();
      return Future.value(response.message ?? "");
    } else if (result.isError) {
      var msg = (result as NetworkError).message;
      return Future.error(msg);
    } else {
      return Future.error("Something went wrong");
    }
  }
}
