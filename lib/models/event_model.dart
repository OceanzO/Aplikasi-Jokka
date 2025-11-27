class EventModel {
  final String id;
  final String name;
  final String location;
  final String description;
  final DateTime date;      // Penting buat fitur Kalender
  final String price;       // Tiket masuk (Gratis/Berbayar)
  final String imageUrl;

  EventModel({
    required this.id,
    required this.name,
    required this.location,
    required this.description,
    required this.date,
    required this.price,
    required this.imageUrl,
  });

  factory EventModel.fromMap(Map<String, dynamic> map, String id) {
    return EventModel(
      id: id,
      name: map['name'] ?? '',
      location: map['location'] ?? '',
      description: map['description'] ?? '',
      // Konversi Timestamp Firebase ke DateTime Dart
      date: map['date'] != null 
          ? DateTime.parse(map['date'].toString()) 
          : DateTime.now(),
      price: map['price'] ?? 'Gratis',
      imageUrl: map['imageUrl'] ?? 'https://via.placeholder.com/150',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'location': location,
      'description': description,
      'date': date.toIso8601String(), // Simpan sebagai text tanggal standar
      'price': price,
      'imageUrl': imageUrl,
    };
  }
}