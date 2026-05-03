import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:kisan_lite/constants.dart';

class AccountDeleteSuccess extends StatelessWidget {
  const AccountDeleteSuccess({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: green,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(
            'assets/icons/checkbox_circle.svg',
          ),
          const Padding(
            padding: EdgeInsets.symmetric(
              horizontal: defaultPadding * 2.5,
              vertical: defaultPadding,
            ),
            child: Text(
              "Your KISAN account has been successfully deleted",
              style: TextStyle(
                color: white,
                fontSize: 27,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}
