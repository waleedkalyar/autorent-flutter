import 'package:autorent/app/res/colors.dart';
import 'package:autorent/ui/screens/main/cardetail/components/insurance_card.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:flutter/material.dart';

import 'unordered_list.dart';

class ItemInsuranceDetail extends StatefulWidget {
 final InsuranceType groupValue;
 final InsuranceType currentValue;
 final Function(InsuranceType? type) onSelect;

  const ItemInsuranceDetail(
      {super.key,
      required this.groupValue,
      required this.currentValue,
      required this.onSelect});

  @override
  State<ItemInsuranceDetail> createState() => _ItemInsuranceDetailState();
}

class _ItemInsuranceDetailState extends State<ItemInsuranceDetail> {
  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 4),
      color: appWhite,
      elevation: 0.0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: Column(
        children: [
          RadioListTile<InsuranceType>(
            title: Transform(
                transform: Matrix4.translationValues(-8, 0, 0),
                child: Text(
                  toDisplayable(widget.currentValue),
                  style: Theme.of(context)
                      .textTheme
                      .labelLarge
                      ?.copyWith(fontSize: 16, fontWeight: FontWeight.w700),
                )),
            subtitle: Transform(
              transform: Matrix4.translationValues(-8, 0, 0),
              child: RichText(
                text: TextSpan(children: [
                  TextSpan(
                    text: toDisplayablePrices(widget.currentValue),
                    style: Theme.of(context)
                        .textTheme
                        .labelLarge
                        ?.copyWith(fontWeight: FontWeight.w700, fontSize: 12),
                  ),
                  widget.currentValue != InsuranceType.none
                      ? TextSpan(
                          text: "/ 4 days",
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(fontSize: 10, color: appGrayDark))
                      : WidgetSpan(child: 0.height)
                ]),
              ),
            ),
            toggleable: true,
            dense: true,
            controlAffinity: ListTileControlAffinity.leading,
            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
            visualDensity: const VisualDensity(
                horizontal: VisualDensity.minimumDensity,
                vertical: VisualDensity.minimumDensity),
            value: widget.currentValue,
            groupValue: widget.groupValue,
            isThreeLine: false,
            activeColor: appBlue,
            contentPadding: const EdgeInsets.only(left: 4, right: 4, top: 4),
            onChanged: widget.onSelect,
          ),
          Padding(
            padding:
                const EdgeInsets.only(left: 16.0, right: 16.0, bottom: 8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "If the user chooses not to include insurance. they assume full responsibility for any damage or loss during the rental period. The user will be liabe for all costs related to vehicle damage, accidents, theft, or third party claims.",
                  style: Theme.of(context).textTheme.bodySmall,
                  textAlign: TextAlign.start,
                ),
                widget.currentValue != InsuranceType.none ? 5.height : 0.height,
                widget.currentValue != InsuranceType.none
                    ? const Divider(
                        thickness: 0.7,
                        color: appGrayLight,
                      )
                    : 0.height,
                widget.currentValue != InsuranceType.none ? 5.height : 0.height,
                widget.currentValue != InsuranceType.none
                    ? Text(
                        "Coverage Details",
                        style: Theme.of(context)
                            .textTheme
                            .labelMedium
                            ?.copyWith(fontWeight: FontWeight.w700),
                      )
                    : 0.height,
                widget.currentValue != InsuranceType.none ? 3.height : 0.height,
                widget.currentValue != InsuranceType.none
                    ? UnorderedList(
                        texts: const [
                          "Cover damages up to 10,000 AED for the rental vehicle",
                          "Third party liability coverage up to 100,000 AED",
                          "Deductible: 500 AED for any damage claim",
                          "No Coverage for the theft or total loss",
                        ],
                        style: Theme.of(context)
                            .textTheme
                            .bodySmall!
                            .copyWith(color: appGrayDark),
                      )
                    : 0.height,
              ],
            ),
          )
        ],
      ),
    );
  }
}

String toDisplayable(InsuranceType type) {
  switch (type) {
    case InsuranceType.none:
      return "No Insurance";
    case InsuranceType.basic:
      return "Standard Coverage";
    case InsuranceType.full:
      return "Full Protection Package";
  }
}

String toDisplayablePrices(InsuranceType type) {
  switch (type) {
    case InsuranceType.none:
      return "Free";
    case InsuranceType.basic:
      return "AED 100";
    case InsuranceType.full:
      return "AED 160";
  }
}
