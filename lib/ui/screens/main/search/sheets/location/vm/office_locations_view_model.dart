import 'package:data/lib.dart';
import 'package:domain/lib.dart';
import 'package:flutter/foundation.dart';

class OfficeLocationsViewModel extends ChangeNotifier {
  final GeneralRepo _generalRepo;

  OfficeLocationsViewModel({required GeneralRepo generalRepo})
      : _generalRepo = generalRepo;

  Future<List<Area>> getOfficeLocations() async {
    var data = await _generalRepo.fetchOfficeLocations();
    if (data is NetworkSuccess) {
      try{
        Map<String,dynamic> list = (data as NetworkSuccess).data as Map<String,dynamic>;
        List<Area> areas = [];
      list.forEach((city, areasJson)  {
        areas.addAll((areasJson as List).map((areaJson) => Area.fromJson(areaJson)).toList());
      });

      return Future.value(areas);
      } catch(e){
       // print(e);
        return Future.error("$e");
      }
    } else if (data is NetworkError) {
     // print((data as NetworkError).message);
      return Future.error((data as NetworkError).message);
    } else {
      //print("Something went wrong!");
      return Future.error("Something went wrong!");
    }
  }
}
