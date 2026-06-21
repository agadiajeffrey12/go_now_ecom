import 'review.dart';

class Product {
  final int id;
  final String name;
  final String description;
  final double price;
  final String imageUrl;
  final List<String> images;
  final bool inStock;
  final String category;
  final double rating;
  final int ratingCount;
  final bool isFeatured;
  final List<Review> reviews;

  const Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.images,
    required this.inStock,
    required this.category,
    required this.rating,
    required this.ratingCount,
    required this.isFeatured,
    required this.reviews,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as int,
      name: json['name'] as String,
      description: json['description'] as String,
      price: (json['price'] as num).toDouble(),
      imageUrl: json['imageUrl'] as String,
      images: (json['images'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      inStock: json['inStock'] as bool,
      category: json['category'] as String,
      rating: (json['rating'] as num).toDouble(),
      ratingCount: json['ratingCount'] as int,
      isFeatured: json['isFeatured'] as bool,
      reviews: (json['reviews'] as List<dynamic>)
          .map((e) => Review.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'imageUrl': imageUrl,
      'images': images,
      'inStock': inStock,
      'category': category,
      'rating': rating,
      'ratingCount': ratingCount,
      'isFeatured': isFeatured,
      'reviews': reviews.map((r) => r.toJson()).toList(),
    };
  }

  @override
  String toString() => 'Product(id: $id, name: $name, price: $price)';
}
