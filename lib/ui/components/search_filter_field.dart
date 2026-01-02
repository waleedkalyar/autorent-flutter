import 'package:autorent/app/res/colors.dart';
import 'package:autorent/generated/assets.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/components/car_search_field.dart';
import 'package:autorent/ui/screens/main/carlist/vm/cars_list_view_model.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:domain/lib.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';

class SearchFilterField extends StatelessWidget {
  final Function onClick;
  final Function? onFilterClick;
  final bool readOnly;
  final bool showFilterIcon;
  final String hintText;
  final List<CarResponse>? cars;
  final Function(CarResponse car)? onItemSelect;

  const SearchFilterField(
      {super.key,
      required this.onClick,
      this.readOnly = false,
      this.showFilterIcon = true,
      this.hintText = "Search",
      this.onFilterClick,
      this.cars, this.onItemSelect});

  @override
  Widget build(BuildContext context) {
  // var mycars = Provider.of<CarsListViewModel>(context, listen: false).myCars;
    return CarSearchField(
      //cars: mycars,
      onItemSelect: onItemSelect,
      readOnly: readOnly,
      decoration: InputDecoration(
        isDense: true,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        prefixIcon: Padding(
          padding: 8.horizontalPadding,
          child: SvgPicture.asset(
            Assets.iconsIcSearch,
            width: 20,
            height: 20,
            fit: BoxFit.fill,
          ),
        ),
        prefixIconConstraints: const BoxConstraints(
            maxWidth: 36, maxHeight: 36, minWidth: 20, minHeight: 20),
        suffixIcon: showFilterIcon
            ? IconButton(
                onPressed: () {
                  onFilterClick!();
                },
                icon: SvgPicture.asset(
                  Assets.iconsIcFilter,
                  width: 20,
                  height: 20,
                  fit: BoxFit.contain,
                  colorFilter: const ColorFilter.mode(appGray, BlendMode.srcIn),
                ),
              )
            : null,
        prefixIconColor: appGray,
        suffixIconColor: appSlate,
        fillColor: appSlate,
        focusColor: appSlate,
        filled: true,
        hintText: "${AppLocalizations.of(context)?.search}",
        hintStyle: Theme.of(context)
            .primaryTextTheme
            .titleSmall
            ?.copyWith(color: appGray, fontWeight: FontWeight.normal),
        border: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(8)),
          borderSide: BorderSide(color: appSlate, width: 0.5),
        ),
        focusedBorder: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(8)),
          borderSide: BorderSide(color: appSlate, width: 0.5),
        ),
        enabledBorder: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(8)),
          borderSide: BorderSide(color: appSlate, width: 0.5),
        ),
        disabledBorder: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(8)),
          borderSide: BorderSide(color: appSlate, width: 0.5),
        ),
      ),
    );
  }
}
