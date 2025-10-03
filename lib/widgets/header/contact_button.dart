import 'package:flutter/material.dart';

import '../../utils/constants.dart';

class ContactButton extends StatefulWidget {
  final VoidCallback onTap;

  const ContactButton({super.key, required this.onTap});

  @override
  State<ContactButton> createState() => _ContactButtonState();
}

class _ContactButtonState extends State<ContactButton> {
  bool _isHovering = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (event) => setState(() => _isHovering = true),
      onExit: (event) => setState(() => _isHovering = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          // Padding to make the button look substantial
          padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30), // Rounded corners
            // Border color and width animation
            border: Border.all(
              color: _isHovering ? kPrimaryColor : kTextColor.withValues(alpha: 0.5),
              width: 1.5,
            ),
            // Background color fill on hover
            color: _isHovering ? kPrimaryColor.withValues(alpha: 0.1) : Colors.transparent,
            // Subtle shadow on hover for a lift effect
            boxShadow: _isHovering
                ? [
                    BoxShadow(
                      color: kPrimaryColor.withValues(alpha:0.4),
                      blurRadius: 10,
                      offset: const Offset(0, 0),
                    ),
                  ]
                : [],
          ),
          child: Text(
            'Contact',
            style: TextStyle(
              // Text color changes on hover
              color: _isHovering ? kPrimaryColor : kTextColor,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ),
      ),
    );
  }
}
