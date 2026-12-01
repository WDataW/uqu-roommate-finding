import 'package:cloud_firestore/cloud_firestore.dart';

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

  factory Listing.fromDoc({
    required DocumentSnapshot<Map<String, dynamic>> doc,
  }) {
    final docMap = doc.data()!; // must return a Map
    return Listing(
      id: doc.id,
      gender: docMap['gender'],
      branch: docMap['branch'],
      location: docMap['location'],
      description: docMap['description'],
      thumbnailUrl: docMap['thumbnailUrl'],
      imageUrls: List<String>.from(docMap['imageUrls'] ?? []),
      rentShare: docMap['rentShare'],
      rooms: docMap['rooms'],
      bathrooms: docMap['bathrooms'],
      currentRoommates: docMap['currentRoommates'],
      furnished: docMap['furnished'],
      createdAt: (docMap['createdAt'] as Timestamp?)?.toDate(),
    );
  }

  @override
  String toString() => 'Listing(id: $id, ${toMap()})';
}
