import 'package:flutter/material.dart';

import '../utils/constants.dart';

class MobileDrawer extends StatelessWidget {
  const MobileDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: kBackgroundColor,
      child: ListView(
        padding: EdgeInsets.zero,
        children: const <Widget>[
          DrawerHeader(
            decoration: BoxDecoration(color: kPrimaryColor),
            child: Text('Navigation', style: TextStyle(color: kTextColor, fontSize: 24)),
          ),
          // TODO: Populate with NavItem-like list tiles
          ListTile(title: Text('Home')),
          ListTile(title: Text('About')),
        ],
      ),
    );
  }
}