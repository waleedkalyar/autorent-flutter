import 'package:autorent/app/res/colors.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:flutter/material.dart';

class AppDropdownInput<T> extends StatefulWidget {
  final String hint;
  final List<T> options;
  final T? value;
  final String Function(T)? getLabel;
  final void Function(T?)? onChanged;
  final double? fieldHeight;
  final Color? filledColor;
  final bool filledFocus = true;
  final double? borderRadius;
  final String? error;
  final Icon? endIcon;
  final Icon? startIcon;
  final TextStyle? dropdownItemStyle;
  final TextStyle? selectedItemStyle;


  const AppDropdownInput({
    super.key,
    this.hint = 'Please select an Option',
    this.options = const [],
    this.getLabel,
    this.value,
    this.onChanged,
    this.fieldHeight,
    this.filledColor,
    this.borderRadius,
    this.endIcon,
    this.startIcon,
    this.dropdownItemStyle,
    this.selectedItemStyle,
    this.error,
  });

  @override
  State<AppDropdownInput<T>> createState() => _AppDropdownInputState<T>();
}

class _AppDropdownInputState<T> extends State<AppDropdownInput<T>> {
  T? _currentValue;
  final FocusNode _focusNode = FocusNode();

  bool _isFocused = false;


  @override
  void initState() {
    _currentValue = widget.value;
    _focusNode.addListener(() {
      setState(() {
        _isFocused = _focusNode.hasFocus;
      });
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FormField<T>(
          builder: (FormFieldState<T> state) {
            return InputDecorator(
              textAlignVertical: TextAlignVertical.center,

              decoration: InputDecoration(
                contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16, vertical: 12),
                // hintText: widget.hint,
                alignLabelWithHint: false,
                label: _currentValue == null ? Text(widget.hint) : null,
                labelStyle: Theme
                    .of(context)
                    .primaryTextTheme
                    .titleSmall
                    ?.copyWith(color: appGray, fontWeight: FontWeight.normal),
                fillColor: appSlate,
                focusColor: appSlate,
                filled: true,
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

                // suffixIcon: widget.errorText != null
                //     ? errorToolTip()
                //     : null,
              ),
              isEmpty: _currentValue == null || _currentValue == '',
              child: DropdownButtonHideUnderline(
                child: DropdownButton<T>(
                  icon: widget.endIcon,
                  focusNode: _focusNode,
                  value: _currentValue,
                  style: Theme
                      .of(context)
                      .textTheme
                      .labelMedium
                      ?.copyWith(color: appBlue),
                  isDense: true,
                  onChanged: (value) {
                    setState(() {
                      _currentValue = value;
                      if (widget.onChanged != null) {
                        widget.onChanged!(value);
                      }
                    });
                  },
                  selectedItemBuilder: (ctx) {
                    return widget.options.map((T value) {
                      return Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          overflow: TextOverflow.ellipsis,
                         widget.getLabel!(value),
                          style: Theme
                              .of(context)
                              .primaryTextTheme
                              .titleSmall
                              ?.copyWith(
                              color: appBlack, fontWeight: FontWeight.normal),
                        ),
                      );
                    }).toList();
                  },
                  items: widget.options.map((T value) {
                    return DropdownMenuItem<T>(
                      value: value,
                      child: Text(
                        widget.getLabel!(value),
                        style: widget.dropdownItemStyle ??
                            widget.selectedItemStyle ??
                            Theme
                                .of(context)
                                .primaryTextTheme
                                .titleSmall
                                ?.copyWith(
                                color: appBlack, fontWeight: FontWeight.normal),
                      ),
                    );
                  }).toList(),
                ),
              ),
            );
          },
        ),
        widget.error != null ? 4.height : 0.height,
        // widget.error != null
        //  ?
        Text(
          widget.error!= null ? widget.error.toString():"",
          style: Theme.of(context)
              .textTheme
              .labelMedium
              ?.copyWith(color: appRed),
        )
        //: 0.height
      ],
    );
  }
}



