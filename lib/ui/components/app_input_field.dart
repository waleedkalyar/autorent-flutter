import 'package:autorent/app/res/colors.dart';
import 'package:autorent/generated/assets.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';

class AppInputField extends StatefulWidget {
  final Function? onClick;
  final bool readOnly;
  final String hintText;
  final String? prefixIcon;
  final Widget? prefixWidget;
  final String? postfixIcon;
  final Color? postFixIconColor;
  final bool isPassword;
  final TextInputType? inputType;
  final int? minLines;
  final int? maxLines;
  final TextInputAction? inputAction;
  final Function(String value)? onUpdateInput;
  final String? error;
  final int? maxLength;
  final String? initialValue;
  final TextEditingController? controller;
  final List<TextInputFormatter>? inputFormats;
  final Function? onPostFixIconClick;
  final bool? enabled;
  final FocusNode? focus;

  const AppInputField(
      {super.key,
      this.onClick,
      this.readOnly = false,
      this.hintText = "Hint",
      this.prefixIcon,
      this.initialValue,
      this.isPassword = false,
      this.inputType = TextInputType.text,
      this.minLines = 1,
      this.maxLines = 1,
      this.inputAction = TextInputAction.next,
      this.onUpdateInput,
      this.error,
      this.inputFormats,
      this.controller,
      this.postfixIcon,
      this.prefixWidget,
      this.maxLength,
      this.postFixIconColor,
      this.onPostFixIconClick, this.enabled, this.focus});

  @override
  State<AppInputField> createState() => _AppInputFieldState();
}

class _AppInputFieldState extends State<AppInputField> {
  late bool _passwordVisible;

  late TextEditingController _controller;

  @override
  void initState() {
    _controller =
        widget.controller ?? TextEditingController(text: widget.initialValue);
    _passwordVisible = false;
    super.initState();
  }

  @override
  void dispose() {
   // _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextFormField(
          onTap: () {
            if (widget.onClick != null) {
              widget.onClick!();
            }
          },
          focusNode: widget.focus,
          enabled: widget.enabled ?? true,
          keyboardType: widget.inputType,
          textInputAction: widget.inputAction,
          minLines: widget.minLines,
          maxLines: widget.maxLines,
          maxLength: widget.maxLength,
          readOnly: widget.readOnly,
          inputFormatters: widget.inputFormats,
          obscureText: widget.isPassword && !_passwordVisible,
          controller: _controller,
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
            prefixIcon: Padding(
              padding: 8.horizontalPadding,
              child: widget.prefixIcon != null
                  ? Row(
                      children: [
                        SvgPicture.asset(
                          widget.prefixIcon!,
                          colorFilter:
                               ColorFilter.mode(widget.enabled == false ? appGray  :appBlack, BlendMode.srcIn),
                          width: 20,
                          height: 20,
                          fit: BoxFit.fill,
                        ),
                        widget.prefixWidget != null ? 8.width : 0.width,
                        widget.prefixWidget ?? 0.width
                      ],
                    )
                  : null,
            ),
            suffixIcon: widget.isPassword
                ? InkWell(
                    customBorder: const CircleBorder(),
                    onTap: () => setState(() {
                      _passwordVisible = !_passwordVisible;
                    }),
                    child: Padding(
                      padding: 8.horizontalPadding,
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 300),
                        child: SvgPicture.asset(
                          _passwordVisible
                              ? Assets.iconsEyeOpenOutlined
                              : Assets.iconsEyeClosedOutlined,
                          colorFilter: ColorFilter.mode(
                              widget.postFixIconColor ?? appBlack,
                              BlendMode.srcIn),
                          width: 20,
                          height: 18,
                          fit: BoxFit.fill,
                        ),
                      ),
                    ),
                  )
                : widget.postfixIcon != null
                    ? InkWell(
                        onTap: () => widget.onPostFixIconClick != null ? widget.onPostFixIconClick!() : null,
                        child: Padding(
                          padding: const EdgeInsets.only(right: 14.0),
                          child: SvgPicture.asset(
                            widget.postfixIcon!,
                            colorFilter: ColorFilter.mode(
                                widget.postFixIconColor ?? appGray,
                                BlendMode.srcIn),
                            width: 28,
                            height: 24,
                            fit: BoxFit.fill,
                          ),
                        ),
                      )
                    : null,
            prefixIconConstraints: BoxConstraints(
                maxWidth: widget.prefixWidget != null ? 85 : 36,
                maxHeight: 36,
                minWidth: widget.prefixWidget != null ? 25 : 20,
                minHeight: 20),
            suffixIconConstraints: const BoxConstraints(
                maxWidth: 36, maxHeight: 36, minWidth: 20, minHeight: 20),
            prefixIconColor: appGray,
            suffixIconColor: appSlate,
            fillColor: appSlate,
            focusColor: appSlate,
            filled: true,
            hintText: widget.hintText,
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
        ),
        widget.error != null ? 4.height : 0.height,
        // widget.error != null
        //  ?
        Text(
          widget.error != null ? widget.error.toString() : "",
          style:
              Theme.of(context).textTheme.labelMedium?.copyWith(color: appRed),
        )
        //: 0.height
      ],
    );
  }
}
