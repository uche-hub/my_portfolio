import 'package:flutter/material.dart';

import '../utils/constants.dart';
import '../widgets/header/nav_bar.dart';
import '../widgets/mobile_drawer.dart';
import 'destop_view.dart';
import 'mobile-view.dart';
import 'tablet_view.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // State variable to track the currently visible section for highlighting the NavBar link
  String _activeSection = 'Home'; 

  // Function to handle the Contact button tap
  void _handleContactTap() {
    // TODO: Implement logic to scroll to the Contact section or open a modal
    print('Contact button tapped!');
  }

  // TODO: Add a ScrollController and Listener to update _activeSection based on scroll position

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // The NavBar acts as the sticky AppBar
      appBar: NavBar(
        activeSection: _activeSection,
        onContactTap: _handleContactTap,
      ),
      // For mobile, this will open when the menu icon is tapped
      endDrawer: const MobileDrawer(), 
      
      // Main content body
      body: LayoutBuilder(
        builder: (context, constraints) {
          // Determine which view to show based on the width constraint
          if (constraints.maxWidth >= kTabletBreak) {
            // Large screen, show full desktop layout (1000px+)
            return const DesktopView();
          } else if (constraints.maxWidth >= kMobileBreak) {
            // Medium screen, show tablet-optimized layout (600px - 1000px)
            return const TabletView(); 
          } else {
            // Small screen, show mobile-optimized layout (under 600px)
            return const MobileView();
          }
        },
      ),
    );
  }
}