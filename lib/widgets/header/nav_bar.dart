import 'package:flutter/material.dart';
import 'package:uchenna_portfolio/widgets/header/contact_button.dart';
import 'package:uchenna_portfolio/widgets/header/nav_item.dart';
import '../../utils/constants.dart';
import '../../utils/responsive.dart';

// List of all navigation items (corresponds to the sections of the portfolio)
const List<String> navItems = [
  'Home',
  'About',
  'Portfolio',
  'Service',
  'Testimonials',
  'Blog',
];

/// The main Navigation Bar component for the portfolio site.
/// It uses PreferredSizeWidget to act as a proper AppBar replacement that is sticky.
class NavBar extends StatelessWidget implements PreferredSizeWidget {
  final String activeSection; // The currently active section for highlighting
  final VoidCallback onContactTap;
  
  // Define the height of the AppBar replacement
  @override
  Size get preferredSize => const Size.fromHeight(80.0);

  const NavBar({
    super.key,
    required this.activeSection,
    required this.onContactTap,
  });

  @override
  Widget build(BuildContext context) {
    // Determine the padding for the sides of the navigation bar based on screen size
    final double horizontalPadding = Responsive.isDesktop(context) ? kDefaultPadding * 3 : kDefaultPadding;

    return Container(
      // The background color ensures a seamless sticky look when used in Scaffold's appBar
      color: kBackgroundColor,
      padding: EdgeInsets.symmetric(
        horizontal: horizontalPadding, 
        vertical: kDefaultPadding / 2,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Left: Name/Logo (Always visible)
          _buildNameLogo(),

          // Center: Menu items (Desktop/Tablet only)
          if (!Responsive.isMobile(context))
            Expanded(child: _buildDesktopMenu()),

          // Right: Contact Button (Desktop/Tablet) or Menu icon (Mobile)
          if (Responsive.isMobile(context))
            IconButton(
              icon: const Icon(Icons.menu, color: kTextColor, size: 28),
              onPressed: () {
                // For Mobile: We need to open the Scaffold's End Drawer
                Scaffold.of(context).openEndDrawer();
              },
            )
          else
            _buildContactButton(),
        ],
      ),
    );
  }

  // --- Widget Builders ---

  /// Builds the "Uchenna Ndukwe" name/logo on the left.
  Widget _buildNameLogo() {
    return Padding(
      padding: const EdgeInsets.only(right: 40.0), // Space before menu
      child: Text(
        'Uchenna Ndukwe',
        style: TextStyle(
          color: kPrimaryColor, // Green text as requested
          fontSize: 24,
          fontWeight: FontWeight.w900,
          letterSpacing: 1.5,
        ),
      ),
    );
  }

  /// Builds the centered navigation links for desktop/tablet.
  Widget _buildDesktopMenu() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: navItems.map((item) => NavItem(
        title: item,
        // Check if the current item is the active section
        isActive: activeSection == item, 
        onTap: () {
          
          debugPrint('Navigating to $item');
        },
      )).toList(),
    );
  }

  /// Builds the Contact button with hover effect and custom styling.
  Widget _buildContactButton() {
    return ContactButton(onTap: onContactTap);
  }
}