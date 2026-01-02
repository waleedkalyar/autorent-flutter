import 'package:autorent/app/res/colors.dart';
import 'package:autorent/generated/assets.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/components/app_input_field.dart';
import 'package:autorent/ui/dialogs/app_decision_dialog.dart';
import 'package:autorent/ui/screens/main/carrent/vm/car_rent_book_view_model.dart';
import 'package:autorent/ui/screens/main/search/sheets/datetime/date_time_selection_sheet.dart';
import 'package:autorent/ui/screens/main/search/sheets/location/chose_location_sheet_view.dart';
import 'package:autorent/ui/utils/common.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:autorent_place_picker/lib.dart';
import 'package:data/lib.dart';
import 'package:domain/lib.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

class TimeLocationSelectionCard extends StatefulWidget {
  final DateTime? startDate, endDate;
  final List<PriceMode> activeModes;

  const TimeLocationSelectionCard({super.key, this.startDate, this.endDate, required this.activeModes});

  @override
  State<TimeLocationSelectionCard> createState() =>
      _TimeLocationSelectionCardState();
}

class _TimeLocationSelectionCardState extends State<TimeLocationSelectionCard> {
  late CarRentBookViewModel viewModel;

  late final TextEditingController _pickUpLocationController;
  late final TextEditingController _dropOffLocationController;

  int _selectedDays = 1;

  late DateTime startDate, endDate;

  @override
  void initState() {
    viewModel = Provider.of(context, listen: false);
    //print("Start date -> ${viewModel.startDate}");
    // print("End date -> ${viewModel.endDate}");
    _pickUpLocationController = TextEditingController();
    _dropOffLocationController = TextEditingController();
    startDate = widget.startDate ?? DateTime.now();
    endDate = widget.endDate ?? DateTime.now();
    //debugPrint("pick up -> ${viewModel.isSelfPickUp() ? viewModel.selfPickUp?.formattedAddress ?? "" : viewModel.pickUpLocation?.title ?? ""}");
    //debugPrint("drop off -> ${viewModel.isSelfDropOff() ? viewModel.selfDropOff?.formattedAddress ?? "" : viewModel.dropOffLocation?.title ?? ""}");
    _pickUpLocationController.text = viewModel.isSelfPickUp()
        ? viewModel.selfPickUp?.formattedAddress ?? ""
        : viewModel.pickUpLocation?.title ?? "";
    _dropOffLocationController.text = viewModel.isSelfDropOff()
        ? viewModel.selfDropOff?.formattedAddress ?? ""
        : viewModel.dropOffLocation?.title ?? "";
    _refreshDuration();
    super.initState();
  }

  void _refreshDuration() {
    var difference = endDate.difference(startDate);
    _selectedDays = difference.inDays + 1;
    if (endDate.hour > startDate.hour) {
      _selectedDays += 1;
    }
  }

