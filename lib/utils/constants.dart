import 'package:flutter/material.dart';

// --- 1. Breakpoint Values ---
// Define screen width thresholds for switching layouts.
const int mobileBreakpoint = 600;  // Devices up to 600px are considered mobile
const int tabletBreakpoint = 1000; // Devices between 600px and 1000px are tablet

// Define double versions for clean comparison in LayoutBuilder/MediaQuery
const double kMobileBreak = mobileBreakpoint * 1.0;
const double kTabletBreak = tabletBreakpoint * 1.0;

// --- 2. Color Palette ---
// Background: darkish red/maroon color
const Color kBackgroundColor = Color(0xFF1E0707); // A deep, dark maroon

// Primary Color: span texts and highlights (Green)
const Color kPrimaryColor = Color(0xFF4CAF50); // A vibrant green

// Text Color: normal body text (White)
const Color kTextColor = Colors.white; 

// Accent Color: used for hover/secondary highlights (Lighter Green)
const Color kAccentColor = Color(0xFF81C784); 

// --- 3. Spacing and Design Constants ---
const double kDefaultPadding = 20.0;
const double kMaxBodyWidth = 1200.0; // Max width for content on desktop
