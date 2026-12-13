import 'package:flutter/material.dart';

import 'design_system/app_theme.dart';
import 'features/home/home/home_mock.dart';
import 'features/home/home/home_screen.dart';

void main() {
  runApp(const MorentApp());
}

/// App do Car Rent. Nesta fase abre direto na Home web, com dados mock.
class MorentApp extends StatelessWidget {
  const MorentApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MORENT',
      theme: AppTheme.light,
      debugShowCheckedModeBanner: false,
      home: HomeScreen(data: homeMock),
    );
  }
}
