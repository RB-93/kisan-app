import 'package:flutter/material.dart';
// import 'package:universal_html/js.dart';

class SizeConfig {
  static void initialise(BuildContext context) {
    width = MediaQuery.of(context).size.width;
    height = MediaQuery.of(context).size.height;
    textScaleFactor = MediaQuery.of(context).textScaler.scale(16);
    orientation = MediaQuery.of(context).orientation;
  }

  static late double width;
  static late double height;
  static late double textScaleFactor;
  static late Orientation orientation;

  static bool get isMobile {
    if (width <= Mobile.maxWidth) {
      return true;
    }
    return false;
  }

  static bool get isTablet {
    if (width <= Tablet.maxWidth && width > Mobile.maxWidth) {
      return true;
    }
    return false;
  }

  static bool get isTabletOrPhone {
    if (isMobile || isTablet) {
      return true;
    }
    return false;
  }

  static bool get isLaptop {
    if (width <= Laptop.maxWidth && width > Tablet.maxWidth) {
      return true;
    }
    return false;
  }

  static bool get isDesktop {
    if (width > Laptop.maxWidth) {
      return true;
    }
    return false;
  }
}

class Mobile {
  static double maxWidth = 480;
  static double minWidth = 300;
}

class Tablet {
  static double maxWidth = 600;
}

class Laptop {
  static double maxWidth = 1024;
}

class Desktop {
  static double maxWidth = 1200;
}
