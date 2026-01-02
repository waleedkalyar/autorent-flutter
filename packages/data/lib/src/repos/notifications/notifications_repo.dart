import 'package:domain/lib.dart';

abstract class NotificationsRepo {


  Future<NetworkResult<List<NotificationModel>>> fetchInAppNotifications();

}
