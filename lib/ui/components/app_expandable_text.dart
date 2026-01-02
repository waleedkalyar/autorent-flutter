import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:autorent/app/res/colors.dart';

class AppExpandableText extends StatefulWidget {
  final String text;
  final TextStyle? style;
  final int trimLines;
  final String seeMoreText;
  final String seeLessText;
  final TextStyle linkStyle;

  const AppExpandableText({
    super.key,
    required this.text,
    this.style,
    this.trimLines = 2,
    this.seeMoreText = " See more",
    this.seeLessText = " See less",
    this.linkStyle = const TextStyle(color: appBlue),
  });

  @override
  State<AppExpandableText> createState() => _AppExpandableTextState();
}

class _AppExpandableTextState extends State<AppExpandableText> {
  bool _isExpanded = false;
  bool _isOverflowing = false;

  void _toggleExpanded() {
    setState(() {
      _isExpanded = !_isExpanded;
    });
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Check if text overflows
        final textPainter = TextPainter(
          text: TextSpan(text: widget.text, style: widget.style),
          maxLines: widget.trimLines,
          textDirection: TextDirection.ltr,
        )..layout(maxWidth: constraints.maxWidth);

        _isOverflowing = textPainter.didExceedMaxLines;

        return GestureDetector(
          onTap: _toggleExpanded, // tap anywhere to expand/collapse
          behavior: HitTestBehavior.translucent,
          child: RichText(
            text: TextSpan(
              style: widget.style,
              children: [
                TextSpan(
                  text: _isExpanded
                      ? widget.text
                      : _getCollapsedText(widget.text, constraints.maxWidth),
                ),
                if (_isOverflowing || _isExpanded)
                  TextSpan(
                    text: _isExpanded ? widget.seeLessText : widget.seeMoreText,
                    style: widget.linkStyle,
                    recognizer: TapGestureRecognizer()..onTap = _toggleExpanded,
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  String _getCollapsedText(String text, double maxWidth) {
    if (!_isOverflowing) return text;

    final tp = TextPainter(
      text: TextSpan(text: text, style: widget.style),
      maxLines: widget.trimLines,
      textDirection: TextDirection.ltr,
    )..layout(maxWidth: maxWidth);

    // Find where text ends before overflow
    int endIndex = tp.getPositionForOffset(
      Offset(maxWidth, tp.preferredLineHeight * widget.trimLines),
    ).offset;

    return text.substring(0, endIndex).trimRight() + "...";
  }
}
