import 'package:autorent_place_picker/l10n/picker_localizations.dart';
import 'package:autorent_place_picker/lib.dart';
import 'package:autorent_place_picker/src/models/pick_result.dart';
import 'package:autorent_place_picker/src/res/colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import 'app_base_place_picker.dart';

class AppPlacePicker extends StatelessWidget {
  final String apiKey;
  final String title;
  final String searchIconRes;
  final String layersIconRes;
  final String locationIconRes;
  final String myLocationIconRes;
  final List<String> operationalCountryCodes;
  final Function(SelfLocation location) onPlacedPicked;

  const AppPlacePicker(
      {super.key,
      this.title = "Select Location",
      required this.searchIconRes,
      required this.layersIconRes,
      required this.locationIconRes,
      required this.myLocationIconRes,
      required this.onPlacedPicked,
      this.operationalCountryCodes = const [],
      required this.apiKey});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appWhite,
      body: Column(
        mainAxisSize: MainAxisSize.max,
        children: [
          const SizedBox(
            height: 45,
          ),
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
              "${PickerLocalizations.of(context)?.selectLocation}",
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: Colors.black,
                  fontSize: 18,
                  fontWeight: FontWeight.w600),
            ),
          ),
          Expanded(
            child: AppBasePlacePicker(
                apiKey: apiKey,
                initialPosition: const LatLng(0, 0),
                useCurrentLocation: true,
                automaticallyImplyAppBarLeading: false,
                selectInitialPosition: true,
                selectedPlaceWidgetBuilder: (ctx, result, state, bool) {
                  String countryCode =
                      result?.addressComponents?.last.shortName ?? "";
                  if (state != SearchingState.Searching &&
                      !isInOperationCountry(
                          operationalCountryCodes, countryCode)) {
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      showDialog(
                          context: context,
                          barrierDismissible: true,
                          useSafeArea: true,
                          builder: (ctx) => CupertinoAlertDialog(
                                title: new Text(
                                  "${PickerLocalizations.of(context)?.serviceUnavailableInArea}",
                                  style: Theme.of(context)
                                      .textTheme
                                      .labelLarge
                                      ?.copyWith(fontWeight: FontWeight.bold),
                                ),
                                content: new Text(
                                  "${PickerLocalizations.of(context)?.serviceUnavailableMsg}",
                                  style: Theme.of(context).textTheme.labelSmall,
                                ),
                                actions: <Widget>[
                                  CupertinoDialogAction(
                                    onPressed: () =>
                                        Navigator.of(context).pop(),
                                    isDefaultAction: true,
                                    child: Text(
                                      "${PickerLocalizations.of(context)?.ok}",
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelLarge,
                                    ),
                                  ),
                                ],
                              ));
                    });
                    return SizedBox.shrink();
                  }
                  return Stack(
                    children: [
                      Positioned(
                          bottom: 26,
                          left: 12,
                          right: 12,
                          child: state == SearchingState.Searching
                              ? _buildLoadingIndicator(context)
                              : _buildSelectedPlaceWidget(
                                  context, result, onPlacedPicked)),
                    ],
                  );
                },
                autocompleteRadius: 8,
                hintText: "${PickerLocalizations.of(context)?.searchLocHere}",
                searchIcon: searchIconRes,
                layersIconRes: layersIconRes,
                myLocationIconRes: myLocationIconRes,
                locationIconRes: locationIconRes,
                onPlacePicked: (result) {
                  debugPrint(result.formattedAddress);
                  onPlacedPicked(result.toSelfLocation());
                  // Navigator.of(context).pop();
                }),
          ),
        ],
      ),
    );
  }

  Widget _buildLoadingIndicator(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: appWhite,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: appGray.withValues(alpha: 0.2),
            spreadRadius: 0.2,
          )
        ],
      ),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              height: 4,
            ),
            SizedBox(
              width: 26,
              height: 26,
              child: CircularProgressIndicator(
                color: appBlue,
                strokeWidth: 2,
              ),
            ),
            SizedBox(
              height: 6,
            ),
            Text(
              "${PickerLocalizations.of(context)?.searchingLocation}",
              style: TextStyle(
                color: appBlack,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(
              height: 8,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSelectedPlaceWidget(BuildContext context, PickResult? result,
      Function(SelfLocation location) onPlacedPicked) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: appWhite,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: appGray.withValues(alpha: 0.2),
            spreadRadius: 0.2,
          )
        ],
      ),
      child: Column(
        children: [
          SizedBox(
            height: 4,
          ),
          Text(
            "${PickerLocalizations.of(context)?.locationSelected}",
            style: Theme.of(context)
                .textTheme
                .headlineSmall
                ?.copyWith(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(
            height: 8,
          ),
          Text(
            "${result?.formattedAddress}",
            style: Theme.of(context).textTheme.labelMedium,
            textAlign: TextAlign.center,
          ),
          SizedBox(
            height: 16,
          ),
          Container(
            width: double.infinity,
            height: 40.0,
            decoration: BoxDecoration(
                borderRadius: const BorderRadius.all(Radius.circular(6)),
                color: appBlue,
                boxShadow: [
                  BoxShadow(
                    color: (Colors.grey[500])!,
                    offset: const Offset(0.0, 1.5),
                    blurRadius: 1.5,
                  ),
                ]),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                  onTap: () {
                    if (result != null) {
                      onPlacedPicked(result.toSelfLocation());
                      Navigator.of(context).pop();
                    }
                    //
                  },
                  child: Center(
                    child: Text(
                      "${PickerLocalizations.of(context)?.confirmLocation}",
                      style: Theme.of(context)
                          .textTheme
                          .labelMedium
                          ?.copyWith(color: appWhite),
                    ),
                  )),
            ),
          ),
          SizedBox(
            height: 8,
          ),
        ],
      ),
    );
  }

  bool isInOperationCountry(operationalCountryCodes, String countryCode) =>
      operationalCountryCodes
          .map((code) => code.toLowerCase())
          .contains(countryCode.toLowerCase());
}
