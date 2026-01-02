import 'package:autorent/app/res/colors.dart';
import 'package:autorent/generated/assets.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:flutter/material.dart';

class PickupDropoffView extends StatelessWidget {
  const PickupDropoffView({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        5.height,
        Text(
          "Pick-up & Drop-off Info",
          style: Theme.of(context)
              .textTheme
              .headlineSmall
              ?.copyWith(fontSize: 18, fontWeight: FontWeight.w600),
        ),
        8.height,
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
                flex: 1,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "Pick-up Date",
                      style: Theme.of(context)
                          .textTheme
                          .bodySmall
                          ?.copyWith(fontSize: 12, color: appGray),
                    ),
                    2.height,
                    Text(
                      "Mon, Dec 23",
                      style: Theme.of(context)
                          .textTheme
                          .headlineSmall
                          ?.copyWith(fontSize: 16, fontWeight: FontWeight.w600),
                    ),
                    Text(
                      "09:00 AM",
                      style: Theme.of(context)
                          .textTheme
                          .bodySmall
                          ?.copyWith(fontSize: 14, color: appBlack),
                    ),
                  ],
                )),
            Flexible(
                flex: 1,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      "1 Day",
                      style: Theme.of(context)
                          .textTheme
                          .bodySmall
                          ?.copyWith(fontSize: 13, color: appGray),
                    ),
                    3.height,
                    Image.asset(
                      Assets.imagesCarIndicator,
                    )
                  ],
                )),
            Flexible(
                flex: 1,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      "Drop-off Date",
                      style: Theme.of(context)
                          .textTheme
                          .bodySmall
                          ?.copyWith(fontSize: 12, color: appGray),
                    ),
                    2.height,
                    Text(
                      "Mon, Dec 23",
                      style: Theme.of(context)
                          .textTheme
                          .headlineSmall
                          ?.copyWith(fontSize: 16, fontWeight: FontWeight.w600),
                    ),
                    Text(
                      "23:00 PM",
                      style: Theme.of(context)
                          .textTheme
                          .bodySmall
                          ?.copyWith(fontSize: 14, color: appBlack),
                    ),
                  ],
                )),
          ],
        ),
        8.height,
        RichText(
            text: TextSpan(children: [
          TextSpan(
            text: "Pick-up: - ",
            style: Theme.of(context)
                .textTheme
                .labelMedium
                ?.copyWith(fontWeight: FontWeight.bold, fontSize: 14),
          ),
          TextSpan(
            text: "Jhon F. Kennedy International Airport",
            style: Theme.of(context).textTheme.labelMedium,
          ),
        ])),
        5.height,
        RichText(
            text: TextSpan(children: [
          TextSpan(
            text: "Drop-off: - ",
            style: Theme.of(context)
                .textTheme
                .labelMedium
                ?.copyWith(fontWeight: FontWeight.bold, fontSize: 14),
          ),
          TextSpan(
            text: "Jhon F. Kennedy International Airport",
            style: Theme.of(context).textTheme.labelMedium,
          ),
        ])),
        2.height,
        Text(
          "Note: All times are local time",
          style:
              Theme.of(context).textTheme.bodySmall?.copyWith(color: appGray),
        ),
        8.height,
        const Divider(
          thickness: 0.9,
          color: appGrayLight,
        ),
      ],
    );
  }
}
