import 'package:autorent/app/res/colors.dart';
import 'package:autorent/generated/assets.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/components/MyScrollableCleanCalendar.dart';
import 'package:autorent/ui/components/app_filled_button.dart';
import 'package:autorent/ui/utils/common.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:data/lib.dart';
import 'package:domain/lib.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:scrollable_clean_calendar/controllers/clean_calendar_controller.dart';
import 'package:scrollable_clean_calendar/utils/enums.dart';

class DateTimeSelectionSheet extends StatefulWidget {
  final DateTime? start, end;
  final List<PriceMode> activeModes;
  final Function(DateTime start, DateTime end, int durationDays) onDateTimePick;

  const DateTimeSelectionSheet(
      {super.key,
      required this.onDateTimePick,
      this.start,
      this.end,
      required this.activeModes});

  @override
  State<DateTimeSelectionSheet> createState() => _DateTimeSelectionSheetState();
}

class _DateTimeSelectionSheetState extends State<DateTimeSelectionSheet> {
  int _selectedDays = 1;

  late DateTime startDate, endDate;

  late CleanCalendarController calendarController;

  onRangeSelect(DateTime minDate, DateTime? maxDate) {
    startDate = minDate.copyWith(hour: 11, minute: 0);
    endDate = maxDate?.copyWith(hour: 8, minute: 0) ??
        minDate.copyWith(hour: 8, minute: 0);
    if (maxDate != null && maxDate.isAfter(minDate)) {
      setState(() {
        _refreshDuration();
      });
      //print("selected days $_selectedDays");
    } else {
      //context.showSnack(message: "Please chose at least on day");
      setState(() {
        _selectedDays = 0;
      });
    }
  }

  void _refreshDuration() {
    var difference = endDate.difference(startDate);
    _selectedDays = difference.inDays +1;
  }

  @override
  void initState() {
    startDate = widget.start ?? DateTime.now().add(const Duration(days: 1));
    endDate = widget.end ?? DateTime.now().add(const Duration(days: 2));
    _refreshDuration();
    // print("selected days -> $_selectedDays");
    calendarController = CleanCalendarController(
      minDate: DateTime.now(),
      maxDate: DateTime.now().add(const Duration(days: 365)),
      onRangeSelected: onRangeSelect,
      onDayTapped: (date) {},
      // readOnly: true,
      onPreviousMinDateTapped: (date) {
        //print(date);
      },
      onAfterMaxDateTapped: (date) {},
      weekdayStart: DateTime.monday,
      //initialFocusDate: startDate,
      initialDateSelected: startDate,
      endDateSelected: endDate,
    );
    super.initState();
  }

