import 'package:flutter/material.dart';
import 'package:kisan_lite/widgets/time_segment.dart';
import 'package:kisan_lite/widgets/white_text.dart';

import '../helpers/time_segment.dart';
import '../model/countdown_model.dart';

class AnimatedCountdown extends StatelessWidget {
  const AnimatedCountdown({
    super.key,
    required this.countdown,
    required this.hoursAnimation,
    required this.minutesAnimation,
    required this.secondsAnimation,
    required this.daysAnimation,
  });

  final CountdownModel countdown;
  final List<AnimationController> hoursAnimation;
  final List<AnimationController> minutesAnimation;
  final List<AnimationController> secondsAnimation;
  final List<AnimationController> daysAnimation;

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<Countdown>(
      stream: countdown.stream,
      builder: (context, snapshot) {
        if (!snapshot.hasData) return Container();
        final currentDiff = snapshot.data!.currentDiff;
        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            currentDiff.days > 0
                ? TimeSegment(
                    time: currentDiff.days.toString().padLeft(3, '0'),
                    label: currentDiff.days > 1 ? "DAYS" : "DAY",
                    animated: true,
                    leftAnimation: daysAnimation[0],
                    middleAnimation: daysAnimation[1],
                    rightAnimation: daysAnimation[2],
                    segmentType: SegmentType.days,
                  )
                : currentDiff.hours > 0
                    ? TimeSegment(
                        time: currentDiff.hours.toString().padLeft(2, '0'),
                        label: currentDiff.hours > 1 ? "HOURS" : "HOUR",
                        animated: true,
                        leftAnimation: hoursAnimation[0],
                        rightAnimation: hoursAnimation[1],
                        segmentType: SegmentType.hours,
                      )
                    : Row(
                        children: [
                          TimeSegment(
                            time:
                                currentDiff.minutes.toString().padLeft(2, '0'),
                            label: "MINUTES",
                            animated: true,
                            leftAnimation: minutesAnimation[0],
                            rightAnimation: minutesAnimation[1],
                            segmentType: SegmentType.minutes,
                          ),
                          const WText(" : "),
                          TimeSegment(
                            time:
                                currentDiff.seconds.toString().padLeft(2, '0'),
                            label: "SECONDS",
                            animated: true,
                            leftAnimation: secondsAnimation[0],
                            rightAnimation: secondsAnimation[1],
                            segmentType: SegmentType.seconds,
                          ),
                          const WText(
                            '  minutes to go',
                          )
                        ],
                      ),
          ],
        );
      },
    );
  }
}
