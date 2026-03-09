import 'package:flutter/material.dart';
import 'screens/ngrok_setup_screen.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const QuantTraderApp());
}

class QuantTraderApp extends StatelessWidget {
  const QuantTraderApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "AI Quant Trader",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        textTheme: GoogleFonts.poppinsTextTheme(),
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const NgrokSetupScreen(),
    );
  }
}
