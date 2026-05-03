import 'package:flutter/material.dart';
import 'package:kisan_lite/widgets/animated_number.dart';
import 'package:kisan_lite/widgets/white_text.dart';

import '../helpers/time_segment.dart';

class TimeSegment extends StatefulWidget {
  TimeSegment({
    super.key,
    required this.time,
    required this.label,
    this.animated = false,
    this.leftAnimation,
    this.rightAnimation,
    this.middleAnimation,
    this.segmentType = SegmentType.unknown,
  }) {
    if (animated) {
      assert(time.length == 3 || time.length == 2);
      assert(leftAnimation != null);
      assert(rightAnimation != null);
      if (time.length == 3) assert(middleAnimation != null);
    }
  }

  final String time;
  final String label;
  final bool animated;
  final SegmentType segmentType;
  final AnimationController? leftAnimation;
  final AnimationController? rightAnimation;
  final AnimationController? middleAnimation;

  @override
  State<TimeSegment> createState() => _TimeSegmentState();
}

class _TimeSegmentState extends State<TimeSegment> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        widget.animated &&
                widget.rightAnimation != null &&
                widget.middleAnimation != null
            ? widget.label == "DAYS" || widget.label == "DAY"
                ? Row(
                    children: [
                      if (!widget.time.startsWith("0"))
                        AnimatedNumber(
                          number: int.tryParse(widget.time[0])!,
                          animationController: widget.leftAnimation!,
                          digitType:
                              _segmentToDigitType(widget.segmentType, "left"),
                        ),
                      if (!widget.time.startsWith("00"))
                        AnimatedNumber(
                          number: int.tryParse(widget.time[1])!,
                          animationController: widget.middleAnimation!,
                          digitType:
                              _segmentToDigitType(widget.segmentType, "middle"),
                        ),
                      AnimatedNumber(
                        number: int.tryParse(widget.time[2])!,
                        animationController: widget.rightAnimation!,
                        digitType:
                            _segmentToDigitType(widget.segmentType, "right"),
                      ),
                      WText(
                        '  ${widget.label.toLowerCase()} to go',
                      ),
                    ],
                  )
                : const SizedBox.shrink()
            : widget.animated && widget.rightAnimation != null
                ? widget.label == "HOURS" || widget.label == "HOUR"
                    ? Row(
                        children: [
                          if (!widget.time.startsWith("0"))
                            AnimatedNumber(
                              number: int.tryParse(widget.time[0])!,
                              animationController: widget.leftAnimation!,
                              digitType: _segmentToDigitType(
                                  widget.segmentType, "left"),
                            ),
                          AnimatedNumber(
                            number: int.tryParse(widget.time[1])!,
                            animationController: widget.rightAnimation!,
                            digitType: _segmentToDigitType(
                                widget.segmentType, "right"),
                          ),
                          WText(
                            '  ${widget.label.toLowerCase()} to go',
                          ),
                        ],
                      )
                    : Row(
                        children: [
                          AnimatedNumber(
                            number: int.tryParse(widget.time[0])!,
                            animationController: widget.leftAnimation!,
                            digitType:
                                _segmentToDigitType(widget.segmentType, "left"),
                          ),
                          AnimatedNumber(
                            number: int.tryParse(widget.time[1])!,
                            animationController: widget.rightAnimation!,
                            digitType: _segmentToDigitType(
                                widget.segmentType, "right"),
                          ),
                        ],
                      )
                : Text(
                    widget.time,
                    style: const TextStyle(
                      fontSize: 16,
                      height: 1,
                      color: Colors.black54,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
      ],
    );
  }

  SegmentDigitType _segmentToDigitType(
    SegmentType segmentType,
    String position,
  ) {
    if (position != "left" && position != "right" && position != "middle") {
      throw ArgumentError("Invalid position");
    }

    final isLeft = position == "left";
    switch (segmentType) {
      case SegmentType.days:
        return isLeft ? SegmentDigitType.daysTens : SegmentDigitType.daysOnes;
      case SegmentType.hours:
        return isLeft ? SegmentDigitType.hoursTens : SegmentDigitType.hoursOnes;
      case SegmentType.minutes:
        return isLeft
            ? SegmentDigitType.minutesTens
            : SegmentDigitType.minutesOnes;
      case SegmentType.seconds:
        return isLeft
            ? SegmentDigitType.secondsTens
            : SegmentDigitType.secondsOnes;
      default:
        return SegmentDigitType.unknown;
    }
  }
}
