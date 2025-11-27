class WisataModel {
  final String id;
  final String name;
  final String location;
  final String description;
  final String imageUrl;
  final String category; // Misal: Alam, Sejarah, Bahari

  WisataModel({
    required this.id,
    required this.name,
    required this.location,
    required this.description,
    required this.imageUrl,
    required this.category,
  });

  factory WisataModel.fromMap(Map<String, dynamic> map, String id) {
    return WisataModel(
      id: id,
      name: map['name'] ?? '',
      location: map['location'] ?? '',
      description: map['description'] ?? '',
      imageUrl: map['imageUrl'] ?? 'https://via.placeholder.com/150',
      category: map['category'] ?? 'Umum',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'location': location,
      'description': description,
      'imageUrl': imageUrl,
      'category': category,
    };
  }
}