import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:autorent/app/res/themes.dart';
import 'package:autorent/app/vm/app_view_model.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/screens/auth/forgot/forgot_password_screen.dart';
import 'package:autorent/ui/screens/auth/login/login_screen.dart';
import 'package:autorent/ui/screens/auth/otp/otp_verification_screen.dart';
import 'package:autorent/ui/screens/auth/reset/reset_password_screen.dart';
import 'package:autorent/ui/screens/auth/sign_up/sign_up_screen.dart';
import 'package:autorent/ui/screens/intro/boarding/boarding_slider_screen.dart';
import 'package:autorent/ui/screens/intro/legal/legal_info_screen.dart';
import 'package:autorent/ui/screens/main/booking_detail/booking_detail_screen.dart';
import 'package:autorent/ui/screens/main/booking_detail/invoice/invoice_screen.dart';
import 'package:autorent/ui/screens/main/cardetail/car_detail_screen.dart';
import 'package:autorent/ui/screens/main/carlist/cars_list_screen.dart';
import 'package:autorent/ui/screens/main/carlist/pages/car_enquiry_screen.dart';
import 'package:autorent/ui/screens/main/carrent/car_rent_book_screen.dart';
import 'package:autorent/ui/screens/main/confirmation/booking_confirmed_screen.dart';
import 'package:autorent/ui/screens/main/home/screens/services/corporate_lease_screen.dart';
import 'package:autorent/ui/screens/main/home/screens/services/individual_lease_screen.dart';
import 'package:autorent/ui/screens/main/home/screens/services/roadside_assistance_screen.dart';
import 'package:autorent/ui/screens/main/home/screens/special_offers_screen.dart';
import 'package:autorent/ui/screens/main/main_screen.dart';
import 'package:autorent/ui/screens/main/notifications/notifications_screen.dart';
import 'package:autorent/ui/screens/main/profile/pages/contact_us_screen.dart';
import 'package:autorent/ui/screens/main/profile/pages/feedback_screen.dart';
import 'package:autorent/ui/screens/main/profile/screens/detail/profile_detail_screen.dart';
import 'package:autorent/ui/screens/main/profile/screens/detail/edit/profile_edit_details_screen.dart';
import 'package:autorent/ui/screens/main/search/search_cars_screen.dart';
import 'package:autorent/ui/screens/others/payment/payment_web_view_screen.dart';
import 'package:autorent_place_picker/l10n/picker_localizations.dart';
import 'package:data/lib.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';

final RouteObserver<PageRoute> routeObserver = RouteObserver<PageRoute>();

class AutorentAppView extends StatelessWidget {
  const AutorentAppView({super.key});

  @override
  Widget build(BuildContext context) {
    Provider.of<AppViewModel>(context, listen: false).saveCountriesData();
    return AdaptiveTheme(
      light: appLightTheme,
      dark: appDarkTheme,
      initial: AdaptiveThemeMode.light,
      //savedThemeMode ?? AdaptiveThemeMode.light,
      builder: (theme, darkTheme) => Selector<AppViewModel, Locale>(
          selector: (ctx, appVm) => appVm.currentLocale,
          builder: (cx, local, _) {
           // debugPrint("New local snapshot: $local");
            return MaterialApp(
              localizationsDelegates: const [
                AppLocalizations.delegate,
                PickerLocalizations.delegate,
                GlobalMaterialLocalizations.delegate,
                GlobalWidgetsLocalizations.delegate,
                GlobalCupertinoLocalizations.delegate,
              ],
              supportedLocales: const [
                Locale("en"),
                Locale("ar"),
              ],
              localeResolutionCallback: (locale, supportedLocales) {
                for (var supportedLocale in supportedLocales) {
                  if (supportedLocale.languageCode == locale?.languageCode) {
                    return supportedLocale;
                  }
                }
                return supportedLocales.first;
              },
              locale: local,
              theme: theme,
              darkTheme: darkTheme,
              navigatorObservers: [routeObserver],
              debugShowCheckedModeBanner: false,
              title: "Autorent",
              home: const BoardingSliderScreen(),
              initialRoute: PreferenceManager.getInstance().isFirstTimeLaunch()
                  ? BoardingSliderScreen.route
                  : MainScreen.route,
              routes: {
                MainScreen.route: (ctx) => const MainScreen(),
                BoardingSliderScreen.route: (ctx) =>
                    const BoardingSliderScreen(),
                SearchCarsScreen.route: (ctx) => const SearchCarsScreen(),
                CarsListScreen.route: (ctx) => const CarsListScreen(),
                CarDetailScreen.route: (ctx) => const CarDetailScreen(),
                CarRentBookScreen.route: (ctx) => const CarRentBookScreen(),
                BookingConfirmedScreen.route: (ctx) =>
                    const BookingConfirmedScreen(),
                SpecialOffersScreen.route: (ctx) => const SpecialOffersScreen(),
                BookingDetailScreen.route: (ctx) => const BookingDetailScreen(),
                NotificationsScreen.route: (ctx) => const NotificationsScreen(),
                LoginScreen.route: (ctx) => const LoginScreen(),
                SignUpScreen.route: (ctx) => const SignUpScreen(),
                ForgotPasswordScreen.route: (ctx) =>
                    const ForgotPasswordScreen(),
                ContactUsScreen.route: (ctx) => const ContactUsScreen(),
                FeedbackScreen.route: (ctx) => const FeedbackScreen(),
                IndividualLeaseScreen.route: (ctx) =>
                    const IndividualLeaseScreen(),
                CorporateLeaseScreen.route: (ctx) =>
                    const CorporateLeaseScreen(),
                RoadsideAssistanceScreen.route: (ctx) =>
                    const RoadsideAssistanceScreen(),
                ProfileDetailScreen.route: (ctx) => const ProfileDetailScreen(),
                ProfileEditDetailsScreen.route: (ctx) =>
                    const ProfileEditDetailsScreen(),
                OtpVerificationScreen.route: (ctx) =>
                    const OtpVerificationScreen(),
                ResetPasswordScreen.route: (ctx) => const ResetPasswordScreen(),
                LegalInfoScreen.route: (ctx) => const LegalInfoScreen(),
                CarEnquiryScreen.route: (ctx) => const CarEnquiryScreen(),
                InvoiceScreen.route: (ctx) => const InvoiceScreen(),
                PaymentWebViewScreen.route: (ctx) =>
                    const PaymentWebViewScreen()
              },
            );
          }),
    );
  }
}
