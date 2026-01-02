import 'package:autorent/app/res/colors.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:flutter/cupertino.dart';

class AppCheckbox extends StatefulWidget {
  final Widget title;
  final bool defaultValue;
  final Function(bool isChecked) onCheckChange;

  const AppCheckbox(
      {super.key, required this.title, required this.onCheckChange, this.defaultValue = false});

  @override
  State<AppCheckbox> createState() => _AppCheckboxState();
}

class _AppCheckboxState extends State<AppCheckbox> {
  late bool _isChecked;

  @override
  void initState() {
    _isChecked = widget.defaultValue;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Transform(
          transform: Matrix4.translationValues(-8, 0, 0),
          child: CupertinoCheckbox(
            activeColor: appBlue,
            // materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
            // visualDensity: const VisualDensity(
            //     horizontal: VisualDensity.minimumDensity,
            //     vertical: VisualDensity.minimumDensity),
            value: _isChecked,
            onChanged: (checked) => setState(() {
              _isChecked = checked!;
              widget.onCheckChange(checked);
            }),
          ),
        ),
        0.width,
        Flexible(
          child: Transform(
              transform: Matrix4.translationValues(-8, 0, 0),
              child: widget.title),
        ),
      ],
    );
  }
}
