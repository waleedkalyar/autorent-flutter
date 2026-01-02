import 'package:data/lib.dart';
import 'package:data/src/network/base/base_request_handler.dart';
import 'package:domain/lib.dart';
import 'package:http/http.dart' as http;

class NotificationsRepoImpl
    with BaseRequestHandler
    implements NotificationsRepo {

  @override
  Future<NetworkResult<List<NotificationModel>>>
      fetchInAppNotifications() async {
    return handleApiFuture(
        endPoint: APP_NOTIFICATIONS_ENDPOINT, methodFunction: http.get);
  }
}
