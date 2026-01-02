import 'package:autorent/app/res/colors.dart';
import 'package:autorent/generated/assets.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/screens/main/home/components/services/items/home_service_item.dart';
import 'package:autorent/ui/screens/main/home/screens/services/corporate_lease_screen.dart';
import 'package:autorent/ui/screens/main/home/screens/services/individual_lease_screen.dart';
import 'package:autorent/ui/screens/main/home/screens/services/roadside_assistance_screen.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:flutter/material.dart';

class HomeServices extends StatelessWidget {
  const HomeServices({super.key});

  @override
  Widget build(BuildContext context) {
    Map<String, String> services = {
      Assets.iconsIndividualLeaseFilled:
          AppLocalizations.of(context)!.individualLease,
      Assets.iconsCoprateLeaseFilled:
          AppLocalizations.of(context)!.corporateLease,
      Assets.iconsRoadsideFilled:
          AppLocalizations.of(context)!.roadsideAssistance,
    };
    return SizedBox(
      width: double.infinity,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text.rich(TextSpan(children: [
            TextSpan(
              text: "${AppLocalizations.of(context)?.our}",
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontSize: 18, fontWeight: FontWeight.w700, color: appBlue),
            ),
            TextSpan(
              text: " ${AppLocalizations.of(context)?.services}",
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontSize: 18, fontWeight: FontWeight.w700, color: appRed),
            ),
          ])),

          5.height,

          SizedBox(
            height: 100,
            width: double.infinity,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: HomeServiceItem(
                      serviceIcon: services.keys.toList()[0],
                      serviceName: services.values.toList()[0],
                      onServiceClick: (s) {
                        onServiceClick(s, context);
                      }),
                ),
                16.width,
                Expanded(
                  child: HomeServiceItem(
                      serviceIcon: services.keys.toList()[1],
                      serviceName: services.values.toList()[1],
                      onServiceClick: (s) {
                        onServiceClick(s, context);
                      }),
                ),
                16.width,
                Expanded(
                  child: HomeServiceItem(
                      serviceIcon: services.keys.toList()[2],
                      serviceName: services.values.toList()[2],
                      onServiceClick: (s) {
                        onServiceClick(s, context);
                      }),
                )
              ],
            ),
          )

          // SizedBox(
          //   height: 100,
          //   width: double.infinity,
          //   child: GridView.builder(
          //     gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          //         crossAxisCount: 1,
          //         mainAxisSpacing: 2,
          //         childAspectRatio: 0.88),
          //     shrinkWrap: false,
          //     scrollDirection: Axis.horizontal,
          //     physics: const ClampingScrollPhysics(),
          //     itemBuilder: (ctx, index) {
          //       return HomeServiceItem(
          //         serviceIcon: services.keys.toList()[index],
          //         serviceName: services.values.toList()[index],
          //         onServiceClick: (String service) {
          //           //print(service);
          //           if (service.contains("Individual")) {
          //             Navigator.of(context)
          //                 .pushNamed(IndividualLeaseScreen.route);
          //           } else if (service.contains("Corporate")) {
          //             Navigator.of(context)
          //                 .pushNamed(CorporateLeaseScreen.route);
          //           } else {
          //             Navigator.of(context)
          //                 .pushNamed(RoadsideAssistanceScreen.route);
          //           }
          //         },
          //       );
          //     },
          //     itemCount: services.keys.length,
          //   ),
          // )
        ],
      ),
    );
  }

  onServiceClick(String service, BuildContext context) {
    if (service.contains("Individual") ||
        service.contains(
            AppLocalizations.of(context)?.individualLease ?? "Individual")) {
      Navigator.of(context).pushNamed(IndividualLeaseScreen.route);
    } else if (service.contains("Corporate") ||
        service.contains(
            AppLocalizations.of(context)?.corporateLease ?? "Corporate")) {
      Navigator.of(context).pushNamed(CorporateLeaseScreen.route);
    } else {
      Navigator.of(context).pushNamed(RoadsideAssistanceScreen.route);
    }
  }
}
