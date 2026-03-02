import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/product_model.dart';
import '../services/firebase/firebase_seeder.dart';

class ProductProvider extends ChangeNotifier {
  
  List<Product> _products = [];
  List<Product> _featuredProducts = [];
  bool _isLoading = false;

  final Set<String> _wishlistIds = {};
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  List<Product> get products => _products;
  List<Product> get featuredProducts => _featuredProducts;
  bool get isLoading => _isLoading;
  
  List<Product> get wishlistItems {
    return _products.where((p) => _wishlistIds.contains(p.id)).toList();
  }

  ProductProvider() {
    _initAndFetch();
  }

  Future<void> _initAndFetch() async {
    _setLoading(true);
    await FirebaseSeeder.seedProducts(); // Chạy tạo rác Data 1 lần
    await _fetchFromFirebase();
    _setLoading(false);
  }

  Future<void> _fetchFromFirebase() async {
    try {
      final snapshot = await _db.collection('products').get();
      _products = snapshot.docs.map((doc) => _mapFirebaseData(doc.data())).toList();
      _featuredProducts = _products.where((p) => p.isFeatured).toList();
    } catch (e) {
      debugPrint('Error fetching products: $e');
    }
  }

  Product _mapFirebaseData(Map<String, dynamic> data) {
    return Product(
      id: data['id'] ?? '',
      name: data['name'] ?? '',
      description: data['description'] ?? '',
      price: (data['price'] ?? 0).toDouble(),
      imageUrl: data['imageUrl'] ?? '',
      images: List<String>.from(data['images'] ?? []),
      category: data['category'] ?? '',
      rating: (data['rating'] ?? 0).toDouble(),
      reviews: data['reviews'] ?? 0,
      isFeatured: data['isFeatured'] ?? false,
      sizes: List<String>.from(data['sizes'] ?? []),
      colors: List<String>.from(data['colors'] ?? []),
    );
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  Future<void> searchProducts(String query, String category) async {
    _setLoading(true);
    
    // Do Firestore không có hàm search LIKE "%query%" tốt nên ta gọi tạm local trên list
    // (Bởi thực tế nên xài Algolia/Elastic Search)
    if (_products.isEmpty) {
      await _fetchFromFirebase();
    }
    
    _products = _products.where((p) {
      final matchQuery = query.isEmpty || p.name.toLowerCase().contains(query.toLowerCase());
      final matchCat = category == 'All' || p.category == category;
      return matchQuery && matchCat;
    }).toList();
    
    _setLoading(false);
  }

  bool isFavorite(String productId) {
    return _wishlistIds.contains(productId);
  }

  void toggleFavorite(String productId) {
    if (_wishlistIds.contains(productId)) {
      _wishlistIds.remove(productId);
    } else {
      _wishlistIds.add(productId);
    }
    notifyListeners();
  }
}
