import 'package:flutter/material.dart';
import '../constants.dart';

class EventFancyTile extends StatelessWidget {
  const EventFancyTile({
    super.key,
    required this.onTap,
    this.tileColor = green,
    required this.leadingIconWidget,
    required this.tktCntText,
    required this.eventCntText,
    required this.trailingWidgetText,
  });

  final VoidCallback onTap;
  final Color? tileColor;
  final Widget leadingIconWidget;
  final String tktCntText;
  final String eventCntText;
  final String trailingWidgetText;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        color: tileColor,
        padding: const EdgeInsets.only(
          left: defaultPadding / 2,
          right: defaultPadding / 2,
          top: defaultPadding / 2,
          bottom: defaultPadding / 2,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            leadingIconWidget,
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'You have',
                  style: TextStyle(
                    color: white,
                    fontSize: 12,
                  ),
                ),
                Text(
                  tktCntText,
                  style: const TextStyle(
                    color: white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  eventCntText,
                  style: const TextStyle(
                    color: white,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
            Container(
              width: MediaQuery.of(context).size.width / 3.5,
              padding: const EdgeInsets.all(defaultPadding / 3),
              decoration: BoxDecoration(
                color: white,
                borderRadius: BorderRadius.circular(defaultBorderRadius),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    '$trailingWidgetText >',
                    style: const TextStyle(
                      color: green,
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

enum EventTileType {
  unassigned,
  invite,
}
