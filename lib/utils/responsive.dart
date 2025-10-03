import 'package:flutter/material.dart';
import 'constants.dart'; // Imports the defined breakpoint constants

/// A utility class to help determine the current device type based on screen size.
class Responsive {
  // Private constructor to prevent instantiation of the utility class.
  const Responsive._();

  /// Checks if the current screen width is less than the mobile breakpoint (600px).
  static bool isMobile(BuildContext context) =>
      MediaQuery.of(context).size.width < kMobileBreak;

  /// Checks if the current screen width is between the mobile (600px) and tablet (1000px) breakpoints.
  static bool isTablet(BuildContext context) =>
      MediaQuery.of(context).size.width >= kMobileBreak &&
      MediaQuery.of(context).size.width < kTabletBreak;

  /// Checks if the current screen width is greater than or equal to the tablet breakpoint (1000px).
  /// This is considered the desktop view.
  static bool isDesktop(BuildContext context) =>
      MediaQuery.of(context).size.width >= kTabletBreak;
}
