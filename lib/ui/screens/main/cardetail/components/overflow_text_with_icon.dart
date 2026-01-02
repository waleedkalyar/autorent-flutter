import 'package:autorent/app/res/colors.dart';
import 'package:flutter/material.dart';

class OverflowTextWithIcon extends StatelessWidget {
  final String description;
  final GestureTapCallback onInfoTap;

  const OverflowTextWithIcon(
      {super.key, required this.description, required this.onInfoTap});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final textStyle = Theme.of(context).textTheme.bodySmall?.copyWith(
              fontSize: 11,
              color: appGray, // You can replace with appGray color
            );
        return Row(
          children: [
            Expanded(
              child: Text(
                description,
                maxLines: 2,
                softWrap: true,
                overflow: TextOverflow.ellipsis,
                style: textStyle,
              ),
            ),
            // Show info icon only if text is overflowing
            // if (_isTextOverflowing(description, context, constraints))
            //   InkWell(
            //     onTap: onInfoTap,
            //     child: const Padding(
            //       padding: EdgeInsets.all(4.0),
            //       child: Icon(
            //         Icons.info_outline,
            //         size: 16,
            //         color: appGreen, // You can replace with appGray color
            //       ),
            //     ),
            //   ),
          ],
        );
      },
    );
  }

  bool _isTextOverflowing(
      String text, BuildContext context, BoxConstraints constraints) {
    // You can check if the text is overflowing by comparing text width and available space
    final textPainter = TextPainter(
      text: TextSpan(
        text: text,
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
            fontSize: 11, color: appGray), // You can replace with appGray color
      ),
      maxLines: 2,
      textDirection: TextDirection.ltr,
    );
    textPainter.layout(maxWidth: constraints.maxWidth);
    return textPainter.didExceedMaxLines;
  }
}
