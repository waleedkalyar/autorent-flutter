import 'package:autorent/app/res/colors.dart';
import 'package:autorent/generated/assets.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';

class AppCouponField extends StatefulWidget {
  final Function? onClick;
  final bool applied;
  final String hintText;
  final Color? postFixIconColor;
  final TextInputType? inputType;
  final TextInputAction? inputAction;
  final Function(String value)? onUpdateInput;
  final int? maxLength;
  final String? initialValue;
  final TextEditingController? controller;
  final List<TextInputFormatter>? inputFormats;
  final Function? onPostFixIconClick;
  final bool? enabled;
  final FocusNode? focus;

  const AppCouponField(
      {super.key,
      this.onClick,
      this.applied = false,
      this.hintText = "",
      this.initialValue,
      this.inputType = TextInputType.text,
      this.inputAction = TextInputAction.next,
      this.onUpdateInput,
      this.inputFormats,
      this.controller,
      this.maxLength,
      this.postFixIconColor,
      this.onPostFixIconClick, this.enabled, this.focus});

  @override
  State<AppCouponField> createState() => _AppCouponFieldState();
}

class _AppCouponFieldState extends State<AppCouponField> {
  late TextEditingController _controller;

  @override
  void initState() {
    _controller =
        widget.controller ?? TextEditingController(text: widget.initialValue);
    super.initState();
  }

  @override
  void dispose() {
   // _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onTap: () {
        if (widget.onClick != null) {
          widget.onClick!();
        }
      },
      focusNode: widget.focus,
      enabled: widget.enabled ?? true,
      keyboardType: widget.inputType,
      textInputAction: widget.inputAction,
      minLines: 1,
      maxLines:1,
      maxLength: widget.maxLength,
      readOnly: widget.applied,
      inputFormatters: widget.inputFormats,
      controller: _controller,
      style: Theme.of(context).textTheme.labelMedium?.copyWith(color: widget.applied ? appWhite : appBlack),
      onChanged: (value) {
        // var value = _editingController.value.text;
        if (widget.onUpdateInput != null) {
          widget.onUpdateInput!(_controller.value.text);
        }
      },
      decoration: InputDecoration(
        isDense: true,
        counterText: "",
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        suffixIcon: widget.applied ? InkWell(
                    onTap: () => widget.onPostFixIconClick != null ? widget.onPostFixIconClick!() : null,
                    child: Padding(
                      padding: const EdgeInsets.only(right: 14.0),
                      child: SvgPicture.asset(
                        Assets.iconsCrossOutlined,
                        colorFilter: ColorFilter.mode(
                            widget.postFixIconColor ?? appWhite,
                            BlendMode.srcIn),
                        width: 28,
                        height: 24,
                        fit: BoxFit.fill,
                      ),
                    ),
                  ) : null,
        suffixIconConstraints: const BoxConstraints(
            maxWidth: 36, maxHeight: 36, minWidth: 20, minHeight: 20),
        prefixIconColor: appGray,
        suffixIconColor: appSlate,
        fillColor: widget.applied ? appBlue : appSlate,
        focusColor: appSlate,
        filled: true,
        hintText: "${AppLocalizations.of(context)?.enterCouponCode}",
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
