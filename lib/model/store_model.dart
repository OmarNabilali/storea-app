class StoreModel {
  final int id;
  final String title;
  final double price;
  final String description;
  final String category;
  final String image;

  StoreModel( {
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.category,
    required this.image,

  });
  factory StoreModel.fromJson(jsonData) {
    return StoreModel(
      id: jsonData['id'],
      title: jsonData['title'],
      price: double.parse(jsonData["price"].toString()),
      description: jsonData['description'],
      category: jsonData['category'],
      image: jsonData['image'],
    );
  }
}



