import 'package:autorent/app/res/colors.dart';
import 'package:flutter/material.dart';

class AppFilledButton extends StatelessWidget {
  final Widget child;
  final Color color;
  final double width;
  final double height;
  final int elevation;
  final VoidCallback onPressed;

  const AppFilledButton({
    super.key,
    required this.child,
    this.color = appBlue,
    this.width = double.infinity,
    this.height = 45.0,
    this.elevation = 1,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: 40.0,
      decoration: BoxDecoration(
          borderRadius: const BorderRadius.all(Radius.circular(6)),
          color: color,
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
