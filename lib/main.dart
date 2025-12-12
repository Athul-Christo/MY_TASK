// lib/main.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'services/api_service.dart';
import 'providers/user_provider.dart';
import 'screens/user_fetch_screen.dart';
import 'core/network_allow.dart';

void main() {
  // Fix 1: Ensure bindings are initialized before calling allowBadCertificates
  WidgetsFlutterBinding.ensureInitialized();

  // 2. Allow bad certificates for development/testing
  allowBadCertificates();

  // 3. Start the application with a single runApp call
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // Define specific colors for precise UI matching
  static const Color primaryBlue = Color(
      0xFF1565C0); // Darker Blue for button (Matches typical primary color)
  static const Color darkCardGreen =
      Color(0xFF388E3C); // Dark Green for card background
  static const Color lightInputGreen =
      Color(0xFF4CAF50); // Lighter Green for input borders

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => UserProvider(
            apiClient: ApiClient(
                // Fix: Only the base URL is provided here
                baseUrl:
                    "https://2fa0d036-25f8-4bc9-80a4-ff1726e4e097.mock.pstmn.io"),
          ),
        ),
      ],
      child: MaterialApp(
        title: 'User Fetch App',
        theme: ThemeData(
          // Using a standard color scheme, but overriding specific widget themes
          colorScheme: ColorScheme.fromSwatch(
            primarySwatch: Colors.blue,
          ).copyWith(
            secondary: primaryBlue,
          ),

          // --- 3. Card Background (Dark Green) ---
          cardTheme: CardTheme(
            color: darkCardGreen, // Using specific dark green
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15.0),
            ),
          ),

          // Set text color for better contrast on green card (White and Yellow are handled in the widget)
          textTheme: TextTheme(
            titleMedium: const TextStyle(
                color: Colors.white, fontWeight: FontWeight.bold),
            bodyMedium: const TextStyle(color: Colors.white),
            bodySmall: TextStyle(color: Colors.white.withAlpha(204)),
          ),

          // --- 1. Input Field Border (Vibrant Green) ---
          inputDecorationTheme: InputDecorationTheme(
            labelStyle:
                const TextStyle(color: darkCardGreen), // Label text dark green

            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(
                  color: lightInputGreen, width: 2.0), // Lighter green border
              borderRadius: BorderRadius.circular(10.0),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(
                  color: darkCardGreen,
                  width: 2.0), // Darker green focus border
              borderRadius: BorderRadius.circular(10.0),
            ),
          ),

          // --- 2. Fetch Button (Vibrant Blue) ---
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              backgroundColor:
                  primaryBlue, // Specific blue color for the button
              foregroundColor: Colors.white, // White text on the button
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10.0),
              ),
            ),
          ),
        ),
        home: const UserFetchScreen(),
      ),
    );
  }
}
