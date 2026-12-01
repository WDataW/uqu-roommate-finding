class AppUser {
  final String id, name, phone;
  AppUser({required this.id, required this.name, required this.phone});

  Map<String, String> toMap() {
    return {'name': name, 'phone': phone};
  }
}
