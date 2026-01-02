import 'package:autorent/app/res/colors.dart';
import 'package:flutter/material.dart';

class ChoiceChips extends StatefulWidget {
  final Function(String label) onChipSelect;
  final List<String> labels;
  final Color color;
  final int? defaultSelected;

  const ChoiceChips(
      {super.key,
      required this.labels,
      this.color = appBlue,
      required this.onChipSelect,
      this.defaultSelected});

  @override
  State<ChoiceChips> createState() => _DealChipsState();
}

class _DealChipsState extends State<ChoiceChips> {
  late int selectedIndex;

  @override
  void initState() {
    selectedIndex = widget.defaultSelected != null && widget.defaultSelected! < 0 == true ? 0 : widget.defaultSelected ?? 0;
    // if (selectedIndex > 0) {
    //   String item = widget.labels[selectedIndex];
    //   widget.labels.removeAt(selectedIndex);
    //   widget.labels.insert(1, item);
    //   selectedIndex = 1;
    //   setState(() {
    //
    //   });
    // }

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        shrinkWrap: true,
        itemBuilder: (ctx, index) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: ChoiceChip(
                  onSelected: (i) {
                    setState(() {
                      selectedIndex = index;
                      widget.onChipSelect(widget.labels[index]);
                    });
                  },
                  label: Text(
                    widget.labels[index],
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: index == selectedIndex ? appWhite : appGrayDark),
                  ),
                  labelStyle: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: index == selectedIndex ? appWhite : appGrayDark),
                  showCheckmark: false,
                  selected: selectedIndex == index,
                  selectedColor: widget.color,
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(28)),
                  side: BorderSide(
                    color: index == selectedIndex ? widget.color : appGrayDark,
                    width: 1,
                  ),
                ),
              ),
            ],
          );
        },
        itemCount: widget.labels.length,
      ),
    );
  }
}
