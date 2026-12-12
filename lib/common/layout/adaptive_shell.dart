import 'package:flutter/material.dart';
import '../../features/driver/presentation/view/driver_list_screen.dart';
import 'breakpoints.dart';

class AdaptiveShell extends StatelessWidget {
  const AdaptiveShell({super.key, required this.child});

  final Widget child;

  static const double _listWidth = 420;

  @override
  Widget build(BuildContext context) {
    if (!Breakpoints.isExpanded(context)) return child;
    return Row(
      children: [
        const SizedBox(width: _listWidth, child: DriverListScreen()),
        const VerticalDivider(width: 1),
        Expanded(child: child),
      ],
    );
  }
}
