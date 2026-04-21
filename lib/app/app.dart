// lib/app/app.dart

import 'package:flutter/material.dart';
import '../core/theme/app_theme.dart';

class GlassboardApp extends StatelessWidget {
  const GlassboardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Glassboard',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark,
      home: const Placeholder(), // we'll replace this with login screen next
    );
  }
}