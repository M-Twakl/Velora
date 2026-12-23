class ProductModel {

  final int? id;
  final String? title;
  final num? price;
  final String? description;
  final String? categoryName;
  final List<String?>? images;


  ProductModel({
    this.id,
    this.title,
    this.price,
    this.description,
    this.categoryName,
    this.images,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'],
      title: json['title'],
      price: json['price'],
      description: json['description'],
      categoryName: json['category']['name'],
      images: List<String>.from(json['images']),
    );
  }




}