import 'package:autorent/app/res/colors.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/screens/main/carlist/vm/cars_list_view_model.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:data/lib.dart';
import 'package:domain/lib.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CarsSortSheet extends StatelessWidget {
  final Function onUpdateSort;

  const CarsSortSheet({super.key, required this.onUpdateSort});

  @override
  Widget build(BuildContext context) {
    var viewModel = Provider.of<CarsListViewModel>(context);
    SortOrder sortOrder = viewModel.params.sortBy != null
        ? SortOrder.fromValue(viewModel.params.sortBy!)
        : SortOrder.RECENT;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(
          color: appWhite, borderRadius: BorderRadius.circular(24)),
      child: Wrap(
        children: [
          Align(
            alignment: AlignmentDirectional.center,
            child: Container(
              width: 80,
              height: 4,
              decoration: BoxDecoration(
                  color: appGrayLight, borderRadius: BorderRadius.circular(2)),
            ),
          ),
          12.height,
          Align(
            alignment: AlignmentDirectional.center,
            child: Text(
              "${AppLocalizations.of(context)?.sortBy}",
              style: Theme.of(context)
                  .textTheme
                  .headlineMedium
                  ?.copyWith(fontWeight: FontWeight.w600, fontSize: 20),
            ),
          ),
          8.height,
          const Divider(
            thickness: 0.7,
            color: appGrayLight,
          ),
          12.height,
          ListView.builder(
            physics: const ClampingScrollPhysics(),
            itemBuilder: (ctx, index) {
              return Ink(
                color: appBlue,
                child: ListTile(
                  onTap: () {
                    sortOrder =
                        SortOrder.fromName(SortOrder.values[index].name);
                    viewModel.params.sortBy = sortOrder.value;
                    Navigator.of(context).pop();
                    onUpdateSort();
                  },
                  leading: Text(
                      PreferenceManager.getInstance()
                                  .getCurrentLocale()
                                  .languageCode ==
                              "ar"
                          ? SortOrder.values[index].nameAr
                          : SortOrder.values[index].name,
                      style: Theme.of(context).textTheme.labelLarge),
                  trailing: CupertinoRadio(
                    activeColor: appBlue,
                    value: SortOrder.fromName(SortOrder.values[index].name),
                    onChanged: (sort) {
                      if (sort != null) {
                        viewModel.params.sortBy = sort.value;
                        Navigator.of(context).pop();
                        onUpdateSort();
                      }
                    },
                    groupValue: sortOrder,
                  ),
                ),
              );
            },
            itemCount: SortOrder.values.length,
            shrinkWrap: true,
          ),
        ],
      ),
    );
  }
}
