import 'package:autorent/app/res/colors.dart';
import 'package:flutter/material.dart';

class LabelChips extends StatefulWidget {
  final List<String> labels;
  final List<String>? icons;
  final Color color;

  const LabelChips(
      {super.key, required this.labels, this.color = appBlue, this.icons});

  @override
  State<LabelChips> createState() => _DealChipsState();
}

class _DealChipsState extends State<LabelChips> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 30,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        shrinkWrap: true,
        itemBuilder: (ctx, index) {
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 12,vertical: 2),
            margin: const EdgeInsets.symmetric(horizontal: 4),
            transform: Matrix4.translationValues(-4.0, 0.0, 0.0),
            decoration: BoxDecoration(color: appBlue10, borderRadius: BorderRadius.circular(8)),
            child: Center(
              child: Text(
                widget.labels[index],
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: widget.color, fontWeight: FontWeight.w600),
              ),
            ),);

          //   RawChip(
          //     avatar: widget.icons?.isNotEmpty == true ? Image.network(
          //      "$baseUrlWithProtocol/${widget.icons![index].toString()}" ,
          //       width: 18,
          //       height: 18,
          //       color: appBlack,
          //     ): null,
          //     visualDensity: const VisualDensity(horizontal: -2, vertical: -4),
          //     label:
          //     labelStyle: Theme.of(context)
          //         .textTheme
          //         .labelSmall
          //         ?.copyWith(color: appBlue),
          //     padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          //     shape: RoundedRectangleBorder(
          //         borderRadius: BorderRadius.circular(4)),
          //   ),
          // );
        },
        itemCount: widget.labels.length,
      ),
    );
  }
}
