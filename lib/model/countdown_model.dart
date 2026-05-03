import 'dart:async';

import 'package:flutter/material.dart';
import 'package:kisan_lite/providers/webinar_provider.dart';
import 'package:provider/provider.dart';

import '../helpers/time_difference.dart';

/// Used to store the current and next diff used to schedule the ticking animation
class Countdown {
  Countdown({
    required this.currentDiff,
    required this.nextDiff,
  });
  final TimeDifference currentDiff;
  final TimeDifference nextDiff;
}

class CountdownModel {
  CountdownModel({required this.scheduledTime, required this.context}) {
    _diff = _calculateDiff(scheduledTime);
    _streamController.add(_diff);

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      _diff = _calculateDiff(scheduledTime);
      _streamController.add(_diff);
      if (_diff.currentDiff.isEmpty || _diff.nextDiff.isEmpty) {
        if (timer.isActive) {
          timer.cancel();
          if (context.read<WebinarProvider>().webinarData!.status !=
              'completed') {
            context.read<WebinarProvider>().setWebinarState('live');
          }
        }
      }
    });
  }

  final DateTime scheduledTime;
  final BuildContext context;

  Timer? _timer;
  Countdown _diff = Countdown(
    currentDiff: const TimeDifference(
      days: 0,
      hours: 0,
      minutes: 0,
      seconds: 0,
    ),
    nextDiff: const TimeDifference(days: 0, hours: 0, minutes: 0, seconds: 0),
  );
  final _streamController = StreamController<Countdown>.broadcast();

  Stream<Countdown> get stream => _streamController.stream;

  Countdown _calculateDiff(DateTime end) {
    final now = DateTime.now();
    final current = end.difference(now);
    final next = (end.subtract(const Duration(seconds: 1)).difference(now)) <
            Duration.zero
        ? Duration.zero
        : (end.subtract(const Duration(seconds: 1)).difference(now));
    final currentDiff = TimeDifference.from(current);
    final nextDiff = TimeDifference.from(next);
    return Countdown(
      currentDiff: currentDiff,
      nextDiff: nextDiff,
    );
  }

  void dispose() {
    _timer?.cancel();
    _streamController.close();
  }
}
