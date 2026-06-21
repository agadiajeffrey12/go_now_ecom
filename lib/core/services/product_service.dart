import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/product.dart';

class ProductService {
  List<Product> _allProducts = [];
  bool _isLoaded = false;

  Future<List<Product>> fetchProducts() async {
    if (_isLoaded) {
      return _allProducts;
    }

    try {
      final jsonString = await rootBundle.loadString('assets/products.json');
      final List<dynamic> jsonList = json.decode(jsonString) as List<dynamic>;
      _allProducts = jsonList
          .map((json) => Product.fromJson(json as Map<String, dynamic>))
          .toList();
      _isLoaded = true;
      return _allProducts;
    } catch (e) {
      throw Exception('Failed to load products: $e');
    }
  }

  Future<List<Product>> searchProducts(String query) async {
    final products = await fetchProducts();
    if (query.isEmpty) {
      return products;
    }
    final lowerQuery = query.toLowerCase();
    return products
        .where((product) => product.name.toLowerCase().contains(lowerQuery))
        .toList();
  }

  Future<Product> getProductById(int id) async {
    final products = await fetchProducts();
    return products.firstWhere(
      (product) => product.id == id,
      orElse: () => throw Exception('Product not found'),
    );
  }
}
