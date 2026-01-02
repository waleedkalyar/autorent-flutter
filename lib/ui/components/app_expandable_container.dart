import 'package:autorent/ui/screens/main/carrent/sheets/pay_methods/vm/payment_methods_view_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AppExpandableContainer extends StatefulWidget {
  final Widget header; // Custom header widget
  final Widget? child; // Child content to expand/collapse
  final Duration duration;
  final bool isSelected;
 final int index;
  final Function onHeaderClick;

  const AppExpandableContainer({
    super.key,
    required this.header,
    required this.child,
    this.isSelected = false,
    this.duration = const Duration(milliseconds: 300), required this.onHeaderClick, required this.index,
  });

  @override
  State<AppExpandableContainer> createState() => _AppExpandableContainerState();
}

class _AppExpandableContainerState extends State<AppExpandableContainer> {
  bool _expanded = false;

  late PaymentMethodsViewModel _paymentMethodsViewModel;

  @override
  void initState() {
    _paymentMethodsViewModel = context.read<PaymentMethodsViewModel>();
    _expanded = widget.isSelected;
    _paymentMethodsViewModel.addListener(_onSelectionIndexChanged);
    super.initState();
  }

  @override
  void dispose() {
    _paymentMethodsViewModel.removeListener(_onSelectionIndexChanged);
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Header (always visible)
        GestureDetector(
          onTap: () => widget.onHeaderClick(),
          child: widget.header,
        ),

        // Animated child (visible only when expanded)
        AnimatedCrossFade(
          firstChild: Container(),

          secondChild:  widget.child ?? const SizedBox.shrink(),
          crossFadeState:
          _expanded ? CrossFadeState.showSecond : CrossFadeState.showFirst,
          duration: widget.duration,
        ),
      ],
    );
  }

  void _onSelectionIndexChanged() {
    final selected = context.read<PaymentMethodsViewModel>().selected == widget.index;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        setState(() {
          _expanded = selected;
        });
      }
    });
  }
}
