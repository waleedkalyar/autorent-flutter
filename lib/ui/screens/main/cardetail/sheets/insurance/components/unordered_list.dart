import 'package:flutter/material.dart';

class UnorderedList extends StatelessWidget {
  final TextStyle style;
  final List<String> texts;

  const UnorderedList({super.key, required this.texts, required this.style});

  @override
  Widget build(BuildContext context) {
    var widgetList = <Widget>[];
    for (var text in texts) {
      // Add list item
      widgetList.add(UnorderedListItem(
        text,
        style: style,
      ));
      // Add space between items
      widgetList.add(const SizedBox(height: 4.0));
    }

    return Column(children: widgetList);
  }
}

class UnorderedListItem extends StatelessWidget {
  final TextStyle style;

  const UnorderedListItem(this.text, {super.key, required this.style});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          "• ",
          style: style,
        ),
        Expanded(
          child: Text(
            text,
            style: style,
          ),
        ),
      ],
    );
  }
}
