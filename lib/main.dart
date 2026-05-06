import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'screens/detection_dashboard_screen.dart';
import 'utils/theme.dart';

void main() {
  runApp(const UnwindMindsApp());
}

class UnwindMindsApp extends StatelessWidget {
  const UnwindMindsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Unwind Minds',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const DetectionDashboardScreen(),
    );
  }
}

