import 'package:autorent/app/res/colors.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:data/lib.dart';
import 'package:flutter/material.dart';

class ItemCarDetail extends StatelessWidget {
  final String title;
  final String imageUrl;

  const ItemCarDetail({super.key, required this.title, required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 80,
      width: 80,
      child: Card(
        color: appSlate,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
        elevation: 0,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Image.network(
                "$baseUrlWithProtocol/$imageUrl",
                width: 30,
                height: 30,
                fit: BoxFit.cover,
              ),
              4.height,
              Text(
                title.replaceAll(" ", "\n"),
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.labelSmall,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
