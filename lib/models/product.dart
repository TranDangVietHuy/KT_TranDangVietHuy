class Product {
  final int id;
  final String name;
  final String description;
  final double price;
  final double discountPercent;
  final String image;
  final double? rating;
  final int? reviewCount;

  const Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.discountPercent,
    required this.image,
    this.rating,
    this.reviewCount,
  });

  double get discountPrice => price * (1 - discountPercent / 100);
  double get displayRating => rating ?? 0;
  int get displayReviewCount => reviewCount ?? 0;

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as int,
      name: json['name'] as String,
      description: json['description'] as String,
      price: (json['price'] as num).toDouble(),
      discountPercent: (json['discountPercent'] as num).toDouble(),
      image: json['image'] as String,
      rating: (json['rating'] as num?)?.toDouble(),
      reviewCount: json['reviewCount'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'discountPercent': discountPercent,
      'image': image,
      'rating': displayRating,
      'reviewCount': displayReviewCount,
    };
  }

  Product copyWith({
    int? id,
    String? name,
    String? description,
    double? price,
    double? discountPercent,
    String? image,
    double? rating,
    int? reviewCount,
  }) {
    return Product(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      price: price ?? this.price,
      discountPercent: discountPercent ?? this.discountPercent,
      image: image ?? this.image,
      rating: rating ?? this.rating,
      reviewCount: reviewCount ?? this.reviewCount,
    );
  }
}
