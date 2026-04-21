// lib/data/models/user_model.dart

class UserModel {
  final String uid;
  final String name;
  final String email;
  final String role;        // 'admin' or 'member'
  final String moduleId;    // which department they belong to

  const UserModel({
    required this.uid,
    required this.name,
    required this.email,
    required this.role,
    required this.moduleId,
  });

  // Convert Firestore document → UserModel
  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      uid:      map['uid']      ?? '',
      name:     map['name']     ?? '',
      email:    map['email']    ?? '',
      role:     map['role']     ?? 'member',
      moduleId: map['moduleId'] ?? '',
    );
  }

  // Convert UserModel → Firestore document
  Map<String, dynamic> toMap() {
    return {
      'uid':      uid,
      'name':     name,
      'email':    email,
      'role':     role,
      'moduleId': moduleId,
    };
  }
}