import 'package:cloud_firestore/cloud_firestore.dart';

class AppUser {
  final String id, name, phone;
  AppUser({required this.id, required this.name, required this.phone});

  Map<String, String> toMap() {
    return {'name': name, 'phone': phone};
  }

  factory AppUser.fromDoc({
    required DocumentSnapshot<Map<String, dynamic>> doc,
  }) {
    final docMap = doc.data()!;
    return AppUser(id: doc.id, name: docMap['name'], phone: docMap['phone']);
  }
  @override
  String toString() => 'User(id:${id}, location:${name}, phone:${phone})';
}
