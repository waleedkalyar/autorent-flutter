import 'package:autorent/app/res/colors.dart';
import 'package:autorent/ui/utils/country_extensions.dart';
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_sliders/sliders.dart';
import 'package:syncfusion_flutter_core/theme.dart';

class PriceRangeBar extends StatefulWidget {
  // final String priceMode;
  final double min, max, intervalSize;
  final SfRangeValues? defaultRange;
  final Function(SfRangeValues range) onRangeChange;

  const PriceRangeBar({
    super.key,
    required this.min,
    required this.max,
    required this.intervalSize,
    required this.onRangeChange,
    this.defaultRange,
  });

  @override
  State<PriceRangeBar> createState() => _PriceRangeBarState();
}

class _PriceRangeBarState extends State<PriceRangeBar> {
  late SfRangeValues _rangeValues;

  @override
  void initState() {
    _rangeValues = widget.defaultRange ?? SfRangeValues(widget.min, widget.max);
    //setState(() {});
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // CarsListViewModel viewModel = Provider.of(context,listen: false);
    // print("MIN ->${getMinRangeByPriceMode(viewModel.page!, widget.priceMode)}");
    // print(
    //     "MAX -> ${getMaxRangeByPriceMode(viewModel.page!, widget.priceMode)}");
    // print(
    //     "Interval -> ${getIntervalSizeByPriceMode(viewModel.page!, widget.priceMode)}");
    // _sfRangeValues.copyWith(
    //     start: getMinRangeByPriceMode(viewModel.page!, widget.priceMode),
    //     end: getMinRangeByPriceMode(viewModel.page!, widget.priceMode));

    
    return SizedBox(
      width: double.infinity,
      child: SfTheme(
        data: SfThemeData(
            rangeSelectorThemeData: SfRangeSelectorThemeData(
          tooltipBackgroundColor: appBlue,
          tooltipTextStyle: Theme.of(context)
              .textTheme
              .labelMedium
              ?.copyWith(color: appWhite, fontWeight: FontWeight.w600),
          activeLabelStyle: Theme.of(context)
              .textTheme
              .labelMedium
              ?.copyWith(color: appBlue, fontWeight: FontWeight.w600),
          inactiveLabelStyle: Theme.of(context)
              .textTheme
              .labelMedium
              ?.copyWith(color: appGray, fontWeight: FontWeight.w600),
        )),
        child: SfRangeSelector(
          min: widget.min,
          max: widget.max,
          initialValues: _rangeValues,
          labelPlacement: LabelPlacement.onTicks,
          interval: widget.intervalSize,
          activeColor: appBlue,
          inactiveColor: appGrayLight,
          showLabels: true,
          showTicks: false,
          enableTooltip: true,
          showDividers: false,
          enableDeferredUpdate: true,
          enableIntervalSelection: false,
          shouldAlwaysShowTooltip: false,
          minorTicksPerInterval: 1,
          stepSize: 1,
          tickShape: const SfTickShape(),
          edgeLabelPlacement: EdgeLabelPlacement.auto,
          tooltipShape: const SfPaddleTooltipShape(),
          tooltipTextFormatterCallback: (dynamic, text) {
            return "${text.toCurrencyWithPosition()}";
          },
          labelFormatterCallback: (_, text) {
            return "${text.toCurrencyWithPosition()}";
          },
          semanticFormatterCallback: (_, thumb) {
            return thumb.name;
          },
          onChanged: widget.onRangeChange,
          child: Container(),
        ),
      ),
    );
  }
}
