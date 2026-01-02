import 'package:autorent/app/res/colors.dart';
import 'package:autorent/ui/screens/main/bookings/extra/vm/booking_extra_time_view_model.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ExtraIncrementalView extends StatefulWidget {
  const ExtraIncrementalView({super.key});

  @override
  State<ExtraIncrementalView> createState() => _ExtraIncrementalViewState();
}

class _ExtraIncrementalViewState extends State<ExtraIncrementalView> {
  int _extraDuration = 1;

  @override
  Widget build(BuildContext context) {
    return Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      IconButton(
          onPressed: () {
            if (_extraDuration > 1) {
              setState(() {
                _extraDuration--;
              });
              context.read<BookingExtraTimeViewModel>().setDuration(_extraDuration);
            } else {
              context.showSnack(message: "Extra duration can't be less than 1");
            }
          },
          icon: const Icon(
            Icons.remove_circle_outline_rounded,
            size: 22,
          )),
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
        decoration: BoxDecoration(
          border: Border.all(color: appGrayLight, width: 1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(
          child: Consumer<BookingExtraTimeViewModel>(
            builder: (_,viewModel,__) {
              _extraDuration = viewModel.duration;
              return Text(
                "+${viewModel.duration}",
                style: Theme.of(context)
                    .textTheme
                    .headlineMedium
                    ?.copyWith(fontWeight: FontWeight.w600, fontSize: 16),
              );
            }
          ),
        ),
      ),
      IconButton(
          onPressed: () {
            setState(() {
              _extraDuration++;
            });
            context.read<BookingExtraTimeViewModel>().setDuration(_extraDuration);
          },
          icon: const Icon(
            Icons.add_circle_outline_rounded,
            size: 22,
          ))
    ]);
  }
}
