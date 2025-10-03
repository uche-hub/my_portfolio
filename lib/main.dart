import 'package:flutter/material.dart';
import 'screenns/home_screen.dart';
import 'utils/constants.dart';

void main() {
  runApp(const MyApp());
}

/// The root widget of the application, defining the theme and entry point.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Uchenna Ndukwe | Portfolio',
      theme: ThemeData(
        // Set the primary background color for the entire app
        scaffoldBackgroundColor: kBackgroundColor,
        // Define text theme using the selected colors
        textTheme: Theme.of(context).textTheme.apply(
          bodyColor: kTextColor,
          displayColor: kTextColor,
        ),
        // Set the primary color for elements like progress bars, etc.
        colorScheme: ColorScheme.fromSeed(
          seedColor: kPrimaryColor,
          surface: kBackgroundColor,
          onSurface: kTextColor,
          primary: kPrimaryColor,
          onPrimary: kTextColor,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      // The main screen of the application
      home: const HomeScreen(),
    );
  }
}
