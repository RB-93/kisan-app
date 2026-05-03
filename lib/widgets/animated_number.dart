import 'package:flutter/material.dart';
import 'package:kisan_lite/widgets/white_text.dart';

import '../helpers/time_difference.dart';
import '../helpers/time_segment.dart';

class AnimatedNumber extends StatelessWidget {
  const AnimatedNumber({
    super.key,
    required this.number,
    required this.animationController,
    required this.digitType,
  });

  final int number;
  final SegmentDigitType digitType;
  final AnimationController animationController;
  final int translationOffset = 100;

  @override
  Widget build(BuildContext context) {
    return ClipRect(
      child: Stack(
        alignment: Alignment.center,
        children: [
          AnimatedBuilder(
            animation: animationController,
            builder: (context, animatedWidget) {
              return Transform.translate(
                offset:
                    Offset(0, animationController.value * -translationOffset),
                child: animatedWidget,
              );
            },
            child: WText(
              number.toString(),
            ),
          ),
          AnimatedBuilder(
            animation: animationController,
            builder: (context, animatedWidget) {
              return Transform.translate(
                offset:
                    Offset(0, animationController.value * -translationOffset),
                child: animatedWidget,
              );
            },
            child: WText(
              number.toString(),
            ),
          ),
          AnimatedBuilder(
            animation: animationController,
            builder: (context, animatedWidget) {
              return Transform.translate(
                offset: Offset(
                  0,
                  animationController.value * -translationOffset +
                      translationOffset,
                ),
                child: animatedWidget,
              );
            },
            child: WText(
              TimeDifference.findPreviousTimeValue(number, digitType)
                  .toString(),
            ),
          ),
        ],
      ),
    );
  }
}