  @override
  void dispose() {
    calendarController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appWhite,
      body: Column(
        children: [
          45.height,
          AppBar(
            backgroundColor: appWhite,
            surfaceTintColor: appWhite,
            leading: InkWell(
                onTap: () {
                  Navigator.of(context).pop();
                },
                customBorder: const CircleBorder(),
                child: const Icon(
                  Icons.close,
                  size: 24,
                )),
            title: Text(
              "${AppLocalizations.of(context)?.selectDateAndTime}",
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: appBlack, fontSize: 18, fontWeight: FontWeight.w600),
            ),
          ),
          Expanded(
              child: Container(
            color: appSlate,
            child: MyScrollableCleanCalendar(
              calendarController: calendarController,
              layout: Layout.BEAUTY,
              locale: PreferenceManager.getInstance()
                  .getCurrentLocale()
                  .languageCode,
              calendarCrossAxisSpacing: 0,
              daySelectedBackgroundColorBetween: appSlateBlue,
              daySelectedBackgroundColor: appBlue,
              weekdayAspectRatio: 3,
              monthBuilder: (ctx, monthText) {
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      monthText,
                      style: Theme.of(context)
                          .textTheme
                          .headlineSmall
                          ?.copyWith(
                              color: appBlack,
                              fontSize: 20,
                              fontWeight: FontWeight.w600),
                    ),
                    const Divider(
                      color: appGrayLight,
                      thickness: 0.7,
                    )
                  ],
                );
              },
              weekdayTextStyle: Theme.of(context)
                  .textTheme
                  .labelMedium
                  ?.copyWith(fontSize: 14),
              dayTextStyle: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(fontSize: 14),
              monthTextStyle: Theme.of(context)
                  .textTheme
                  .headlineSmall
                  ?.copyWith(
                      color: appBlack,
                      fontSize: 18,
                      fontWeight: FontWeight.w600),
            ),
          )),
          Material(
            elevation: 2,
            child: Container(
              decoration: BoxDecoration(
                color: appWhite,
                boxShadow: [
                  BoxShadow(
                    color: appGray.withOpacity(0.1),
                    spreadRadius: 1.3,
                    blurRadius: 6,
                    offset: const Offset(0, -3), // changes position of shadow
                  ),
                ],
              ),
              padding: const EdgeInsets.all(12),
              margin: const EdgeInsets.only(bottom: 36),
              child: Column(
                children: [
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
                                "${AppLocalizations.of(context)?.pickup}",
                                style: Theme.of(context)
                                    .textTheme
                                    .bodySmall
                                    ?.copyWith(
                                        fontSize: 12, color: appGrayDark),
                              ),
                              2.height,
                              InkWell(
                                onTap: () => showCapTimerPicker(
                                    context: context,
                                    isPickUp: true,
                                    initDateTime: startDate,
                                    onValueSelect: (time) {
                                      setState(() {
                                        startDate = time;
                                        _refreshDuration();
                                      });
                                    }),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Text(
                                      startDate.to12HoursTime(),
                                      style: Theme.of(context)
                                          .textTheme
                                          .headlineSmall
                                          ?.copyWith(
                                              fontSize: 18,
                                              fontWeight: FontWeight.w600),
                                    ),
                                    2.width,
                                    const Icon(
                                      Icons.keyboard_arrow_down_rounded,
                                      size: 20,
                                      color: appBlack,
                                    )
                                  ],
                                ),
                              ),
                            ],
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
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                "${AppLocalizations.of(context)?.dropOff}",
                                style: Theme.of(context)
                                    .textTheme
                                    .bodySmall
                                    ?.copyWith(fontSize: 12, color: appGray),
                              ),
                              2.height,
                              InkWell(
                                onTap: () => showCapTimerPicker(
                                    context: context,
                                    isPickUp: false,
                                    initDateTime: endDate,
                                    onValueSelect: (time) {
                                      setState(() {
                                        endDate = time;
                                        _refreshDuration();
                                      });
                                    }),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    Text(
                                      endDate.to12HoursTime(),
                                      style: Theme.of(context)
                                          .textTheme
                                          .headlineSmall
                                          ?.copyWith(
                                              fontSize: 18,
                                              fontWeight: FontWeight.w600),
                                    ),
                                    2.width,
                                    const Icon(
                                      Icons.keyboard_arrow_down_rounded,
                                      size: 20,
                                      color: appBlack,
                                    )
                                  ],
                                ),
                              ),
                            ],
                          )),
                    ],
                  ),
                  25.height,
                  AppFilledButton(
                      onPressed: () {
                        var currentMode =
                            getPriceModeFromDuration(_selectedDays);
                        if (_selectedDays == 0) {
                          context.showSnack(
                              message:
                                  "${AppLocalizations.of(context)?.pleaseSelectOneDay}");
                        } else if (!widget.activeModes.contains(currentMode)) {
                          context.showSnack(
                              message:
                                  "${AppLocalizations.of(context)?.range_validation_msg}");
                        } else {
                          widget.onDateTimePick(
                              startDate, endDate, _selectedDays);
                          Navigator.of(context).pop();
                        }
                      },
                      child: Text(
                        "${AppLocalizations.of(context)?.ok}",
                        style: Theme.of(context).textTheme.labelLarge?.copyWith(
                            color: appWhite, fontWeight: FontWeight.w600),
                      )),
                  5.height,
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  void showCapTimerPicker(
      {required BuildContext context,
      required DateTime initDateTime,
      required isPickUp,
      required Function(DateTime time) onValueSelect}) {
    showModalBottomSheet(
        context: context,
        backgroundColor: appWhite,
        shape: const RoundedRectangleBorder(),
        builder: (BuildContext builder) {
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AppBar(
                backgroundColor: appWhite,
                surfaceTintColor: appWhite,
                leading: InkWell(
                    onTap: () {
                      Navigator.of(context).pop();
                    },
                    customBorder: const CircleBorder(),
                    child: const Icon(
                      Icons.close,
                      size: 24,
                    )),
                title: Text(
                  "${AppLocalizations.of(context)?.select} ${isPickUp ? "${AppLocalizations.of(context)?.pickupTitle}" : "${AppLocalizations.of(context)?.dropOffTitle}"} ${AppLocalizations.of(context)?.time}",
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: appBlack,
                      fontSize: 18,
                      fontWeight: FontWeight.w600),
                ),
              ),
              SizedBox(
                width: double.infinity,
                height: 200,
                child: CupertinoDatePicker(
                  maximumDate: initDateTime.copyWith(hour: 19, minute: 0),
                  minimumDate:
                      initDateTime.copyWith(hour: isPickUp ? 11 : 8, minute: 0),
                  backgroundColor: appWhite,
                  showDayOfWeek: false,
                  dateOrder: DatePickerDateOrder.dmy,
                  mode: CupertinoDatePickerMode.time,
                  initialDateTime: initDateTime,
                  onDateTimeChanged: (value) {
                    onValueSelect(value);
                  },
                ),
              ),
              8.height,
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12.0),
                child: AppFilledButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    child: Text(
                      "${AppLocalizations.of(context)?.done}",
                      style: Theme.of(context).textTheme.labelLarge?.copyWith(
                          color: appWhite, fontWeight: FontWeight.w600),
                    )),
              ),
              45.height,
            ],
          );
        });
  }

  PriceMode? getPriceModeFromDuration(int selectedDays) {
    if (selectedDays >= 1 && selectedDays < 7) {
      return PriceMode.DAILY;
    } else if (selectedDays >= 7 && selectedDays < 30) {
      return PriceMode.WEEKLY;
    } else if (selectedDays >= 30) {
      return PriceMode.MONTHLY;
    } else
      return null;
  }
}
