import 'package:flutter/material.dart';
import '../utils/constants.dart';

/// The full layout designed for large desktop screens.
class DesktopView extends StatelessWidget {
  const DesktopView({super.key});

  @override
  Widget build(BuildContext context) {
    // Center the content to a maximum body width for clean desktop presentation
    return Center(
      child: Container(
        constraints: const BoxConstraints(maxWidth: kMaxBodyWidth),
        // The main content will be a SingleChildScrollView containing all sections
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Placeholder for Intro Section
              Container(
                height: 800,
                color: Colors.transparent, // Background is set by Scaffold
                alignment: Alignment.center,
                child: Text(
                  "Uchenna Ndukwe\n[Desktop View: Intro Section]",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 48, color: kPrimaryColor),
                ),
              ),
              // Placeholder for Projects Section
              Container(
                height: 800,
                color: Colors.white12,
                alignment: Alignment.center,
                child: const Text(
                  "[Desktop View: Projects Section]",
                  style: TextStyle(fontSize: 32),
                ),
              ),
              // Placeholder for Contact Section
               Container(
                height: 400,
                color: Colors.transparent,
                alignment: Alignment.center,
                child: const Text(
                  "[Desktop View: Contact Section]",
                  style: TextStyle(fontSize: 32),
                ),
              ),
              // TODO: Add other sections (About, Service, Testimonials, Blog)
            ],
          ),
        ),
      ),
    );
  }
}
