import 'package:data/lib.dart';
import 'package:data/src/repos/auth/auth_repo_impl.dart';
import 'package:data/src/repos/bookings/bookings_repo_impl.dart';
import 'package:data/src/repos/cars/cars_repo_impl.dart';
import 'package:data/src/repos/general/general_repo_impl.dart';
import 'package:data/src/repos/notifications/notifications_repo_impl.dart';
import 'package:data/src/repos/profile/profile_repo_impl.dart';
import 'package:flutter/material.dart';

class ReposInjection extends StatelessWidget {
  final Widget child;

  const ReposInjection({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return FlutterInjectionsWidget(builder: (_) => child, injections: [
      Inject<CarsRepo>((i) => CarsRepoImpl()),
      Inject<AuthRepo>((i) => AuthRepoImpl()),
      Inject<GeneralRepo>((i) => GeneralRepoImpl()),
      Inject<ProfileRepo>((i) => ProfileRepoImpl()),
      Inject<BookingRepo>((i) => BookingRepoImpl()),
      Inject<NotificationsRepo>((i) => NotificationsRepoImpl()),
    ]);
  }
}
