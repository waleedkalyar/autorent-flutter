import 'package:autorent/app/res/colors.dart';
import 'package:flutter/material.dart';

class AppOutlinedButton extends StatelessWidget {
  final VoidCallback onPressed;
  final Widget child;
  final Color color;
  final double width;
  final double height;
  final int elevation;
  final double borderStroke;
  const AppOutlinedButton({super.key,
    required this.child,
    this.color = appBlack,
    this.width = double.infinity,
    this.height = 40.0,
    this.elevation = 0,
    this.borderStroke = 1,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
          borderRadius: const BorderRadius.all(Radius.circular(6)),
          color: Colors.transparent,
          border: Border.all(color: color, width: borderStroke),
          boxShadow: elevation > 0
              ? [
            BoxShadow(
              color: (Colors.grey[500])!,
              offset: const Offset(0.0, 1.5),
              blurRadius: 1.5,
            ),
          ]
              : null),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
            onTap: onPressed,
            child: Center(
              child: child,
            )),
      ),
    );
  }
}
