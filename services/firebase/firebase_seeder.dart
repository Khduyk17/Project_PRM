import 'package:cloud_firestore/cloud_firestore.dart';
import '../../models/product_model.dart';
import '../mock_api/mock_product_service.dart'; // Để lấy _dummyProducts
import 'package:flutter/foundation.dart';

class FirebaseSeeder {
  static final FirebaseFirestore _db = FirebaseFirestore.instance;

  static Future<void> seedProducts() async {
    try {
      final collection = _db.collection('products');
      final snapshot = await collection.limit(1).get();
      
      // Nếu đã có data thì không seed nữa
      if (snapshot.docs.isNotEmpty) {
        if (kDebugMode) {
          print('Products collection is not empty. Skipping seed.');
        }
        return;
      }

      // Lấy dummy list
      final productsToSeed = MockProductService().getAllProductsSync(); 

      for (var product in productsToSeed) {
        await collection.doc(product.id).set({
          'id': product.id,
          'name': product.name,
          'description': product.description,
          'price': product.price,
          'imageUrl': product.imageUrl,
          'images': product.images,
          'category': product.category,
          'rating': product.rating,
          'reviews': product.reviews,
          'isFeatured': product.isFeatured,
          'sizes': product.sizes,
          'colors': product.colors,
        });
      }
      if (kDebugMode) {
        print('Seed 6 products successfully!');
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error seeding products: $e');
      }
    }
  }
}
