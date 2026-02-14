import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  final String uid;
  final String name;
  final String studentClass;
  final String section;
  final String email;
  final String? profilePicUrl; // nullable
  final Timestamp? createdAt; // Firestore timestamp

  UserModel({
    required this.uid,
    required this.name,
    required this.studentClass,
    required this.section,
    required this.email,
    this.profilePicUrl,
    this.createdAt,
  });

  // Convert Firestore document to UserModel
  factory UserModel.fromMap(Map<String, dynamic> map, String uid) {
    return UserModel(
      uid: uid,
      name: map['name'] ?? '',
      studentClass: map['class'] ?? '',
      section: map['section'] ?? '',
      email: map['email'] ?? '',
      profilePicUrl: map['profilePicUrl'],
      createdAt: map['createdAt'],
    );
  }

  // Convert UserModel to Map to save in Firestore
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'class': studentClass,
      'section': section,
      'email': email,
      'profilePicUrl': profilePicUrl,
      'createdAt': createdAt ?? FieldValue.serverTimestamp(),
    };
  }
}
