import 'package:autorent/app/res/colors.dart';
import 'package:autorent/app/vm/app_view_model.dart';
import 'package:autorent/generated/assets.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/components/app_filled_button.dart';
import 'package:autorent/ui/screens/main/carlist/vm/cars_list_view_model.dart';
import 'package:autorent/ui/screens/main/search/sheets/datetime/date_time_selection_sheet.dart';
import 'package:autorent/ui/screens/main/search/sheets/location/chose_location_sheet_view.dart';
import 'package:autorent/ui/utils/common.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:domain/lib.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';

class SearchCardView extends StatefulWidget {
  final Function( DateTime start, DateTime end) onSearchClick;
  final bool dateModeOnly;
  final List<PriceMode> activeModes;

  const SearchCardView(
      {super.key, required this.onSearchClick, this.dateModeOnly = false, required this.activeModes});

  @override
  State<SearchCardView> createState() => _SearchCardViewState();
}

class _SearchCardViewState extends State<SearchCardView>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  late final TextEditingController _pickUpLocationController;
  late final TextEditingController _dropOffLocationController;

  late AppViewModel viewModel;

  int _selectedDays = 1;

  late DateTime startDate, endDate;

  @override
  void initState() {
    super.initState();
    viewModel = Provider.of(context, listen: false);
    _tabController = TabController(length: 2, vsync: this);
    _pickUpLocationController = TextEditingController();
    _dropOffLocationController = TextEditingController();
    _pickUpLocationController.text = viewModel.pickUpLocation?.title ?? "";
    _dropOffLocationController.text = viewModel.dropOffLocation?.title ?? "";
    startDate = viewModel.startDate;
    endDate = viewModel.endDate;
    _refreshDuration();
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
    _tabController.dispose();
    _pickUpLocationController.dispose();
    _dropOffLocationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: appWhite,
      elevation: 0.01,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
      child: Container(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            45.height,
            5.height,
            // Container(
            //   height: 35,
            //   decoration: BoxDecoration(
            //       color: appSlate,
            //       shape: BoxShape.rectangle,
            //       borderRadius: BorderRadius.circular(6)),
            //   child: TabBar(
            //     indicator: BoxDecoration(
            //         color: appBlack,
            //         shape: BoxShape.rectangle,
            //         borderRadius: BorderRadius.circular(6)),
            //     indicatorSize: TabBarIndicatorSize.tab,
            //     dividerHeight: 0,
            //     labelColor: appWhite,
            //     unselectedLabelColor: appGrayDark,
            //     labelStyle: Theme.of(context)
            //         .textTheme
            //         .labelLarge
            //         ?.copyWith(fontSize: 14, fontWeight: FontWeight.bold),
            //     unselectedLabelStyle: Theme.of(context)
            //         .textTheme
            //         .labelLarge
            //         ?.copyWith(fontSize: 14, fontWeight: FontWeight.bold),
            //     tabs: const [
            //       Tab(
            //         text: "With Driver",
            //       ),
            //       Tab(
            //         text: "Without Driver",
            //       ),
            //     ],
            //     controller: _tabController,
            //   ),
            // ),
            25.height,
            Stack(
              children: [
                widget.dateModeOnly ? 0.height : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "${AppLocalizations
                          .of(context)
                          ?.pickUpLocation}",
                      style: Theme
                          .of(context)
                          .textTheme
                          .labelMedium,
                    ),
                    SizedBox(
                      height: 41,
                      child: TextField(
                        controller: _pickUpLocationController,
                        onTap: () =>
                            context.showMyModelBottomSheet(
                                bottomSheet: ChoseLocationSheetView(
                                  title: "${AppLocalizations
                                      .of(context)
                                      ?.selectPickupLocation}",
                                  onSelect: (location) {
                                    viewModel.setPickUpLocation(location);
                                    setState(() {
                                      _pickUpLocationController.text =
                                          location.title;
                                    });
                                  },
                                ),
                                dismissible: true),
                        readOnly: true,
                        style: Theme
                            .of(context)
                            .textTheme
                            .labelMedium
                            ?.copyWith(
                            color: appBlack,
                            fontSize: 14,
                            fontWeight: FontWeight.normal),
                        textAlign: TextAlign.start,
                        decoration: InputDecoration(
                          prefixIcon: Padding(
                            padding:
                            const EdgeInsets.only(right: 3.0, bottom: 2),
                            child: SvgPicture.asset(
                              Assets.iconsLocationOutlined,
                              width: 16,
                              height: 16,
                              colorFilter: const ColorFilter.mode(
                                  appGray, BlendMode.srcIn),
                            ),
                          ),
                          suffixIcon: _pickUpLocationController.text.isNotEmpty
                              ? InkWell(
                            onTap: () {
                              viewModel.setPickUpLocation(null);
                              setState(() {
                                _pickUpLocationController.text = "";
                              });
                            },
                            child: const Padding(
                              padding: EdgeInsets.only(right: 3.0, bottom: 2),
                              child: Icon(Icons.close),
                            ),
                          ) : null,
                          prefixIconColor: appGray,
                          prefixIconConstraints: const BoxConstraints(
                              minWidth: 20,
                              minHeight: 20,
                              maxHeight: 20,
                              maxWidth: 20),
                          contentPadding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 13),
                          hintText: "${AppLocalizations
                              .of(context)
                              ?.selectPickupLocation}",
                          hintStyle: Theme
                              .of(context)
                              .textTheme
                              .labelMedium
                              ?.copyWith(
                              color: appGray,
                              fontSize: 14,
                              fontWeight: FontWeight.normal),
                          enabledBorder: const UnderlineInputBorder(
                            borderSide: BorderSide(color: appGrayLight),
                          ),
                          focusedBorder: const UnderlineInputBorder(
                            borderSide: BorderSide(color: appBlack),
                          ),
                        ),
                      ),
                    ),
                    25.height,
                    Text(
                      "${AppLocalizations
                          .of(context)
                          ?.dropOffLocation}",
                      style: Theme
                          .of(context)
                          .textTheme
                          .labelMedium,
                    ),
                    SizedBox(
                      height: 41,
                      child: TextField(
                        readOnly: true,
                        controller: _dropOffLocationController,
                        onTap: () =>
                            context.showMyModelBottomSheet(
                                bottomSheet: ChoseLocationSheetView(
                                  title: "${AppLocalizations
                                      .of(context)
                                      ?.dropOffLocation}",
                                  onSelect: (location) {
                                    viewModel.setDropOffLocation(location);
                                    setState(() {
                                      _dropOffLocationController.text =
                                          location.title;
                                    });
                                  },
                                ),
                                dismissible: true),
                        style: Theme
                            .of(context)
                            .textTheme
                            .labelMedium
                            ?.copyWith(
                            color: appBlack,
                            fontSize: 14,
                            fontWeight: FontWeight.normal),
                        textAlign: TextAlign.start,
                        decoration: InputDecoration(
                          prefixIcon: Padding(
                            padding:
                            const EdgeInsets.only(right: 3.0, bottom: 2),
                            child: SvgPicture.asset(
                              Assets.iconsLocationOutlined,
                              width: 16,
                              height: 16,
                              colorFilter: const ColorFilter.mode(
                                  appGray, BlendMode.srcIn),
                            ),
                          ),
                          suffixIcon: _dropOffLocationController.text.isNotEmpty
                              ? InkWell(
                            onTap: () {
                              viewModel.setDropOffLocation(null);
                              setState(() {
                                _dropOffLocationController.text = "";
                              });
                            },
                            child: const Padding(
                              padding: EdgeInsets.only(right: 3.0, bottom: 2),
                              child: Icon(Icons.close),
                            ),
                          )
                              : null,
                          prefixIconColor: appGray,
                          prefixIconConstraints: const BoxConstraints(
                              minWidth: 20,
                              minHeight: 20,
                              maxHeight: 20,
                              maxWidth: 20),
                          contentPadding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 13),
                          hintText: "${AppLocalizations
                              .of(context)
                              ?.selectDropOffLocation}",
                          hintStyle: Theme
                              .of(context)
                              .textTheme
                              .labelMedium
                              ?.copyWith(
                              color: appGray,
                              fontSize: 14,
                              fontWeight: FontWeight.normal),
                          enabledBorder: const UnderlineInputBorder(
                            borderSide: BorderSide(color: appGrayLight),
                          ),
                          focusedBorder: const UnderlineInputBorder(
                            borderSide: BorderSide(color: appBlack),
                          ),
                        ),
                      ),
                    )
                  ],
                ),
                // Positioned.fill(
                //     child: Align(
                //   alignment: AlignmentDirectional.centerEnd,
                //   child: Container(
                //     height: 34,
                //     width: 34,
                //     margin: const EdgeInsets.only(bottom: 28),
                //     alignment: AlignmentDirectional.centerEnd,
                //     padding: const EdgeInsets.all(4),
                //     decoration: const BoxDecoration(
                //         shape: BoxShape.circle, color: appSlate),
                //     child: RotatedBox(
                //         quarterTurns: 1,
                //         child: SvgPicture.asset(
                //           Assets.iconsTwoWayArrows,
                //           width: 24,
                //           height: 24,
                //         )),
                //   ),
                // ))
              ],
            ),
            widget.dateModeOnly ? 0.height : 25.height,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                    flex: 1,
                    child: InkWell(
                      onTap: () =>
                          context.showMyModelBottomSheet(
                              bottomSheet: DateTimeSelectionSheet(
                                  start: startDate,
                                  end: endDate,
                                  activeModes: widget.activeModes,
                                  onDateTimePick: (start, end, days) {
                                    if (!widget.dateModeOnly) {
                                      viewModel
                                        .setStartEndDates(start, end);
                                    }
                                    setState(() {
                                      startDate = start;
                                      endDate = end;
                                      _selectedDays = days;
                                    });
                                  }),
                              dismissible: true),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            "${AppLocalizations
                                .of(context)
                                ?.pickupDate}",
                            style: Theme
                                .of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(fontSize: 12, color: appGray),
                          ),
                          2.height,
                          Text(
                            startDate.toMonthNameDayNameDate(),
                            style: Theme
                                .of(context)
                                .textTheme
                                .headlineSmall
                                ?.copyWith(
                                fontSize: 16, fontWeight: FontWeight.w600),
                          ),
                          Text(
                            startDate.to12HoursTime(),
                            style: Theme
                                .of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(fontSize: 14, color: appBlack),
                          ),
                        ],
                      ),
                    )),
                Flexible(
                    flex: 1,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          _selectedDays > 1
                              ? "$_selectedDays ${AppLocalizations
                              .of(context)
                              ?.days}"
                              : "$_selectedDays ${AppLocalizations
                              .of(context)
                              ?.day}",
                          style: Theme
                              .of(context)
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
                      onTap: () =>
                          context.showMyModelBottomSheet(
                              bottomSheet: DateTimeSelectionSheet(
                                  start: startDate,
                                  end: endDate,
                                  activeModes: widget.activeModes,
                                  onDateTimePick: (start, end, days) {
                                    if (!widget.dateModeOnly) {
                                      viewModel
                                        .setStartEndDates(start, end);
                                    }
                                    setState(() {
                                      startDate = start;
                                      endDate = end;
                                      _selectedDays = days;
                                    });
                                  }),
                              dismissible: true),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            "${AppLocalizations
                                .of(context)
                                ?.dropOffDate}",
                            style: Theme
                                .of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(fontSize: 12, color: appGray),
                          ),
                          2.height,
                          Text(
                            endDate.toMonthNameDayNameDate(),
                            style: Theme
                                .of(context)
                                .textTheme
                                .headlineSmall
                                ?.copyWith(
                                fontSize: 16, fontWeight: FontWeight.w600),
                          ),
                          Text(
                            endDate.to12HoursTime(),
                            style: Theme
                                .of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(fontSize: 14, color: appBlack),
                          ),
                        ],
                      ),
                    )),
              ],
            ),
            15.height,
            AppFilledButton(
                onPressed: () {
                  Navigator.of(context).pop();
                  widget.onSearchClick(startDate, endDate);
                },
                child: Text(
                  widget.dateModeOnly ? "${AppLocalizations
                      .of(context)
                      ?.apply}" : "${AppLocalizations
                      .of(context)
                      ?.search}",
                  style: Theme
                      .of(context)
                      .textTheme
                      .labelLarge
                      ?.copyWith(color: appWhite, fontWeight: FontWeight.w600),
                )),
            5.height,
          ],
        ),
      ),
    );
  }
}
