import 'package:autorent/app/res/colors.dart';
import 'package:autorent/generated/assets.dart';
import 'package:autorent/ui/components/app_input_field.dart';
import 'package:autorent/ui/sheets/date/app_date_picker.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

class VisitorInputViews extends StatefulWidget {
  const VisitorInputViews({super.key});

  @override
  State<VisitorInputViews> createState() => _VisitorInputViewsState();
}

class _VisitorInputViewsState extends State<VisitorInputViews> {
  late TextEditingController _countryController, _passportExpiryController;
  late String _visitorPassport, _country, _idExpiry;
  late String? _visitorPassportError, _countryError, _idExpiryError;

  @override
  void initState() {
    _countryController = TextEditingController();
    _passportExpiryController = TextEditingController();
    _visitorPassport = "";
    _country = "";
    _idExpiry = "";

    _visitorPassportError = null;
    _countryError = null;
    _idExpiryError = null;

    super.initState();
  }

  @override
  void dispose() {
    _countryController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              "Visitor Information",
              style: Theme.of(context)
                  .textTheme
                  .headlineMedium
                  ?.copyWith(fontSize: 18, fontWeight: FontWeight.w700),
            ),
            12.width,
            const Expanded(
                child: Divider(
              thickness: 0.7,
              color: appGrayLight,
            ))
          ],
        ),
        12.height,
        Text(
          "visitor Passport Number",
          style: Theme.of(context).textTheme.labelLarge,
        ),
        4.height,
        AppInputField(
          hintText: "Passport No.",
          inputType: const TextInputType.numberWithOptions(signed: true),
          inputFormats: [
            FilteringTextInputFormatter.digitsOnly,
          ],
          inputAction: TextInputAction.next,
          error: _visitorPassportError,
          onUpdateInput: (id) => setState(() {
            _visitorPassport = id;
          }),
        ),
        6.height,
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Passport Country",
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                  4.height,
                  AppInputField(
                    hintText: "Select Country",
                    inputType: TextInputType.none,
                    inputAction: TextInputAction.next,
                    error: _countryError,
                    postfixIcon: Assets.iconsArrowDropdown,
                    readOnly: true,
                    controller: _countryController,
                    onClick: () {
                      showCountryPicker(
                          context: context,
                          countryListTheme: const CountryListThemeData(
                              padding: EdgeInsets.symmetric(
                                  vertical: 24, horizontal: 12),
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(24),
                                topRight: Radius.circular(24),
                              )),
                          useSafeArea: true,
                          showPhoneCode: false,
                          showSearch: false,
                          onSelect: (country) {
                            setState(() {
                              _countryController.text = country.name;
                            });
                          });
                    },
                  ),
                ],
              ),
            ),
            12.width,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Passport Expiry",
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                  4.height,
                  AppInputField(
                    hintText: "Expiry Date",
                    readOnly: true,
                    controller: _passportExpiryController,
                    onClick: () => context.showMyModelBottomSheet(
                      bottomSheet: AppDatePicker(onDateTimeChange: (date) {
                        setState(() {
                          _idExpiry = DateFormat("dd/MM/yy").format(date);
                          _passportExpiryController.text = _idExpiry;
                        });
                      }),
                      useSafeArea: true,
                    ),
                    inputType:
                        const TextInputType.numberWithOptions(signed: true),
                    inputAction: TextInputAction.next,
                    error: _idExpiryError,
                    onUpdateInput: (expiry) {
                      _idExpiry = expiry;
                    },
                  ),
                ],
              ),
            )
          ],
        ),
        8.height,
        Container(
          width: double.infinity,
          height: 80,
          decoration: BoxDecoration(
              color: appSlate,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: appGrayLight, width: 0.2)),
          child: Center(
            child: RichText(
                text: TextSpan(children: [
              const WidgetSpan(
                  child: Icon(
                    Icons.cloud_upload_outlined,
                    size: 20,
                    color: appGray,
                  ),
                  alignment: PlaceholderAlignment.middle),
              WidgetSpan(child: 5.width),
              TextSpan(
                  text: "Upload Passport Document",
                  style: Theme.of(context)
                      .textTheme
                      .labelMedium
                      ?.copyWith(color: appGray))
            ])),
          ),
        )
      ],
    );
  }
}
