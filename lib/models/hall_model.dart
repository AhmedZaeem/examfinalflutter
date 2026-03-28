class HallModel {
  final String id;
  String name;
  final String imagePath;
  final double rating;
  final String date;
  String location;
  double price;
  bool isBooked;

  HallModel({
    required this.id,
    required this.name,
    required this.imagePath,
    required this.rating,
    required this.date,
    required this.location,
    required this.price,
    this.isBooked = false,
  });
}

