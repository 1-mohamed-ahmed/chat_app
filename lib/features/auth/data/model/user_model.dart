import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  final String id;
  final String name;
  final String email;
  final String photoUrl;
  final bool isOnline;
  final DateTime lastSeen;
  final DateTime createdAt;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    this.photoUrl = "",
    this.isOnline = false,
    required this.lastSeen,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      "id": id,
      "name": name,
      "email": email,
      "photoUrl": photoUrl,
      "isOnline": isOnline,
      "lastSeen": lastSeen,
      "createdAt": createdAt,
    };
  }

  static UserModel fromMap(Map<String, dynamic> user) {
    return UserModel(
      id: user["id"] as String,
      name: user["name"]as String,
      email: user["email"]as String,
      photoUrl: user["photoUrl"]as String? ?? "",
      isOnline: user["isOnline"]as bool? ?? false,
      lastSeen:(user["lastSeen"] as Timestamp).toDate() ,
      createdAt: (user["createdAt"] as Timestamp).toDate() ,
    );
  }

  UserModel copyWith({
    String? id,
    String? name,
    String? email,
    String? photoUrl,
    bool? isOnline,
    DateTime? lastSeen,
    DateTime? createdAt,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      photoUrl: photoUrl ?? this.photoUrl,
      isOnline: isOnline ?? this.isOnline,
      lastSeen: lastSeen ?? this.lastSeen,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
