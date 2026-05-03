import 'package:flutter/material.dart';

class MyLinearIndicator extends StatelessWidget implements PreferredSizeWidget {
  const MyLinearIndicator({
    super.key,
    required this.show,
    this.bgColor,
    this.fgColor,
  });

  final bool show;

  final Color? bgColor;

  final Color? fgColor;

  @override
  Widget build(BuildContext context) {
    if (show) {
      return LinearProgressIndicator(
        backgroundColor: bgColor,
        color: fgColor,
      );
    } else {
      return const SizedBox();
    }
  }

  @override
  Size get preferredSize => const Size(
        double.infinity,
        2,
      );
}
