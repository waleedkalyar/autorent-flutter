import 'package:autorent/app/res/colors.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ItemCheckbox extends StatefulWidget {
  final String title;
  final bool status;
  final Function(String title, bool state) onCheckUpdate;

  const ItemCheckbox(
      {super.key,
      required this.title,
      required this.status,
      required this.onCheckUpdate});

  @override
  State<ItemCheckbox> createState() => _ItemCheckboxState();
}

class _ItemCheckboxState extends State<ItemCheckbox> {
  late bool _state;

  @override
  void initState() {
    _state = widget.status;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Transform(
            transform: Matrix4.translationValues(-8, 0, 0),
            child: CupertinoCheckbox(
                activeColor: appBlue,
                value: _state,
                onChanged: (newValue) {
                  setState(() {
                    widget.onCheckUpdate(widget.title, newValue!);
                    _state = newValue;
                  });
                }),
          ),
          0.width,
          Transform(
            transform: Matrix4.translationValues(-16, 0, 0),
            child: Text(
              widget.title,
              style: Theme.of(context)
                  .textTheme
                  .labelMedium
                  ?.copyWith(color: appBlack),
            ),
          )
        ],
      ),
    );
  }
}
