import 'package:flutter/material.dart';
import 'package:kisan_lite/constants.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class CentralProgressIndicator extends StatelessWidget {
  const CentralProgressIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: LoadingAnimationWidget.hexagonDots(
        color: green,
        size: 50,
      ),
    );
  }
}
