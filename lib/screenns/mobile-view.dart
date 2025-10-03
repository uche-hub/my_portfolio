import 'package:flutter/material.dart';
import '../utils/constants.dart';

/// The simplified layout designed for small mobile screens (under 600px).
class MobileView extends StatelessWidget {
  const MobileView({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(kDefaultPadding),
        child: Column(
          children: [
            // Placeholder for Intro Section (Simplified for mobile)
            Container(
              height: 500,
              alignment: Alignment.center,
              child: Text(
                "Uchenna Ndukwe\n[Mobile View: Intro Section]",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 32, color: kPrimaryColor),
              ),
            ),
            // Placeholder for Projects Section
            Container(
              height: 600,
              padding: const EdgeInsets.symmetric(vertical: kDefaultPadding),
              color: Colors.white12,
              alignment: Alignment.center,
              child: const Text(
                "[Mobile View: Projects Section]",
                style: TextStyle(fontSize: 24),
              ),
            ),
            // Placeholder for Contact Section
             Container(
              height: 300,
              alignment: Alignment.center,
              child: const Text(
                "[Mobile View: Contact Section]",
                style: TextStyle(fontSize: 24),
              ),
            ),
            // TODO: Add other sections
          ],
        ),
      ),
    );
  }
}
