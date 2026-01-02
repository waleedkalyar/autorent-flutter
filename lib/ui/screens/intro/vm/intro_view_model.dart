import 'package:data/lib.dart';
import 'package:domain/lib.dart';
import 'package:flutter/foundation.dart';

class IntroViewModel extends ChangeNotifier {
  final GeneralRepo _generalRepo;

  List<SplashResponse> splash = [];

  IntroViewModel({required GeneralRepo generalRepo})
      : _generalRepo = generalRepo;

  Future<List<SplashResponse>> getSplash() async {
    var data = await _generalRepo.fetchSplash();
    if (data is NetworkError) {
      String msg = (data as NetworkError).message;
      debugPrint(msg);
      return Future.error(msg);
    } else if (data is NetworkSuccess) {
      List<dynamic> list = ((data as NetworkSuccess).data) as List<dynamic>;
      List<SplashResponse> splash = [];
      for (var entry in list) {
        splash.add(SplashResponse.fromJson(entry));
      }
      return Future.value(splash);
    } else {
      return Future.error("Something went wrong.");
    }
  }
}
