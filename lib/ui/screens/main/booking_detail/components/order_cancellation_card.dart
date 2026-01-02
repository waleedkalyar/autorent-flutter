import 'package:autorent/app/res/colors.dart';
import 'package:autorent/generated/assets.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class OrderCancellationCard extends StatelessWidget {
  const OrderCancellationCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: appWhite,
      elevation: 0.0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      borderOnForeground: true,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SvgPicture.asset(
                  Assets.iconsCrossOutlined,
                  width: 22,
                  height: 22,
                  colorFilter:
                      const ColorFilter.mode(appBlack, BlendMode.srcIn),
                ),
                8.width,
                Text(
                  "Cancellation Policy",
                  style: Theme.of(context)
                      .textTheme
                      .labelLarge
                      ?.copyWith(fontSize: 20, fontWeight: FontWeight.w700),
                ),
              ],
            ),
            const Divider(
              thickness: 0.7,
              color: appGrayLight,
            ),
            12.height,
            Text(
              "Before the pick-up time (local time)",
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(fontWeight: FontWeight.w300, fontSize: 12),
            ),
            4.height,
            Text(
              "Before 10:00 AM , Mon, Dec 23, 2024",
              style: Theme.of(context)
                  .textTheme
                  .headlineSmall
                  ?.copyWith(fontWeight: FontWeight.w600, fontSize: 18),
            ),
            1.height,
            Text(
              "Free Cancellation available.",
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w600, fontSize: 14, color: appBlue),
            ),
            12.height,
            Text(
              "After the pick-up time (local time)",
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(fontWeight: FontWeight.w300, fontSize: 12),
            ),
            4.height,
            Text(
              "After 10:00 AM , Mon, Dec 23, 2024",
              style: Theme.of(context)
                  .textTheme
                  .headlineSmall
                  ?.copyWith(fontWeight: FontWeight.w600, fontSize: 18),
            ),
            1.height,
            Text(
              "Cancellation will incur a charge equivalent to the total rental fee.",
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w400,
                  fontSize: 14,
                  color: appGrayDark),
            ),
          ],
        ),
      ),
    );
  }
}
