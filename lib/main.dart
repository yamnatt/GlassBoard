// lib/main.dart

import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/theme/app_theme.dart';
import 'app/app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized(); // ← always needed before Firebase
  await Firebase.initializeApp();            // ← starts Firebase

  runApp(
    const ProviderScope(   // ← wraps whole app for Riverpod state management
      child: GlassboardApp(),
    ),
  );
}