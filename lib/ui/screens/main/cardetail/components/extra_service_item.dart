import 'package:autorent/app/res/colors.dart';
import 'package:autorent/ui/components/app_expandable_text.dart';
import 'package:autorent/ui/screens/main/carrent/vm/car_rent_book_view_model.dart';
import 'package:autorent/ui/utils/country_extensions.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:data/lib.dart';
import 'package:domain/lib.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ExtraServiceItem extends StatefulWidget {
  final RentalAdditional extraService;
  final PriceMode mode;

  const ExtraServiceItem(
      {super.key, required this.extraService, required this.mode});

  @override
  State<ExtraServiceItem> createState() => _ExtraServiceItemState();
}

class _ExtraServiceItemState extends State<ExtraServiceItem> {
  late bool _isSelected;

  late CarRentBookViewModel viewModel;

  @override
  void initState() {
    viewModel = context.read<CarRentBookViewModel>();
    if (widget.extraService.isMandatory &&
        !widget.extraService.isHideByDefault) {
      viewModel.addExtraService(widget.extraService);
    }
    _isSelected = viewModel.isAlreadyHaveExtraService(widget.extraService);
    // debugPrint("isSelected: ${widget.extraService.title}:${widget.extraService.additionalId} -> $_isSelected , hide by default: ${widget.extraService.isHideByDefault}");

    viewModel.addListener(_onDateUpdateListener);

    super.initState();
  }

  @override
  void dispose() {
    viewModel.removeListener(_onDateUpdateListener);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // debugPrint("${widget.extraService.title} -> isSelected: $_isSelected");
    return (_isSelected == false && widget.extraService.isHideByDefault == true)
        ? const SizedBox.shrink()
        : CupertinoListTile(
            backgroundColorActivated: appTransparent,
            title: Transform(
                transform: Matrix4.translationValues(
                    PreferenceManager.getInstance()
                                .getCurrentLocale()
                                .languageCode ==
                            "ar"
                        ? 0
                        : -8,
                    0,
                    0),
                child: Text(
                  widget.extraService.title.toString(),
                  style: Theme.of(context).textTheme.labelLarge,
                )),
            subtitle: Transform(
              transform: Matrix4.translationValues(
                  PreferenceManager.getInstance()
                              .getCurrentLocale()
                              .languageCode ==
                          "ar"
                      ? 0
                      : -8,
                  0,
                  0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  widget.extraService.description?.isNotEmpty == true
                      ? AppExpandableText(
                         text:  widget.extraService.description ?? "",
                         // overflow: TextOverflow.ellipsis,
                          trimLines: 2,
                          style:
                              Theme.of(context).textTheme.bodySmall?.copyWith(
                                    fontSize: 11,
                                    color:
                                        appGray, // You can replace with appGray color
                                  ),
                        )
                      : 0.height,
                  2.height,
                  widget.extraService.warning?.isNotEmpty == true
                      ?  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(horizontal: 6,vertical: 2),
                    decoration: BoxDecoration(
                      color: appOrange50,
                      borderRadius: BorderRadius.circular(4),
                      border:  Border.all(color: appOrange400, width: 0.5),
                    ),
                          child: Text(widget.extraService.warning ?? "", style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                          color: appYellowDark,
                        ),
                        ))
                      : 0.height
                ],
              ),
            ),
            // dense: true,
            // controlAffinity: ListTileControlAffinity.leading,
            //materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
            // visualDensity: const VisualDensity(
            //     horizontal: VisualDensity.minimumDensity,
            //     vertical: VisualDensity.minimumDensity),
            // value: _isSelected,
            trailing: Text(
              "${widget.extraService.getPriceFromMode(widget.mode).toDisplayAfterVatAppliedAmount().toCurrencyWithPosition()}",
              style: Theme.of(context)
                  .textTheme
                  .labelLarge
                  ?.copyWith(fontWeight: FontWeight.w700, color: appBlue),
            ),
            //  isThreeLine: false,
            // activeColor: appBlue,
            padding: EdgeInsets.zero,
            leading: CupertinoCheckbox(
              value: _isSelected,
              activeColor: appBlue,
              onChanged: (bool? value) {
                if (widget.extraService.isMandatory) return;
                if (value == true) {
                  viewModel.addExtraService(widget.extraService);
                } else {
                  viewModel.removeExtraService(widget.extraService);
                }
                setState(() {
                  _isSelected = value!;
                });
              },
            ),
            onTap: widget.extraService.isMandatory
                ? null
                : () {
                    setState(() {
                      _isSelected = !_isSelected;
                    });
                    if (_isSelected == true) {
                      viewModel.addExtraService(widget.extraService);
                    } else {
                      viewModel.removeExtraService(widget.extraService);
                    }
                  },
          );
  }

  void _onDateUpdateListener() {
    setState(() {
      _isSelected = viewModel.isAlreadyHaveExtraService(widget.extraService);
    });
  }
}
