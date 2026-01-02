import 'package:autorent/app/res/colors.dart';
import 'package:autorent/ui/components/app_dropdown_input.dart';
import 'package:autorent/ui/components/app_input_field.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class ResidentialInputViews extends StatefulWidget {
  const ResidentialInputViews({super.key});

  @override
  State<ResidentialInputViews> createState() => _ResidentialInputViewsState();
}

class _ResidentialInputViewsState extends State<ResidentialInputViews> {
  late String _residentId, _country, _idExpiry;
  late String? _residentIdError, _countryError, _idExpiryError;

  @override
  void initState() {
    _residentId = "";
    _country = "";
    _idExpiry = "";

    _residentIdError = null;
    _countryError = null;
    _idExpiryError = null;

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              "Residential Information",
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
          "Residential ID Number",
          style: Theme.of(context).textTheme.labelLarge,
        ),
        4.height,
        AppInputField(
          hintText: "ID No.",
          inputType: const TextInputType.numberWithOptions(signed: true),
          inputFormats: [
            FilteringTextInputFormatter.digitsOnly,
          ],
          inputAction: TextInputAction.next,
          error: _residentIdError,
          onUpdateInput: (id) => setState(() {
            _residentId = id;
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
                    "Residence Country",
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                  4.height,
                  AppDropdownInput(
                    hint: "Select Country",
                    options: const ["UAE", "Saudi Arabia", "Oman", "Bahrain"],
                    getLabel: (d) {
                      return d;
                    },
                    error: _countryError,
                    onChanged: (country) {
                      if (country != null) {
                        _country = country;
                      }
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
                    "ID Expiry",
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                  4.height,
                  AppInputField(
                    hintText: "Expiry Date",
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
            border: Border.all(color: appGrayLight, width: 0.2)
          ),
          child: Center(child: RichText(text: TextSpan(children: [
            const WidgetSpan(child: Icon(Icons.cloud_upload_outlined, size: 20, color: appGray,), alignment: PlaceholderAlignment.middle),
            WidgetSpan(child: 5.width),
            TextSpan(text: "Upload Document", style: Theme.of(context).textTheme.labelMedium?.copyWith(color: appGray))
          ])),),
        )
      ],
    );
  }
}
