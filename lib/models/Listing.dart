class Listing {
  final String id, gender, branch, location, description, thumbnailUrl;
  final List<String> imageUrls;
  final int rentShare, rooms, bathrooms, currentRoommates;
  final bool furnished;
  final DateTime? createdAt;

  Listing({
    required this.id,
    required this.gender,
    required this.branch,
    required this.location,
    required this.description,
    required this.thumbnailUrl,
    this.imageUrls = const [],
    required this.rentShare,
    required this.rooms,
    required this.bathrooms,
    required this.currentRoommates,
    required this.furnished,
    this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'gender': gender,
      'branch': branch,
      'location': location,
      'description': description,
      'thumbnailUrl': thumbnailUrl,
      'imageUrls': imageUrls,
      'rentShare': rentShare,
      'rooms': rooms,
      'bathrooms': bathrooms,
      'currentRoommates': currentRoommates,
      'furnished': furnished,
    };
  }
}
