import 'package:autorent/app/res/colors.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/components/choice_chips.dart';
import 'package:autorent/ui/utils/country_extensions.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:domain/lib.dart';
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_core/theme.dart';
import 'package:syncfusion_flutter_sliders/sliders.dart';

class PriceRangeByModeView extends StatefulWidget {
  final PriceRange range;
  final String defaultPriceType;
  final SfRangeValues defaultRange;
  final Function(String rangeType) onRangeTypeChange;
  final Function(SfRangeValues range) onRangeChange;

  const PriceRangeByModeView({
    super.key,
    required this.range,
    required this.defaultPriceType,
    required this.onRangeTypeChange,
    required this.onRangeChange,
    required this.defaultRange,
  });

  @override
  State<PriceRangeByModeView> createState() => _PriceRangeByModeViewState();
}

class _PriceRangeByModeViewState extends State<PriceRangeByModeView> {
  late String rangeType;
  late SfRangeValues range;
  late double min;
  late double max;

  @override
  void initState() {
    super.initState();
    rangeType = widget.defaultPriceType;
    _updateRangeBounds();
  }

  void _updateRangeBounds() {
    final bounds = _getMinMaxByMode(rangeType);
    min = bounds.$1;
    max = bounds.$2;

    final start = _toDouble(widget.defaultRange.start, min);
    final end = _toDouble(widget.defaultRange.end, max);

    range = SfRangeValues(
      (start >= min && start <= max) ? start : min,
      (end >= min && end <= max) ? end : max,
    );
  }

  double _toDouble(dynamic value, double fallback) {
    if (value is double) return value;
    if (value is int) return value.toDouble();
    if (value is String) return double.tryParse(value) ?? fallback;
    return fallback;
  }

  (double, double) _getMinMaxByMode(String mode) {
    switch (mode) {
      case "daily":
        return (
        double.tryParse(widget.range.daily?.min ?? "0") ?? 0,
        double.tryParse(widget.range.daily?.max ?? "1") ?? 1
        );
      case "weekly":
        return (
        double.tryParse(widget.range.weekly?.min ?? "0") ?? 0,
        double.tryParse(widget.range.weekly?.max ?? "1") ?? 1
        );
      case "monthly":
        return (
        double.tryParse(widget.range.monthly?.min ?? "0") ?? 0,
        double.tryParse(widget.range.monthly?.max ?? "1") ?? 1
        );
      default:
        return (0, 1);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4.0),
          child: Text(
            "${AppLocalizations.of(context)?.priceRangeMode}",
            style: Theme.of(context)
                .textTheme
                .headlineMedium
                ?.copyWith(fontSize: 16, fontWeight: FontWeight.w600),
          ),
        ),
        3.height,
        ChoiceChips(
          defaultSelected: PriceMode.values
              .map((m) => m.name.toLowerCase())
              .toList()
              .indexWhere(
                  (name) => name == widget.defaultPriceType.toLowerCase()),
          labels: PriceMode.values.map((m) => m.name).toList(),
          onChipSelect: (mode) {
            setState(() {
              rangeType = mode.toLowerCase();
              _updateRangeBounds();
              widget.onRangeTypeChange(rangeType);
            });
          },
        ),
        10.height,
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4.0),
          child: Text(
            "${AppLocalizations.of(context)?.priceRange}",
            style: Theme.of(context)
                .textTheme
                .headlineMedium
                ?.copyWith(fontSize: 16, fontWeight: FontWeight.w600),
          ),
        ),
        3.height,
        SfTheme(
          data: SfThemeData(
            rangeSliderThemeData: SfRangeSliderThemeData(
              tooltipTextStyle: Theme.of(context)
                  .textTheme
                  .labelMedium
                  ?.copyWith(color: appWhite, fontWeight: FontWeight.w600),
              tooltipBackgroundColor: appBlue,
              activeLabelStyle: Theme.of(context)
                  .textTheme
                  .labelMedium
                  ?.copyWith(color: appBlue, fontWeight: FontWeight.w600),
              inactiveLabelStyle: Theme.of(context)
                  .textTheme
                  .labelMedium
                  ?.copyWith(color: appGray, fontWeight: FontWeight.w600),
            ),
          ),
          child: SfRangeSlider(
            min: min,
            max: max,
            showLabels: true,
            showTicks: false,
            enableTooltip: true,
            showDividers: false,
            activeColor: appBlue,
            inactiveColor: appGrayLight,
            enableIntervalSelection: false,
            shouldAlwaysShowTooltip: false,
            values: range,
            interval: (max - min) / 4,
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
            onChanged: (SfRangeValues newRange) {
              setState(() {
                range = newRange;
              });
              widget.onRangeChange(newRange);
            },
          ),
        ),
        40.height,
      ],
    );
  }
}