  @override
  void dispose() {
    _pickUpLocationController.dispose();
    _dropOffLocationController.dispose();
    super.dispose();
  }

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
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SvgPicture.asset(
                      Assets.iconsCalendarDottedOutlined,
                      width: 20,
                      height: 16,
                      fit: BoxFit.fitWidth,
                    ),
                    5.width,
                    Text(
                      "${AppLocalizations.of(context)?.slotAndDuration}",
                      style: Theme.of(context)
                          .textTheme
                          .labelLarge
                          ?.copyWith(fontSize: 16, fontWeight: FontWeight.w700),
                    ),
                  ],
                ),
              ],
            ),
            const Divider(
              thickness: 0.7,
              color: appGrayLight,
            ),
            5.height,
            Text(
              "${AppLocalizations.of(context)?.pickUpLocation}",
              style: Theme.of(context).textTheme.labelMedium,
            ),
            4.height,
            AppInputField(
              prefixIcon: Assets.iconsLocationOutlined,
              hintText: "${AppLocalizations.of(context)?.selectPickupLocation}",
              controller: _pickUpLocationController,
              onClick: () => viewModel.isSelfPickUp()
                  ? context.showMyModelBottomSheet(
                      bottomSheet: AppPlacePicker(
                      apiKey: dotenv.env['mapAPIKey'] ?? '',
                      searchIconRes: Assets.iconsIcSearch,
                      layersIconRes: Assets.iconsSolarLayersLinear,
                      locationIconRes: Assets.iconsLocationArea,
                      myLocationIconRes: Assets.iconsMyLocationOutlined,
                      operationalCountryCodes: PreferenceManager.getInstance()
                          .getAllCountries()
                          .map((c) => c.iso2.toString())
                          .toList(),
                      onPlacedPicked: (location) {
                        viewModel.setPickUpSelfLocation(location);
                        setState(() {
                          _pickUpLocationController.text =
                              location.formattedAddress;
                        });
                      },
                    ))
                  : context.showMyModelBottomSheet(
                      bottomSheet: ChoseLocationSheetView(
                        title:
                            "${AppLocalizations.of(context)?.pickUpLocation}",
                        onSelect: (location) {
                          var unselectedServices =
                              viewModel.hasUnSelectedExtraServiceByType(
                                  location.type, "pickup");
                          if (unselectedServices != null) {
                            context.showAppDialog(
                                dismisable: true,
                                dialog: AppDecisionDialog(
                                    assetIcon: Assets.iconsExtraService,
                                    title: "${unselectedServices.title}",
                                    message:
                                        "Your selected location requires ${unselectedServices.title} service with extra charges. Do you want to add this service and proceed with this location?",
                                    onButtonClick: () {
                                      viewModel
                                          .addExtraService(unselectedServices);
                                      viewModel.setPickUpLocation(location);
                                      setState(() {
                                        _pickUpLocationController.text =
                                            location.title;
                                      });
                                    }));
                          } else {
                            var alreadySelectedOnPreviousLocation = viewModel.hasSelectedExtraServiceByType("pickup");
                            if(alreadySelectedOnPreviousLocation!= null){
                              viewModel.removeExtraService(alreadySelectedOnPreviousLocation);
                            }
                            viewModel.setPickUpLocation(location);
                            setState(() {
                              _pickUpLocationController.text = location.title;
                            });
                          }
                        },
                      ),
                      dismissible: true),
              readOnly: true,
            ),
            Text(
              "${AppLocalizations.of(context)?.dropOffLocation}",
              style: Theme.of(context).textTheme.labelMedium,
            ),
            4.height,
            AppInputField(
              prefixIcon: Assets.iconsLocationOutlined,
              controller: _dropOffLocationController,
              hintText:
                  "${AppLocalizations.of(context)?.selectDropOffLocation}",
              readOnly: true,
              onClick: () => viewModel.isSelfDropOff()
                  ? context.showMyModelBottomSheet(
                      bottomSheet: AppPlacePicker(
                      apiKey: dotenv.env['mapAPIKey'] ?? '',
                      searchIconRes: Assets.iconsIcSearch,
                      layersIconRes: Assets.iconsSolarLayersLinear,
                      locationIconRes: Assets.iconsLocationArea,
                      myLocationIconRes: Assets.iconsMyLocationOutlined,
                      operationalCountryCodes: PreferenceManager.getInstance()
                          .getAllCountries()
                          .map((c) => c.iso2.toString())
                          .toList(),
                      onPlacedPicked: (location) {
                        viewModel.setDropOffSelfLocation(location);
                        setState(() {
                          _dropOffLocationController.text =
                              location.formattedAddress;
                        });
                      },
                    ))
                  : context.showMyModelBottomSheet(
                      bottomSheet: ChoseLocationSheetView(
                        title:
                            "${AppLocalizations.of(context)?.dropOffLocation}",
                        onSelect: (location) {
                          var unselectedServices =
                              viewModel.hasUnSelectedExtraServiceByType(
                                  location.type, "dropoff");
                          if (unselectedServices != null) {
                            context.showAppDialog(
                                dismisable: true,
                                dialog: AppDecisionDialog(
                                    assetIcon: Assets.iconsExtraService,
                                    title: "${unselectedServices.title}",
                                    message:
                                    "Your selected location requires ${unselectedServices.title} service with extra charges. Do you want to add this service and proceed with this location?",
                                    onButtonClick: () {
                                      viewModel
                                          .addExtraService(unselectedServices);
                                      viewModel.setDropOffLocation(location);
                                      setState(() {
                                        _dropOffLocationController.text = location.title;
                                      });
                                    }));
                          } else {
                            var alreadySelectedOnPreviousLocation = viewModel.hasSelectedExtraServiceByType("dropoff");
                            if(alreadySelectedOnPreviousLocation!= null){
                              viewModel.removeExtraService(alreadySelectedOnPreviousLocation);
                            }
                            viewModel.setDropOffLocation(location);
                            setState(() {
                              _dropOffLocationController.text = location.title;
                            });
                          }
                        },
                      ),
                      dismissible: true),
            ),
            3.height,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                    flex: 1,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(8),
                      onTap: () => context.showMyModelBottomSheet(
                          bottomSheet: DateTimeSelectionSheet(
                            start: startDate,
                            end: endDate,
                            activeModes: widget.activeModes,
                            onDateTimePick: (start, end, days) {
                              viewModel.setStartEndDates(start, end);
                              setState(() {
                                startDate = start;
                                endDate = end;
                                _selectedDays = days;
                              });
                            },
                          ),
                          dismissible: true),
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: appSlate),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              "${AppLocalizations.of(context)?.pickupDate}",
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(fontSize: 12, color: appGray),
                            ),
                            2.height,
                            Text(
                              startDate.toMonthNameDayNameDate(),
                              style: Theme.of(context)
                                  .textTheme
                                  .headlineSmall
                                  ?.copyWith(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600),
                            ),
                            Text(
                              startDate.to12HoursTime(),
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(fontSize: 14, color: appBlack),
                            ),
                          ],
                        ),
                      ),
                    )),
                Flexible(
                    flex: 1,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          _selectedDays > 1
                              ? "$_selectedDays ${AppLocalizations.of(context)?.days}"
                              : "$_selectedDays ${AppLocalizations.of(context)?.day}",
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
                    child: InkWell(
                      borderRadius: BorderRadius.circular(8),
                      onTap: () => context.showMyModelBottomSheet(
                          bottomSheet: DateTimeSelectionSheet(
                            start: startDate,
                            end: endDate,
                            activeModes: widget.activeModes,
                            onDateTimePick: (start, end, days) {
                              viewModel.setStartEndDates(start, end);
                              setState(() {
                                startDate = start;
                                endDate = end;
                                _selectedDays = days;
                              });
                            },
                          ),
                          dismissible: true),
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: appSlate),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              "${AppLocalizations.of(context)?.dropOffDate}",
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(fontSize: 12, color: appGray),
                            ),
                            2.height,
                            Text(
                              endDate.toMonthNameDayNameDate(),
                              style: Theme.of(context)
                                  .textTheme
                                  .headlineSmall
                                  ?.copyWith(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600),
                            ),
                            Text(
                              endDate.to12HoursTime(),
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(fontSize: 14, color: appBlack),
                            ),
                          ],
                        ),
                      ),
                    )),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
