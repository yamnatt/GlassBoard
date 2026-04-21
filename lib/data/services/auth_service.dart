// lib/data/services/auth_service.dart

import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user_model.dart';

class AuthService {
  final _auth = FirebaseAuth.instance;
  final _db   = FirebaseFirestore.instance;

  // ── Register ──────────────────────────────────────────
  Future<UserModel> register({
    required String name,
    required String email,
    required String password,
    required String moduleId,
  }) async {
    // 1. Create account in Firebase Auth
    final credential = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    // 2. Build user object
    final user = UserModel(
      uid:      credential.user!.uid,
      name:     name,
      email:    email,
      role:     'member',       // default role
      moduleId: moduleId,
    );

    // 3. Save to Firestore (so we can read name, role etc later)
    await _db
        .collection('users')
        .doc(user.uid)
        .set(user.toMap());

    return user;
  }

  // ── Login ─────────────────────────────────────────────
  Future<UserModel> login({
    required String email,
    required String password,
  }) async {
    final credential = await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );

    // Fetch extra user data from Firestore
    final doc = await _db
        .collection('users')
        .doc(credential.user!.uid)
        .get();

    return UserModel.fromMap(doc.data()!);
  }

  // ── Logout ────────────────────────────────────────────
  Future<void> logout() => _auth.signOut();

  // ── Current user stream (auto login check) ────────────
  Stream<User?> get authStateStream => _auth.authStateChanges();
}