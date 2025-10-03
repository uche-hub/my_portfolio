import 'package:flutter/material.dart';
import 'package:uchenna_portfolio/widgets/header/nav_item.dart';

import '../../utils/constants.dart';

class NavItemState extends State<NavItem> {
  bool _isHovering = false;

  @override
  Widget build(BuildContext context) {
    // Determine base and hover colors
    final Color color = widget.isActive ? kPrimaryColor : kTextColor.withValues(alpha: 0.8);
    final Color hoverColor = kPrimaryColor; // Green hover effect

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (event) => setState(() => _isHovering = true),
      onExit: (event) => setState(() => _isHovering = false),
      child: InkWell(
        onTap: widget.onTap,
        // Using MouseRegion/InkWell for better desktop interaction
        hoverColor: Colors.transparent, 
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 8.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                widget.title,
                style: TextStyle(
                  // Text color changes on hover/active
                  color: _isHovering || widget.isActive ? hoverColor : color,
                  fontWeight: FontWeight.w500,
                  fontSize: 16,
                  // Smooth transition for color change
                  height: 1.5,
                ),
              ),
              // Animated underline indicator for active/hover state
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                height: 2,
                // Full width on hover/active, 0 otherwise
                width: (_isHovering || widget.isActive) ? 25 : 0, 
                color: hoverColor,
                margin: const EdgeInsets.only(top: 4),
              ),
            ],
          ),
        ),
      ),
    );
  }
}