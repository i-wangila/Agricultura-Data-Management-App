import 'package:flutter/material.dart';

class ResponsiveUtils {
  // Screen size breakpoints
  static const double mobileSmall = 320;
  static const double mobileMedium = 375;
  static const double mobileLarge = 414;
  static const double tablet = 768;
  static const double desktop = 1024;

  // Get screen width
  static double screenWidth(BuildContext context) {
    return MediaQuery.of(context).size.width;
  }

  // Get screen height
  static double screenHeight(BuildContext context) {
    return MediaQuery.of(context).size.height;
  }

  // Check if device is small mobile (< 360px)
  static bool isSmallMobile(BuildContext context) {
    return screenWidth(context) < 360;
  }

  // Check if device is mobile
  static bool isMobile(BuildContext context) {
    return screenWidth(context) < tablet;
  }

  // Check if device is tablet
  static bool isTablet(BuildContext context) {
    return screenWidth(context) >= tablet && screenWidth(context) < desktop;
  }

  // Check if device is desktop
  static bool isDesktop(BuildContext context) {
    return screenWidth(context) >= desktop;
  }

  // Get responsive font size
  static double fontSize(BuildContext context, double baseSize) {
    final width = screenWidth(context);
    if (width < 360) {
      return baseSize * 0.85; // Smaller for small phones
    } else if (width < 400) {
      return baseSize * 0.95; // Slightly smaller for medium phones
    } else if (width >= tablet) {
      return baseSize * 1.2; // Larger for tablets
    }
    return baseSize; // Default for standard phones
  }

  // Get responsive padding
  static double padding(BuildContext context, double basePadding) {
    final width = screenWidth(context);
    if (width < 360) {
      return basePadding * 0.75;
    } else if (width >= tablet) {
      return basePadding * 1.5;
    }
    return basePadding;
  }

  // Get responsive spacing
  static double spacing(BuildContext context, double baseSpacing) {
    final width = screenWidth(context);
    if (width < 360) {
      return baseSpacing * 0.75;
    } else if (width >= tablet) {
      return baseSpacing * 1.5;
    }
    return baseSpacing;
  }

  // Get grid cross axis count based on screen size
  static int getGridCrossAxisCount(
    BuildContext context, {
    int mobile = 2,
    int tablet = 3,
    int desktop = 4,
  }) {
    final width = screenWidth(context);
    if (width < 360) {
      return mobile; // Small phones
    } else if (width >= desktop) {
      return desktop;
    } else if (width >= tablet) {
      return tablet;
    }
    return mobile;
  }

  // Get responsive icon size
  static double iconSize(BuildContext context, double baseSize) {
    final width = screenWidth(context);
    if (width < 360) {
      return baseSize * 0.85;
    } else if (width >= tablet) {
      return baseSize * 1.3;
    }
    return baseSize;
  }

  // Get responsive card height
  static double cardHeight(BuildContext context, double baseHeight) {
    final width = screenWidth(context);
    if (width < 360) {
      return baseHeight * 0.85;
    } else if (width >= tablet) {
      return baseHeight * 1.2;
    }
    return baseHeight;
  }

  // Get safe area padding
  static EdgeInsets safeAreaPadding(BuildContext context) {
    return MediaQuery.of(context).padding;
  }

  // Get responsive value based on screen width
  static T responsiveValue<T>(
    BuildContext context, {
    required T mobile,
    T? tablet,
    T? desktop,
  }) {
    final width = screenWidth(context);
    if (width >= ResponsiveUtils.desktop && desktop != null) {
      return desktop;
    } else if (width >= ResponsiveUtils.tablet && tablet != null) {
      return tablet;
    }
    return mobile;
  }
}
