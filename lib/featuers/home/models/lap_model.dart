class LapModel {
  final String id;
  final String status;
  final String name;
  final String description;
  final num price;
  final String image;
  final List<dynamic> images;

  LapModel({
    required this.id,
    required this.status,
    required this.name,
    required this.description,
    required this.price,
    required this.image,
    required this.images,
  });

  factory LapModel.fromJson(Map<String, dynamic> json) {
    return LapModel(
      id: json["_id"],
      status: json["status"],
      name: json["name"],
      description: json["description"],
      price: json["price"],
      image: json["image"],
      images: List<String>.from(json["images"]),
    );
  }
}