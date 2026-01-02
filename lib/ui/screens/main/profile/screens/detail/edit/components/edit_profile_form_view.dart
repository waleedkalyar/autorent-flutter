import 'package:autorent/app/res/colors.dart';
import 'package:autorent/generated/assets.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/components/app_checkbox.dart';
import 'package:autorent/ui/components/app_filled_button.dart';
import 'package:autorent/ui/components/app_input_field.dart';
import 'package:autorent/ui/components/waiting_dialog.dart';
import 'package:autorent/ui/screens/main/profile/screens/detail/vm/profile_detail_view_model.dart';
import 'package:autorent/ui/sheets/date/app_date_picker.dart';
import 'package:autorent/ui/utils/common.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:autorent/ui/utils/file_extensions.dart';
import 'package:country_picker/country_picker.dart';
import 'package:domain/lib.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class EditProfileFormView extends StatefulWidget {
  const EditProfileFormView({super.key});

  @override
  State<EditProfileFormView> createState() => _EditProfileFormViewState();
}

class _EditProfileFormViewState extends State<EditProfileFormView>
    with SingleTickerProviderStateMixin {
  late ProfileDetailViewModel profileDetailViewModel;

  late TextEditingController _userCountryController,
      _passportCountryController,
      _passportExpiryController,
      _residentIdCountryController,
      _residentIdExpiryController,
      _licenceCountryController,
      _licenceExpiryController;
  late TabController _tabController;

  late String _state,
      _city,
      _postalCode,
      _licenceNumber,
      _passportNumber,
      _residentId,
      _residentIdFrontUrl,
      _residentIdBackUrl,
      _passportUrl,
      _licenceFrontUrl,
      _licenceBackUrl;

  late String? _userCountryError,
      _passportCountryError,
      _residentCountryError,
      _licenceCountryError,
      _stateError,
      _cityError,
      _postalCodeError,
      _passportNumberError,
      _passportExpiryError,
      _residentIdError,
      _residentExpiryError,
      _licenceNumberError,
      _licenceExpiryError;

  late bool _validLicence,
      _validPassport,
      _validCreditCard,
      _validAge,
      _needNewsLetter,
      _acceptTerms;

  @override
  void initState() {
    profileDetailViewModel =
        Provider.of<ProfileDetailViewModel>(context, listen: false);

    UserModel user = profileDetailViewModel.getUserInfo();

    _userCountryController = TextEditingController();
    _userCountryController.text = user.country ?? "";

    _licenceCountryController = TextEditingController();
    _licenceCountryController.text = user.licensePlace ?? "";

    _passportCountryController = TextEditingController();
    _passportCountryController.text = user.passportPlace ?? "";

    _passportExpiryController = TextEditingController();
    _passportExpiryController.text = user.passportExpiry ?? "";

    _residentIdCountryController = TextEditingController();
    _residentIdCountryController.text = user.residentPlace ?? "";

    _residentIdExpiryController = TextEditingController();
    _residentIdExpiryController.text = user.residentExpiry ?? "";

    _licenceExpiryController = TextEditingController();
    _licenceExpiryController.text = user.licenseExpiry ?? "";

    _tabController = TabController(length: 2, vsync: this);

    _state = user.state ?? "";
    _city = user.city ?? "";
    _postalCode = user.postalCode ?? "";
    _licenceNumber = user.licenseNumber ?? "";
    _passportNumber = user.passportNumber ?? "";
    _residentId = user.emiratesId ?? "";

    _passportUrl = user.passport?.path ?? "";
    _licenceFrontUrl = user.licenseFront?.path ?? "";
    _licenceBackUrl = user.licenseBack?.path ?? "";

    _residentIdFrontUrl = user.residentFront?.path ?? "";
    _residentIdBackUrl = user.residentBack?.path ?? "";

    _userCountryError = null;
    _stateError = null;
    _cityError = null;
    _postalCodeError = null;
    _passportNumberError = null;
    _passportCountryError = null;
    _passportExpiryError = null;
    _residentIdError = null;
    _residentCountryError = null;
    _residentExpiryError = null;
    _licenceNumberError = null;
    _licenceExpiryError = null;
    _licenceCountryError = null;

    _validLicence = true;
    _validPassport = true;
    _validCreditCard = false;
    _validAge = true;
    _needNewsLetter = false;
    _acceptTerms = true;

    if (user.emiratesId?.isNotEmpty == true) {
      _tabController.index = 1;
    }

    //todo: if edit mode assign values here from modal

    super.initState();
  }

  @override
  void didChangeDependencies() {
    profileDetailViewModel =
        Provider.of<ProfileDetailViewModel>(context, listen: false);
    super.didChangeDependencies();
  }

  @override
  void dispose() {
    _tabController.dispose();
    _userCountryController.dispose();
    _passportCountryController.dispose();
    _passportExpiryController.dispose();
    _licenceExpiryController.dispose();
    _licenceCountryController.dispose();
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
              "${AppLocalizations.of(context)?.localInformation}",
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
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "${AppLocalizations.of(context)?.country_cap}",
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                  4.height,
                  AppInputField(
                    hintText: "${AppLocalizations.of(context)?.selectCountry}",
                    inputType: TextInputType.none,
                    inputAction: TextInputAction.next,
                    error: _userCountryError,
                    postfixIcon: Assets.iconsArrowDropdown,
                    readOnly: true,
                    controller: _userCountryController,
                    onClick: () {
                      showCountryPicker(
                          context: context,
                          countryListTheme: CountryListThemeData(
                              inputDecoration: InputDecoration(
                                label: null,
                                alignLabelWithHint: true,
                                fillColor: appSlate,
                                focusColor: appSlate,
                                filled: true,
                                hintText:
                                    "${AppLocalizations.of(context)?.searchCountry}",
                                hintStyle: Theme.of(context)
                                    .primaryTextTheme
                                    .titleSmall
                                    ?.copyWith(
                                        color: appGray,
                                        fontWeight: FontWeight.normal),
                                prefixIcon: Padding(
                                  padding: 12.horizontalPadding,
                                  child: SvgPicture.asset(
                                    Assets.iconsIcSearch,
                                    colorFilter: const ColorFilter.mode(
                                        appGray, BlendMode.srcIn),
                                    width: 28,
                                    height: 24,
                                    fit: BoxFit.fill,
                                  ),
                                ),
                                prefixIconConstraints: const BoxConstraints(
                                    maxWidth: 52,
                                    maxHeight: 36,
                                    minWidth: 20,
                                    minHeight: 20),
                                border: const OutlineInputBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(8)),
                                  borderSide:
                                      BorderSide(color: appSlate, width: 0.5),
                                ),
                                focusedBorder: const OutlineInputBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(8)),
                                  borderSide:
                                      BorderSide(color: appSlate, width: 0.5),
                                ),
                                enabledBorder: const OutlineInputBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(8)),
                                  borderSide:
                                      BorderSide(color: appSlate, width: 0.5),
                                ),
                                disabledBorder: const OutlineInputBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(8)),
                                  borderSide:
                                      BorderSide(color: appSlate, width: 0.5),
                                ),
                              ),
                              padding: const EdgeInsets.symmetric(
                                  vertical: 24, horizontal: 12),
                              borderRadius: const BorderRadius.only(
                                topLeft: Radius.circular(24),
                                topRight: Radius.circular(24),
                              )),
                          useSafeArea: true,
                          showPhoneCode: false,
                          showSearch: true,
                          onSelect: (country) {
                            setState(() {
                              _userCountryController.text = country.name;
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
                    "${AppLocalizations.of(context)?.state}",
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                  4.height,
                  AppInputField(
                    hintText: "${AppLocalizations.of(context)?.state}",
                    initialValue: _state,
                    inputType: TextInputType.text,
                    inputAction: TextInputAction.next,
                    error: _stateError,
                    onUpdateInput: (state) => setState(() {
                      _state = state;
                    }),
                  ),
                ],
              ),
            )
          ],
        ),
        6.height,
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "${AppLocalizations.of(context)?.city}",
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                  4.height,
                  AppInputField(
                    hintText: "${AppLocalizations.of(context)?.city}",
                    initialValue: _city,
                    inputType: TextInputType.name,
                    inputAction: TextInputAction.next,
                    error: _cityError,
                    onUpdateInput: (city) {
                      _city = city;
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
                    "${AppLocalizations.of(context)?.postalCode}",
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                  4.height,
                  AppInputField(
                    hintText: "${AppLocalizations.of(context)?.postalCode}",
                    initialValue: _postalCode,
                    inputType:
                        const TextInputType.numberWithOptions(signed: true),
                    inputAction: TextInputAction.next,
                    error: _postalCodeError,
                    onUpdateInput: (postalCode) {
                      _postalCode = postalCode;
                    },
                  ),
                ],
              ),
            )
          ],
        ),
        12.height,
        Text(
          "${AppLocalizations.of(context)?.visaType}",
          style: Theme.of(context).textTheme.labelLarge,
        ),
        4.height,
        Container(
          height: 38,
          decoration: BoxDecoration(
              color: appSlate, borderRadius: BorderRadius.circular(8)),
          child: TabBar(
              overlayColor: WidgetStateProperty.all(Colors.transparent),
              dividerHeight: 0,
              controller: _tabController,
              labelStyle: Theme.of(context)
                  .textTheme
                  .labelLarge
                  ?.copyWith(fontWeight: FontWeight.w500),
              indicatorSize: TabBarIndicatorSize.tab,
              indicatorColor: appBlack,
              labelColor: appWhite,
              unselectedLabelColor: appBlack,
              splashBorderRadius: BorderRadius.circular(8),
              indicator: BoxDecoration(
                  color: appBlue, borderRadius: BorderRadius.circular(8)),
              onTap: (index) {
                setState(() {});
              },
              tabs: [
                Tab(
                  text: "${AppLocalizations.of(context)?.visitVisa}",
                ),
                Tab(
                  text: "${AppLocalizations.of(context)?.residentialVisa}",
                ),
              ]),
        ),
        24.height,
        _tabController.index == 1
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      Text(
                        "${AppLocalizations.of(context)?.residentialInformation}",
                        style: Theme.of(context)
                            .textTheme
                            .headlineMedium
                            ?.copyWith(
                                fontSize: 18, fontWeight: FontWeight.w700),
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
                    "${AppLocalizations.of(context)?.residentialIdNumber}",
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                  4.height,
                  AppInputField(
                    hintText: "${AppLocalizations.of(context)?.idNo}",
                    initialValue: _residentId,
                    inputType: TextInputType.text,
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
                              "${AppLocalizations.of(context)?.residentialCountry}",
                              style: Theme.of(context).textTheme.labelLarge,
                            ),
                            4.height,
                            AppInputField(
                              hintText:
                                  "${AppLocalizations.of(context)?.selectCountry}",
                              inputType: TextInputType.none,
                              inputAction: TextInputAction.next,
                              error: _residentCountryError,
                              postfixIcon: Assets.iconsArrowDropdown,
                              readOnly: true,
                              controller: _residentIdCountryController,
                              onClick: () {
                                showCountryPicker(
                                    context: context,
                                    countryListTheme: CountryListThemeData(
                                        inputDecoration: InputDecoration(
                                          label: null,
                                          alignLabelWithHint: true,
                                          fillColor: appSlate,
                                          focusColor: appSlate,
                                          filled: true,
                                          hintText:
                                              "${AppLocalizations.of(context)?.searchCountry}",
                                          hintStyle: Theme.of(context)
                                              .primaryTextTheme
                                              .titleSmall
                                              ?.copyWith(
                                                  color: appGray,
                                                  fontWeight:
                                                      FontWeight.normal),
                                          prefixIcon: Padding(
                                            padding: 12.horizontalPadding,
                                            child: SvgPicture.asset(
                                              Assets.iconsIcSearch,
                                              colorFilter:
                                                  const ColorFilter.mode(
                                                      appGray, BlendMode.srcIn),
                                              width: 28,
                                              height: 24,
                                              fit: BoxFit.fill,
                                            ),
                                          ),
                                          prefixIconConstraints:
                                              const BoxConstraints(
                                                  maxWidth: 52,
                                                  maxHeight: 36,
                                                  minWidth: 20,
                                                  minHeight: 20),
                                          border: const OutlineInputBorder(
                                            borderRadius: BorderRadius.all(
                                                Radius.circular(8)),
                                            borderSide: BorderSide(
                                                color: appSlate, width: 0.5),
                                          ),
                                          focusedBorder:
                                              const OutlineInputBorder(
                                            borderRadius: BorderRadius.all(
                                                Radius.circular(8)),
                                            borderSide: BorderSide(
                                                color: appSlate, width: 0.5),
                                          ),
                                          enabledBorder:
                                              const OutlineInputBorder(
                                            borderRadius: BorderRadius.all(
                                                Radius.circular(8)),
                                            borderSide: BorderSide(
                                                color: appSlate, width: 0.5),
                                          ),
                                          disabledBorder:
                                              const OutlineInputBorder(
                                            borderRadius: BorderRadius.all(
                                                Radius.circular(8)),
                                            borderSide: BorderSide(
                                                color: appSlate, width: 0.5),
                                          ),
                                        ),
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 24, horizontal: 12),
                                        borderRadius: const BorderRadius.only(
                                          topLeft: Radius.circular(24),
                                          topRight: Radius.circular(24),
                                        )),
                                    useSafeArea: true,
                                    showPhoneCode: false,
                                    showSearch: true,
                                    onSelect: (country) {
                                      setState(() {
                                        _residentIdCountryController.text =
                                            country.name;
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
                              "${AppLocalizations.of(context)?.residentialExpiry}",
                              style: Theme.of(context).textTheme.labelLarge,
                            ),
                            4.height,
                            AppInputField(
                              hintText:
                                  "${AppLocalizations.of(context)?.expiryDate}",
                              readOnly: true,
                              controller: _residentIdExpiryController,
                              onClick: () => context.showMyModelBottomSheet(
                                bottomSheet:
                                    AppDatePicker(onDateTimeChange: (date) {
                                  setState(() {
                                    _residentIdExpiryController.text =
                                        DateFormat("yyyy-MM-dd").format(date);
                                  });
                                }),
                                useSafeArea: true,
                              ),
                              inputType: const TextInputType.numberWithOptions(
                                  signed: true),
                              inputAction: TextInputAction.next,
                              error: _residentExpiryError,
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                  8.height,
                  Text(
                    "${AppLocalizations.of(context)?.residentialIdDocument}",
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                  4.height,
                  Row(
                    children: [
                      Expanded(
                        child: InkWell(
                          onTap: () {
                            context.showFileOrImagePicker((path) {
                              setState(() {
                                _residentIdFrontUrl = path;
                              });
                            });
                          },
                          child: Container(
                            width: double.infinity,
                            height: 65,
                            decoration: BoxDecoration(
                                color: appSlate,
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                    color: appGrayLight, width: 0.2)),
                            child: _residentIdFrontUrl.isEmpty
                                ? Center(
                                    child: RichText(
                                        overflow: TextOverflow.ellipsis,
                                        maxLines: 1,
                                        softWrap: false,
                                        text: TextSpan(children: [
                                          const WidgetSpan(
                                              child: Icon(
                                                Icons.cloud_upload_outlined,
                                                size: 20,
                                                color: appGray,
                                              ),
                                              alignment:
                                                  PlaceholderAlignment.middle),
                                          WidgetSpan(child: 5.width),
                                          TextSpan(
                                              text:
                                                  "${AppLocalizations.of(context)?.uploadIdFront}",
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .labelMedium
                                                  ?.copyWith(color: appGray))
                                        ])),
                                  )
                                : Padding(
                                    padding: const EdgeInsets.all(12.0),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.max,
                                      children: [
                                        Image.asset(
                                          _residentIdFrontUrl
                                              .split("/")
                                              .last
                                              .split(".")
                                              .last
                                              .extensionToIconImage(),
                                          width: 38,
                                          height: 38,
                                        ),
                                        12.width,
                                        Expanded(
                                          child: Column(
                                            mainAxisSize: MainAxisSize.min,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                "${AppLocalizations.of(context)?.idFront}",
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .labelLarge,
                                              ),
                                              Text(
                                                _residentIdFrontUrl
                                                    .split("/")
                                                    .last,
                                                overflow: TextOverflow.ellipsis,
                                                maxLines: 1,
                                                softWrap: false,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .labelSmall,
                                              ),
                                            ],
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                          ),
                        ),
                      ),
                      12.width,
                      Expanded(
                        child: InkWell(
                          onTap: () {
                            context.showFileOrImagePicker((path) {
                              setState(() {
                                _residentIdBackUrl = path;
                              });
                            });
                          },
                          child: Container(
                            width: double.infinity,
                            height: 65,
                            decoration: BoxDecoration(
                                color: appSlate,
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                    color: appGrayLight, width: 0.2)),
                            child: _residentIdBackUrl.isEmpty
                                ? Center(
                                    child: RichText(
                                        overflow: TextOverflow.ellipsis,
                                        maxLines: 1,
                                        softWrap: false,
                                        text: TextSpan(children: [
                                          const WidgetSpan(
                                              child: Icon(
                                                Icons.cloud_upload_outlined,
                                                size: 20,
                                                color: appGray,
                                              ),
                                              alignment:
                                                  PlaceholderAlignment.middle),
                                          WidgetSpan(child: 5.width),
                                          TextSpan(
                                              text:
                                                  "${AppLocalizations.of(context)?.uploadIdBack}",
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .labelMedium
                                                  ?.copyWith(color: appGray))
                                        ])),
                                  )
                                : Padding(
                                    padding: const EdgeInsets.all(12.0),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.max,
                                      children: [
                                        Image.asset(
                                          _residentIdBackUrl
                                              .split("/")
                                              .last
                                              .split(".")
                                              .last
                                              .extensionToIconImage(),
                                          width: 38,
                                          height: 38,
                                        ),
                                        12.width,
                                        Expanded(
                                          child: Column(
                                            mainAxisSize: MainAxisSize.min,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                "${AppLocalizations.of(context)?.idBack}",
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .labelLarge,
                                              ),
                                              Text(
                                                _residentIdBackUrl
                                                    .split("/")
                                                    .last,
                                                overflow: TextOverflow.ellipsis,
                                                maxLines: 1,
                                                softWrap: false,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .labelSmall,
                                              ),
                                            ],
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  15.height,
                ],
              )
            : 0.height,
        Row(
          children: [
            Text(
              "${AppLocalizations.of(context)?.passportInformation}",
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
          "${AppLocalizations.of(context)?.passportNumber}",
          style: Theme.of(context).textTheme.labelLarge,
        ),
        4.height,
        AppInputField(
          hintText: "${AppLocalizations.of(context)?.passportNo}",
          initialValue: _passportNumber,
          inputType: TextInputType.name,
          inputAction: TextInputAction.next,
          error: _passportNumberError,
          onUpdateInput: (id) => setState(() {
            _passportNumber = id;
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
                    "${AppLocalizations.of(context)?.passportCountry}",
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                  4.height,
                  AppInputField(
                    hintText: "${AppLocalizations.of(context)?.selectCountry}",
                    inputType: TextInputType.none,
                    inputAction: TextInputAction.next,
                    error: _passportCountryError,
                    postfixIcon: Assets.iconsArrowDropdown,
                    readOnly: true,
                    controller: _passportCountryController,
                    onClick: () {
                      showCountryPicker(
                          context: context,
                          countryListTheme: CountryListThemeData(
                              inputDecoration: InputDecoration(
                                label: null,
                                alignLabelWithHint: true,
                                fillColor: appSlate,
                                focusColor: appSlate,
                                filled: true,
                                hintText:
                                    "${AppLocalizations.of(context)?.searchCountry}",
                                hintStyle: Theme.of(context)
                                    .primaryTextTheme
                                    .titleSmall
                                    ?.copyWith(
                                        color: appGray,
                                        fontWeight: FontWeight.normal),
                                prefixIcon: Padding(
                                  padding: 12.horizontalPadding,
                                  child: SvgPicture.asset(
                                    Assets.iconsIcSearch,
                                    colorFilter: const ColorFilter.mode(
                                        appGray, BlendMode.srcIn),
                                    width: 28,
                                    height: 24,
                                    fit: BoxFit.fill,
                                  ),
                                ),
                                prefixIconConstraints: const BoxConstraints(
                                    maxWidth: 52,
                                    maxHeight: 36,
                                    minWidth: 20,
                                    minHeight: 20),
                                border: const OutlineInputBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(8)),
                                  borderSide:
                                      BorderSide(color: appSlate, width: 0.5),
                                ),
                                focusedBorder: const OutlineInputBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(8)),
                                  borderSide:
                                      BorderSide(color: appSlate, width: 0.5),
                                ),
                                enabledBorder: const OutlineInputBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(8)),
                                  borderSide:
                                      BorderSide(color: appSlate, width: 0.5),
                                ),
                                disabledBorder: const OutlineInputBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(8)),
                                  borderSide:
                                      BorderSide(color: appSlate, width: 0.5),
                                ),
                              ),
                              padding: const EdgeInsets.symmetric(
                                  vertical: 24, horizontal: 12),
                              borderRadius: const BorderRadius.only(
                                topLeft: Radius.circular(24),
                                topRight: Radius.circular(24),
                              )),
                          useSafeArea: true,
                          showPhoneCode: false,
                          showSearch: true,
                          onSelect: (country) {
                            setState(() {
                              _passportCountryController.text = country.name;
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
                    "${AppLocalizations.of(context)?.passportExpiry}",
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                  4.height,
                  AppInputField(
                    hintText: "${AppLocalizations.of(context)?.expiryDate}",
                    readOnly: true,
                    controller: _passportExpiryController,
                    onClick: () => context.showMyModelBottomSheet(
                      bottomSheet: AppDatePicker(onDateTimeChange: (date) {
                        setState(() {
                          _passportExpiryController.text =
                              DateFormat("yyyy-MM-dd").format(date);
                        });
                      }),
                      useSafeArea: true,
                    ),
                    inputType:
                        const TextInputType.numberWithOptions(signed: true),
                    inputAction: TextInputAction.next,
                    error: _passportExpiryError,
                  ),
                ],
              ),
            )
          ],
        ),
        8.height,
        Text(
          "${AppLocalizations.of(context)?.passportDocument}",
          style: Theme.of(context).textTheme.labelLarge,
        ),
        4.height,
        InkWell(
          onTap: () {
            context.showFileOrImagePicker((path) {
              //print("file path is -> $path");
              setState(() {
                _passportUrl = path;
              });
            });
          },
          child: Container(
            width: double.infinity,
            height: 65,
            decoration: BoxDecoration(
                color: appSlate,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: appGrayLight, width: 0.2)),
            child: _passportUrl.isEmpty
                ? Center(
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
                          text:
                              "${AppLocalizations.of(context)?.uploadPassportDoc}",
                          style: Theme.of(context)
                              .textTheme
                              .labelMedium
                              ?.copyWith(color: appGray))
                    ])),
                  )
                : Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Row(
                      children: [
                        Image.asset(
                          _passportUrl
                              .split("/")
                              .last
                              .split(".")
                              .last
                              .extensionToIconImage(),
                          width: 38,
                          height: 38,
                        ),
                        12.width,
                        Expanded(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "${AppLocalizations.of(context)?.passportFileSelected}",
                                style: Theme.of(context).textTheme.labelLarge,
                              ),
                              Text(
                                _passportUrl.split("/").last,
                                overflow: TextOverflow.ellipsis,
                                maxLines: 1,
                                softWrap: false,
                                style: Theme.of(context).textTheme.labelSmall,
                              ),
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
          ),
        ),
        24.height,
        Row(
          children: [
            Text(
              "${AppLocalizations.of(context)?.driverInformation}",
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
          "${AppLocalizations.of(context)?.drivingLicenceNumber}",
          style: Theme.of(context).textTheme.labelLarge,
        ),
        4.height,
        AppInputField(
          hintText: "${AppLocalizations.of(context)?.licenceNumber}",
          initialValue: _licenceNumber,
          inputType: TextInputType.text,
          inputAction: TextInputAction.next,
          error: _licenceNumberError,
          onUpdateInput: (licenceNo) => setState(() {
            _licenceNumber = licenceNo;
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
                    "${AppLocalizations.of(context)?.licenceCountry}",
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                  4.height,
                  AppInputField(
                    hintText: "${AppLocalizations.of(context)?.selectCountry}",
                    inputType: TextInputType.none,
                    postfixIcon: Assets.iconsArrowDropdown,
                    inputAction: TextInputAction.next,
                    error: _licenceCountryError,
                    //postfixIcon: Assets.iconsArrowDropdown,
                    readOnly: true,
                    controller: _licenceCountryController,
                    onClick: () {
                      showCountryPicker(
                          context: context,
                          countryListTheme: CountryListThemeData(
                              inputDecoration: InputDecoration(
                                label: null,
                                alignLabelWithHint: true,
                                fillColor: appSlate,
                                focusColor: appSlate,
                                filled: true,
                                hintText:
                                    "${AppLocalizations.of(context)?.searchCountry}",
                                hintStyle: Theme.of(context)
                                    .primaryTextTheme
                                    .titleSmall
                                    ?.copyWith(
                                        color: appGray,
                                        fontWeight: FontWeight.normal),
                                prefixIcon: Padding(
                                  padding: 12.horizontalPadding,
                                  child: SvgPicture.asset(
                                    Assets.iconsIcSearch,
                                    colorFilter: const ColorFilter.mode(
                                        appGray, BlendMode.srcIn),
                                    width: 28,
                                    height: 24,
                                    fit: BoxFit.fill,
                                  ),
                                ),
                                prefixIconConstraints: const BoxConstraints(
                                    maxWidth: 52,
                                    maxHeight: 36,
                                    minWidth: 20,
                                    minHeight: 20),
                                border: const OutlineInputBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(8)),
                                  borderSide:
                                      BorderSide(color: appSlate, width: 0.5),
                                ),
                                focusedBorder: const OutlineInputBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(8)),
                                  borderSide:
                                      BorderSide(color: appSlate, width: 0.5),
                                ),
                                enabledBorder: const OutlineInputBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(8)),
                                  borderSide:
                                      BorderSide(color: appSlate, width: 0.5),
                                ),
                                disabledBorder: const OutlineInputBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(8)),
                                  borderSide:
                                      BorderSide(color: appSlate, width: 0.5),
                                ),
                              ),
                              padding: const EdgeInsets.symmetric(
                                  vertical: 24, horizontal: 12),
                              borderRadius: const BorderRadius.only(
                                topLeft: Radius.circular(24),
                                topRight: Radius.circular(24),
                              )),
                          useSafeArea: true,
                          showPhoneCode: false,
                          showSearch: true,
                          onSelect: (country) {
                            setState(() {
                              _licenceCountryController.text = country.name;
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
                    "${AppLocalizations.of(context)?.licenceExpiry}",
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                  4.height,
                  AppInputField(
                    hintText: "${AppLocalizations.of(context)?.expiryDate}",
                    readOnly: true,
                    controller: _licenceExpiryController,
                    onClick: () => context.showMyModelBottomSheet(
                      bottomSheet: AppDatePicker(onDateTimeChange: (date) {
                        setState(() {
                          String expiry = DateFormat("yyyy-MM-dd").format(date);
                          _licenceExpiryController.text = expiry;
                        });
                      }),
                      useSafeArea: true,
                    ),
                    inputType:
                        const TextInputType.numberWithOptions(signed: true),
                    inputAction: TextInputAction.next,
                    error: _licenceExpiryError,
                  ),
                ],
              ),
            )
          ],
        ),
        8.height,
        Text(
          "${AppLocalizations.of(context)?.licenceDocument}",
          style: Theme.of(context).textTheme.labelLarge,
        ),
        4.height,
        Row(
          children: [
            Expanded(
              child: InkWell(
                onTap: () {
                  context.showFileOrImagePicker((path) {
                    setState(() {
                      _licenceFrontUrl = path;
                    });
                  });
                },
                child: Container(
                  width: double.infinity,
                  height: 65,
                  decoration: BoxDecoration(
                      color: appSlate,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: appGrayLight, width: 0.2)),
                  child: _licenceFrontUrl.isEmpty
                      ? Center(
                          child: RichText(
                              overflow: TextOverflow.ellipsis,
                              maxLines: 1,
                              softWrap: false,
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
                                    text:
                                        "${AppLocalizations.of(context)?.uploadLicenceFront}",
                                    style: Theme.of(context)
                                        .textTheme
                                        .labelMedium
                                        ?.copyWith(color: appGray))
                              ])),
                        )
                      : Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Row(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              Image.asset(
                                _licenceFrontUrl
                                    .split("/")
                                    .last
                                    .split(".")
                                    .last
                                    .extensionToIconImage(),
                                width: 38,
                                height: 38,
                              ),
                              12.width,
                              Expanded(
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "${AppLocalizations.of(context)?.licenceFront}",
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelLarge,
                                    ),
                                    Text(
                                      _licenceFrontUrl.split("/").last,
                                      overflow: TextOverflow.ellipsis,
                                      maxLines: 1,
                                      softWrap: false,
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelSmall,
                                    ),
                                  ],
                                ),
                              )
                            ],
                          ),
                        ),
                ),
              ),
            ),
            12.width,
            Expanded(
              child: InkWell(
                onTap: () {
                  context.showFileOrImagePicker((path) {
                    setState(() {
                      _licenceBackUrl = path;
                    });
                  });
                },
                child: Container(
                  width: double.infinity,
                  height: 65,
                  decoration: BoxDecoration(
                      color: appSlate,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: appGrayLight, width: 0.2)),
                  child: _licenceBackUrl.isEmpty
                      ? Center(
                          child: RichText(
                              overflow: TextOverflow.ellipsis,
                              maxLines: 1,
                              softWrap: false,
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
                                    text:
                                        "${AppLocalizations.of(context)?.uploadLicenceBack}",
                                    style: Theme.of(context)
                                        .textTheme
                                        .labelMedium
                                        ?.copyWith(color: appGray))
                              ])),
                        )
                      : Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Row(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              Image.asset(
                                _licenceBackUrl
                                    .split("/")
                                    .last
                                    .split(".")
                                    .last
                                    .extensionToIconImage(),
                                width: 38,
                                height: 38,
                              ),
                              12.width,
                              Expanded(
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "${AppLocalizations.of(context)?.licenceBack}",
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelLarge,
                                    ),
                                    Text(
                                      _licenceBackUrl.split("/").last,
                                      overflow: TextOverflow.ellipsis,
                                      maxLines: 1,
                                      softWrap: false,
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelSmall,
                                    ),
                                  ],
                                ),
                              )
                            ],
                          ),
                        ),
                ),
              ),
            ),
          ],
        ),
        15.height,
        profileDetailViewModel.getUserInfo().passportNumber.isNullOrEmpty()
            ? Column(
                children: [
                  Row(
                    children: [
                      Text(
                        "${AppLocalizations.of(context)?.rentalRequirements}",
                        style: Theme.of(context)
                            .textTheme
                            .headlineMedium
                            ?.copyWith(
                                fontSize: 18, fontWeight: FontWeight.w700),
                      ),
                      12.width,
                      const Expanded(
                          child: Divider(
                        thickness: 0.7,
                        color: appGrayLight,
                      ))
                    ],
                  ),
                  5.height,
                  AppCheckbox(
                      defaultValue: _validLicence,
                      title: Text(
                        "${AppLocalizations.of(context)?.validDrivingLicence}",
                        maxLines: 3,
                        softWrap: true,
                        overflow: TextOverflow.clip,
                        style: Theme.of(context).textTheme.labelSmall,
                      ),
                      onCheckChange: (validLicence) {
                        setState(() {
                          _validLicence = validLicence;
                        });
                      }),
                  5.height,
                  AppCheckbox(
                      defaultValue: _validPassport,
                      title: Text(
                        "${AppLocalizations.of(context)?.validIdPassportStamp}",
                        maxLines: 3,
                        softWrap: true,
                        overflow: TextOverflow.clip,
                        style: Theme.of(context).textTheme.labelSmall,
                      ),
                      onCheckChange: (passport) {
                        setState(() {
                          _validPassport = passport;
                        });
                      }),
                  AppCheckbox(
                      defaultValue: _validCreditCard,
                      title: Text(
                        "${AppLocalizations.of(context)?.validCreditCard}",
                        maxLines: 3,
                        softWrap: true,
                        overflow: TextOverflow.clip,
                        style: Theme.of(context).textTheme.labelSmall,
                      ),
                      onCheckChange: (creditCard) {
                        _validCreditCard = creditCard;
                      }),
                  AppCheckbox(
                      defaultValue: _validAge,
                      title: Text(
                        "${AppLocalizations.of(context)?.driverAge21}",
                        maxLines: 3,
                        softWrap: true,
                        overflow: TextOverflow.clip,
                        style: Theme.of(context).textTheme.labelSmall,
                      ),
                      onCheckChange: (age) {
                        setState(() {
                          _validAge = age;
                        });
                      }),
                  AppCheckbox(
                      defaultValue: _needNewsLetter,
                      title: Text(
                        "${AppLocalizations.of(context)?.signupNewsLetter}",
                        maxLines: 3,
                        softWrap: true,
                        overflow: TextOverflow.clip,
                        style: Theme.of(context).textTheme.labelSmall,
                      ),
                      onCheckChange: (letter) {
                        setState(() {
                          _needNewsLetter = letter;
                        });
                      }),
                  AppCheckbox(
                      defaultValue: _acceptTerms,
                      title: Text(
                        "${AppLocalizations.of(context)?.acceptTerms}",
                        maxLines: 3,
                        softWrap: true,
                        overflow: TextOverflow.clip,
                        style: Theme.of(context).textTheme.labelSmall,
                      ),
                      onCheckChange: (terms) {
                        _acceptTerms = terms;
                      }),
                ],
              )
            : 0.height,
        20.height,
        AppFilledButton(
            child: Text(
              "${AppLocalizations.of(context)?.updateInformation}",
              style: Theme.of(context)
                  .textTheme
                  .labelLarge
                  ?.copyWith(color: appWhite),
            ),
            onPressed: () {
              if (_userCountryController.text.isEmpty) {
                setState(() {
                  _userCountryError =
                      "${AppLocalizations.of(context)?.countryError}";
                });
              } else if (_state.isEmpty) {
                setState(() {
                  _userCountryError = null;
                  _stateError = "${AppLocalizations.of(context)?.stateError}";
                });
              } else if (_city.isEmpty) {
                setState(() {
                  _userCountryError = null;
                  _stateError = null;
                  _cityError = "${AppLocalizations.of(context)?.cityError}";
                });
              } else if (_postalCode.isEmpty) {
                setState(() {
                  _userCountryError = null;
                  _stateError = null;
                  _cityError = null;
                  _postalCodeError =
                      "${AppLocalizations.of(context)?.postalCodeError}";
                });
              } else if (_tabController.index == 1 && _residentId.isEmpty) {
                setState(() {
                  _userCountryError = null;
                  _stateError = null;
                  _cityError = null;
                  _postalCodeError = null;
                  _residentIdError =
                      "${AppLocalizations.of(context)?.residentialCarError}";
                });
              } else if (_tabController.index == 1 &&
                  _residentIdCountryController.text.isEmpty) {
                setState(() {
                  _userCountryError = null;
                  _stateError = null;
                  _cityError = null;
                  _postalCodeError = null;
                  _residentIdError = null;
                  _residentCountryError =
                      "${AppLocalizations.of(context)?.selectResidentCountryError}";
                });
              } else if (_tabController.index == 1 &&
                  _residentIdExpiryController.text.isEmpty) {
                setState(() {
                  _userCountryError = null;
                  _stateError = null;
                  _cityError = null;
                  _postalCodeError = null;
                  _residentIdError = null;
                  _residentCountryError = null;
                  _residentExpiryError =
                      "${AppLocalizations.of(context)?.selectDateError}";
                });
              } else if (_tabController.index == 1 &&
                  _residentIdFrontUrl.isEmpty) {
                setState(() {
                  _userCountryError = null;
                  _stateError = null;
                  _cityError = null;
                  _postalCodeError = null;
                  _residentIdError = null;
                  _residentCountryError = null;
                  _residentExpiryError = null;
                  context.showSnack(
                      message:
                          "${AppLocalizations.of(context)?.idDocFrontError}");
                });
              } else if (_tabController.index == 1 &&
                  _residentIdBackUrl.isEmpty) {
                setState(() {
                  _userCountryError = null;
                  _stateError = null;
                  _cityError = null;
                  _postalCodeError = null;
                  _residentIdError = null;
                  _residentCountryError = null;
                  _residentExpiryError = null;
                  context.showSnack(
                      message:
                          "${AppLocalizations.of(context)?.idDocBackError}");
                });
              } else if (_passportNumber.isEmpty) {
                setState(() {
                  _userCountryError = null;
                  _stateError = null;
                  _cityError = null;
                  _postalCodeError = null;
                  _residentIdError = null;
                  _residentIdError = null;
                  _residentCountryError = null;
                  _residentExpiryError = null;
                  _passportNumberError =
                      "${AppLocalizations.of(context)?.passportNoError}";
                });
              } else if (_passportCountryController.text.isEmpty) {
                setState(() {
                  _userCountryError = null;
                  _stateError = null;
                  _cityError = null;
                  _postalCodeError = null;
                  _residentIdError = null;
                  _residentIdError = null;
                  _residentCountryError = null;
                  _residentExpiryError = null;
                  _passportNumberError = null;
                  _passportCountryError =
                      "${AppLocalizations.of(context)?.selectPassportError}";
                });
              } else if (_passportExpiryController.text.isEmpty) {
                setState(() {
                  _userCountryError = null;
                  _stateError = null;
                  _cityError = null;
                  _postalCodeError = null;
                  _residentIdError = null;
                  _residentIdError = null;
                  _residentCountryError = null;
                  _residentExpiryError = null;
                  _passportNumberError = null;
                  _passportCountryError = null;
                  _passportExpiryError =
                      "${AppLocalizations.of(context)?.selectDateError}";
                });
              } else if (_passportUrl.isEmpty) {
                setState(() {
                  _userCountryError = null;
                  _stateError = null;
                  _cityError = null;
                  _postalCodeError = null;
                  _residentIdError = null;
                  _residentIdError = null;
                  _residentCountryError = null;
                  _residentExpiryError = null;
                  _passportNumberError = null;
                  _passportCountryError = null;
                  _passportExpiryError = null;
                  context.showSnack(
                      message:
                          "${AppLocalizations.of(context)?.passportDocError}");
                });
              } else if (_licenceNumber.isEmpty) {
                setState(() {
                  _userCountryError = null;
                  _stateError = null;
                  _cityError = null;
                  _postalCodeError = null;
                  _residentIdError = null;
                  _residentIdError = null;
                  _residentCountryError = null;
                  _residentExpiryError = null;
                  _passportNumberError = null;
                  _passportCountryError = null;
                  _passportExpiryError = null;
                  _licenceNumberError =
                      "${AppLocalizations.of(context)?.enterDrivingLicenceNoError}";
                });
              } else if (_licenceCountryController.text.isEmpty) {
                setState(() {
                  _userCountryError = null;
                  _stateError = null;
                  _cityError = null;
                  _postalCodeError = null;
                  _residentIdError = null;
                  _residentIdError = null;
                  _residentCountryError = null;
                  _residentExpiryError = null;
                  _passportNumberError = null;
                  _passportCountryError = null;
                  _passportExpiryError = null;
                  _licenceNumberError = null;
                  _licenceCountryError =
                      "${AppLocalizations.of(context)?.enterCountryError}";
                });
              } else if (_licenceExpiryController.text.isEmpty) {
                setState(() {
                  _userCountryError = null;
                  _stateError = null;
                  _cityError = null;
                  _postalCodeError = null;
                  _residentIdError = null;
                  _residentIdError = null;
                  _residentCountryError = null;
                  _residentExpiryError = null;
                  _passportNumberError = null;
                  _passportCountryError = null;
                  _passportExpiryError = null;
                  _licenceNumberError = null;
                  _licenceCountryError = null;
                  _licenceExpiryError =
                      "${AppLocalizations.of(context)?.selectDateError}";
                });
              } else if (_licenceFrontUrl.isEmpty) {
                setState(() {
                  _userCountryError = null;
                  _stateError = null;
                  _cityError = null;
                  _postalCodeError = null;
                  _residentIdError = null;
                  _residentIdError = null;
                  _residentCountryError = null;
                  _residentExpiryError = null;
                  _passportNumberError = null;
                  _passportCountryError = null;
                  _passportExpiryError = null;
                  _licenceNumberError = null;
                  _licenceCountryError = null;
                  _licenceExpiryError = null;
                  Future.delayed(Duration.zero, () {
                    if (context.mounted) {
                      context.showSnack(
                          message:
                              "${AppLocalizations.of(context)?.licenceDocFrontError}");
                    }
                  });
                });
              } else if (_licenceBackUrl.isEmpty) {
                setState(() {
                  _userCountryError = null;
                  _stateError = null;
                  _cityError = null;
                  _postalCodeError = null;
                  _residentIdError = null;
                  _residentIdError = null;
                  _residentCountryError = null;
                  _residentExpiryError = null;
                  _passportNumberError = null;
                  _passportCountryError = null;
                  _passportExpiryError = null;
                  _licenceNumberError = null;
                  _licenceCountryError = null;
                  _licenceExpiryError = null;
                  Future.delayed(Duration.zero, () {
                    if (context.mounted) {
                      context.showSnack(
                          message:
                              "${AppLocalizations.of(context)?.licenceDocBackError}");
                    }
                  });
                });
              } else if (!_validLicence) {
                setState(() {
                  _userCountryError = null;
                  _stateError = null;
                  _cityError = null;
                  _postalCodeError = null;
                  _residentIdError = null;
                  _residentIdError = null;
                  _residentCountryError = null;
                  _residentExpiryError = null;
                  _passportNumberError = null;
                  _passportCountryError = null;
                  _passportExpiryError = null;
                  _licenceNumberError = null;
                  _licenceCountryError = null;
                  _licenceExpiryError = null;
                });
                Future.delayed(Duration.zero, () {
                  if (context.mounted) {
                    context.showSnack(
                        message:
                            "${AppLocalizations.of(context)?.validLicenceError}");
                  }
                });
              } else if (!_validPassport) {
                setState(() {
                  _userCountryError = null;
                  _stateError = null;
                  _cityError = null;
                  _postalCodeError = null;
                  _residentIdError = null;
                  _residentIdError = null;
                  _residentCountryError = null;
                  _residentExpiryError = null;
                  _passportNumberError = null;
                  _passportCountryError = null;
                  _passportExpiryError = null;
                  _licenceNumberError = null;
                  _licenceCountryError = null;
                  _licenceExpiryError = null;
                });
                Future.delayed(Duration.zero, () {
                  if (context.mounted) {
                    context.showSnack(
                        message:
                            "${AppLocalizations.of(context)?.validPassportError}");
                  }
                });
              } else if (!_validAge) {
                setState(() {
                  _userCountryError = null;
                  _stateError = null;
                  _cityError = null;
                  _postalCodeError = null;
                  _residentIdError = null;
                  _residentIdError = null;
                  _residentCountryError = null;
                  _residentExpiryError = null;
                  _passportNumberError = null;
                  _passportCountryError = null;
                  _passportExpiryError = null;
                  _licenceNumberError = null;
                  _licenceCountryError = null;
                  _licenceExpiryError = null;
                  Future.delayed(Duration.zero, () {
                    if (context.mounted) {
                      context.showSnack(
                          message:
                              "${AppLocalizations.of(context)?.driverAgerError}");
                    }
                  });
                });
              } else if (!_acceptTerms) {
                setState(() {
                  _userCountryError = null;
                  _stateError = null;
                  _cityError = null;
                  _postalCodeError = null;
                  _residentIdError = null;
                  _residentIdError = null;
                  _residentCountryError = null;
                  _residentExpiryError = null;
                  _passportNumberError = null;
                  _passportCountryError = null;
                  _passportExpiryError = null;
                  _licenceNumberError = null;
                  _licenceCountryError = null;
                  _licenceExpiryError = null;
                });
                Future.delayed(Duration.zero, () {
                  if (context.mounted) {
                    context.showSnack(
                        message:
                            "${AppLocalizations.of(context)?.acceptTerms}");
                  }
                });
              } else {
                setState(() {
                  _userCountryError = null;
                  _stateError = null;
                  _cityError = null;
                  _postalCodeError = null;
                  _residentIdError = null;
                  _residentIdError = null;
                  _residentCountryError = null;
                  _residentExpiryError = null;
                  _passportNumberError = null;
                  _passportCountryError = null;
                  _passportExpiryError = null;
                  _licenceNumberError = null;
                  _licenceCountryError = null;
                  _licenceExpiryError = null;
                });
                context.showProgressDialog(
                    dialog: WaitingDialog(
                        status:
                            "${AppLocalizations.of(context)?.updatingDetails}"));
                profileDetailViewModel
                    .submitProfileUpdate(
                        _userCountryController.text,
                        _state,
                        _city,
                        _postalCode,
                        _tabController.index == 0 ? "visit" : "resident",
                        _residentId,
                        _residentIdCountryController.text,
                        _residentIdExpiryController.text,
                        _residentIdFrontUrl,
                        _residentIdBackUrl,
                        _passportNumber,
                        _passportCountryController.text,
                        _passportExpiryController.text,
                        _licenceNumber,
                        _licenceCountryController.text,
                        _licenceExpiryController.text,
                        _validLicence,
                        _validPassport,
                        _validAge,
                        _needNewsLetter,
                        _validCreditCard,
                        _acceptTerms,
                        _passportUrl,
                        _licenceFrontUrl,
                        _licenceBackUrl)
                    .then((_) {
                  if (context.mounted) {
                    Navigator.of(context).pop();
                    context.showSnack(
                        message:
                            "${AppLocalizations.of(context)?.profileUpdatedSuccessfully}");
                    Navigator.of(context).pop();
                  }
                }, onError: (e) {
                  if (context.mounted) {
                    context.showSnack(message: e);
                    Navigator.of(context).pop();
                  }
                });
              }
            }),
        25.height,
      ],
    );
  }
}
