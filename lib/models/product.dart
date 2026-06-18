class Product {
  final int id;
  final String name;
  final String description;
  final double price;
  final String imageUrl;
  final String category;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.category,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
  return Product(
    id: json['id'] ?? 0,
    name: json['title'] ?? 'بدون عنوان',
    description: json['description'] ?? '',
    price: (json['price'] as num?)?.toDouble() ?? 0.0,
    imageUrl: json['thumbnail'] ?? '',   // dummyjson يستخدم thumbnail
    category: json['category'] ?? 'عام',
  );
}

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': name,
        'description': description,
        'price': price,
        'thumbnail': imageUrl,
        'category': category,
      };
}