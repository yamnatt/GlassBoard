// lib/features/auth/auth_provider.dart

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/services/auth_service.dart';
import '../../data/models/user_model.dart';

// Makes AuthService available anywhere in the app
final authServiceProvider = Provider((ref) => AuthService());

// Holds the logged-in user (null = not logged in)
final currentUserProvider = StateProvider<UserModel?>((ref) => null);
