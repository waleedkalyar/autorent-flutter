import 'package:autorent/app/vm/app_view_model.dart';
import 'package:autorent/ui/screens/auth/login/vm/login_view_model.dart';
import 'package:autorent/ui/screens/auth/sign_up/vm/sign_up_viewmodel.dart';
import 'package:autorent/ui/screens/auth/vm/credentials_update_view_model.dart';
import 'package:autorent/ui/screens/main/bookings/extra/vm/booking_extra_time_view_model.dart';
import 'package:autorent/ui/screens/main/bookings/my_bookings_view_model.dart';
import 'package:autorent/ui/screens/intro/vm/intro_view_model.dart';
import 'package:autorent/ui/screens/main/cardetail/vm/car_detail_view_model.dart';
import 'package:autorent/ui/screens/main/carlist/vm/cars_list_view_model.dart';
import 'package:autorent/ui/screens/main/carrent/sheets/ottu/ottu_checkout_view_model.dart';
import 'package:autorent/ui/screens/main/carrent/sheets/pay_methods/vm/payment_methods_view_model.dart';
import 'package:autorent/ui/screens/main/carrent/sheets/promo/vm/promo_codes_view_model.dart';
import 'package:autorent/ui/screens/main/carrent/vm/car_rent_book_view_model.dart';
import 'package:autorent/ui/screens/main/home/vm/home_view_model.dart';
import 'package:autorent/ui/screens/main/home/vm/top_deals_view_model.dart';
import 'package:autorent/ui/screens/main/notifications/vm/notifications_view_model.dart';
import 'package:autorent/ui/screens/main/profile/pages/delete/delete_account_view_model.dart';
import 'package:autorent/ui/screens/main/profile/screens/detail/vm/profile_detail_view_model.dart';
import 'package:autorent/ui/screens/main/profile/vm/profile_view_model.dart';
import 'package:autorent/ui/screens/main/search/sheets/filter/vm/car_filters_view_model.dart';
import 'package:autorent/ui/screens/main/search/sheets/location/vm/office_locations_view_model.dart';
import 'package:data/lib.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ViewModelsInjection extends StatelessWidget {
  final Widget child;

  const ViewModelsInjection({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<AppViewModel>(
            create: (_) => AppViewModel(
                profileRepo: FlutterInjections.get<ProfileRepo>(),
                generalRepo: FlutterInjections.get<GeneralRepo>())),
        Provider<LoginViewModel>(
            create: (_) =>
                LoginViewModel(authRepo: FlutterInjections.get<AuthRepo>())),
        Provider<SignUpViewModel>(
            create: (_) =>
                SignUpViewModel(authRepo: FlutterInjections.get<AuthRepo>())),
        ProxyProvider<AppViewModel, CarsListViewModel>(
          update: (_, appViewModel, __) => CarsListViewModel(
              carsRepo: FlutterInjections.get<CarsRepo>(),
              appViewModel: appViewModel),
        ),
        ChangeNotifierProvider.value(
          value:
              CarFiltersViewModel(carsRepo: FlutterInjections.get<CarsRepo>()),
        ),
        ChangeNotifierProvider.value(
            value: CarDetailViewModel(
                carsRepo: FlutterInjections.get<CarsRepo>())),
        ChangeNotifierProvider.value(
            value: ProfileDetailViewModel(
                profileRepo: FlutterInjections.get<ProfileRepo>())),
        ChangeNotifierProvider.value(
            value: ProfileViewModel(
                profileRepo: FlutterInjections.get<ProfileRepo>())),
        Provider<OfficeLocationsViewModel>(
            create: (_) => OfficeLocationsViewModel(
                generalRepo: FlutterInjections.get<GeneralRepo>())),
        ChangeNotifierProxyProvider<AppViewModel, CarRentBookViewModel>(
          update: (_, appViewModel, __) => CarRentBookViewModel(
              bookingRepo: FlutterInjections.get<BookingRepo>(),
              appViewModel: appViewModel),
          create: (ctx) => CarRentBookViewModel(
              bookingRepo: FlutterInjections.get<BookingRepo>(),
              appViewModel: ctx.read<AppViewModel>()),
        ),
        ChangeNotifierProvider.value(
            value: CredentialsUpdateViewModel(
                authRepo: FlutterInjections.get<AuthRepo>())),
        ChangeNotifierProvider.value(
            value: HomeViewModel(
                carsRepo: FlutterInjections.get<CarsRepo>(),
                generalRepo: FlutterInjections.get<GeneralRepo>())),
        ChangeNotifierProvider.value(
            value: MyBookingsViewModel(
                bookingRepo: FlutterInjections.get<BookingRepo>())),
        ChangeNotifierProvider.value(
            value: HomeViewModel(
                carsRepo: FlutterInjections.get<CarsRepo>(),
                generalRepo: FlutterInjections.get<GeneralRepo>())),
        ChangeNotifierProvider.value(
            value: TopDealsViewModel(
          carsRepo: FlutterInjections.get<CarsRepo>(),
        )),
        Provider<IntroViewModel>(
            create: (_) => IntroViewModel(
                generalRepo: FlutterInjections.get<GeneralRepo>())),
        Provider<NotificationsViewModel>(
            create: (_) => NotificationsViewModel(
                notificationsRepo: FlutterInjections.get<NotificationsRepo>())),
        ChangeNotifierProvider.value(
            value: PromoCodesViewModel(
                bookingRepo: FlutterInjections.get<BookingRepo>())),
        ChangeNotifierProvider.value(
            value: PaymentMethodsViewModel(
                bookingRepo: FlutterInjections.get<BookingRepo>())),
        ChangeNotifierProvider.value(
          value: OttuCheckoutViewModel(
              generalRepo: FlutterInjections.get<GeneralRepo>()),
        ),
        ChangeNotifierProvider.value(
          value: BookingExtraTimeViewModel(
              bookingRepo: FlutterInjections.get<BookingRepo>(),
              carsRepo: FlutterInjections.get<CarsRepo>()),
        ),
        Provider<DeleteAccountViewModel>(create: (_) => DeleteAccountViewModel(profileRepo: FlutterInjections.get<ProfileRepo>()))
      ],
      child: child,
    );
  }
}
