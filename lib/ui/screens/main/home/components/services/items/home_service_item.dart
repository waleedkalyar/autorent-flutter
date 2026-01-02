import 'package:autorent/app/res/colors.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class HomeServiceItem extends StatelessWidget {
  final String serviceIcon;
  final String serviceName;
  final Function(String service) onServiceClick;

  const HomeServiceItem(
      {super.key, required this.serviceIcon, required this.serviceName, required this.onServiceClick});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(0),
      child: Material(
        elevation: 0.3,
        borderOnForeground: false,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        child: Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: appSlateBlue,
              boxShadow: const [
                BoxShadow(color: appBlueLight, spreadRadius: 0.1,blurRadius: 0.4)
              ]
          ),
          child: InkWell(
            customBorder: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            onTap: () => onServiceClick(serviceName),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                4.height,
                SvgPicture.asset(
                  serviceIcon,
                  width: 32,
                  height: 32,
                  colorFilter: const ColorFilter.mode(appBlue, BlendMode.srcIn),
                ),
                10.height,
                Text(
                  serviceName,
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(color: appBlue, fontWeight: FontWeight.w600),
                  textAlign: TextAlign.center,
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
