class KulinerModel {
  final String id;
  final String name;
  final String address;
  final double rating;
  final String priceRange;
  final String imageUrl;

  KulinerModel({
    required this.id,
    required this.name,
    required this.address,
    required this.rating,
    required this.priceRange,
    required this.imageUrl,
  });

  factory KulinerModel.fromMap(Map<String, dynamic> map, String id) {
    return KulinerModel(
      id: id,
      name: map['name'] ?? '',
      address: map['address'] ?? '',
      rating: (map['rating'] ?? 0.0).toDouble(),
      priceRange: map['priceRange'] ?? '',
      imageUrl: map['imageUrl'] ?? 'https://via.placeholder.com/150', // Foto default
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'address': address,
      'rating': rating,
      'priceRange': priceRange,
      'imageUrl': imageUrl,
    };
  }
}