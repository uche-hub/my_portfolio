import 'package:flutter/material.dart';
import 'package:uchenna_portfolio/widgets/header/nav_item_state.dart';

class NavItem extends StatefulWidget {
  final String title;
  final bool isActive;
  final VoidCallback onTap;

  const NavItem({super.key, 
    required this.title,
    required this.isActive,
    required this.onTap,
  });

  @override
  State<NavItem> createState() => NavItemState();
}