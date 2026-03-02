import '../../models/product_model.dart';

class MockProductService {
  Future<List<Product>> getFeaturedProducts() async {
    await Future.delayed(const Duration(milliseconds: 800));
    return _dummyProducts.take(4).toList();
  }

  Future<List<Product>> getAllProducts() async {
    await Future.delayed(const Duration(milliseconds: 1000));
    return _dummyProducts;
  }

  Future<List<Product>> searchProducts(String query, String category) async {
    await Future.delayed(const Duration(milliseconds: 600));
    return _dummyProducts.where((p) {
      final matchQuery = p.name.toLowerCase().contains(query.toLowerCase());
      final matchCategory = category == 'All' || p.category == category;
      return matchQuery && matchCategory;
    }).toList();
  }

  final List<Product> _dummyProducts = [
    Product(
      id: 'p1',
      name: 'Classic White Sneakers',
      price: 59.99,
      category: 'Shoes',
      imageUrl: 'https://images.unsplash.com/photo-1549298916-b41d501d3772',
      images: [
        'https://images.unsplash.com/photo-1549298916-b41d501d3772',
        'https://images.unsplash.com/photo-1608231387042-66d1773070a5',
      ],
      description: 'A timeless classic. These white sneakers go with any outfit.',
      rating: 4.8,
      reviews: 124,
      sizes: ['39', '40', '41', '42'],
      colors: ['White'],
    ),
    Product(
      id: 'p2',
      name: 'Wireless Noise-Cancelling Headphones',
      price: 199.99,
      category: 'Tech',
      imageUrl: 'https://images.unsplash.com/photo-1505740420928-5e560c06d30e',
      images: [
        'https://images.unsplash.com/photo-1505740420928-5e560c06d30e',
        'https://images.unsplash.com/photo-1618366712010-f4ae9c647dcb',
      ],
      description: 'Immerse yourself in music with our premium noise-cancelling technology.',
      rating: 4.9,
      reviews: 89,
      colors: ['Black', 'Silver'],
    ),
    Product(
      id: 'p3',
      name: 'Denim Jacket',
      price: 89.50,
      category: 'Clothing',
      imageUrl: 'https://images.unsplash.com/photo-1576995853123-5a10305d93c0',
      description: 'Rugged, durable, and always in style. Made from 100% organic cotton.',
      rating: 4.5,
      reviews: 45,
      sizes: ['S', 'M', 'L', 'XL'],
      colors: ['Blue Denim', 'Black'],
    ),
    Product(
      id: 'p4',
      name: 'Smart Watch Series X',
      price: 249.00,
      category: 'Tech',
      imageUrl: 'https://images.unsplash.com/photo-1523275335684-37898b6baf30',
      description: 'Track your fitness, notifications, and more with a sleek design.',
      rating: 4.7,
      reviews: 210,
      colors: ['Space Gray', 'Rose Gold', 'Silver'],
    ),
    Product(
      id: 'p5',
      name: 'Leather Crossbody Bag',
      price: 120.00,
      category: 'Accessories',
      imageUrl: 'https://images.unsplash.com/photo-1548036328-c9fa89d128fa',
      description: 'Genuine leather handbag with adjustable strap and multiple compartments.',
      rating: 4.6,
      reviews: 78,
      colors: ['Brown', 'Black'],
    ),
    Product(
      id: 'p6',
      name: 'Organic Cotton T-Shirt',
      price: 25.00,
      category: 'Clothing',
      imageUrl: 'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab',
      description: 'Basic tee for everyday wear. Super soft and comfortable.',
      rating: 4.4,
      reviews: 320,
      sizes: ['XS', 'S', 'M', 'L', 'XL'],
      colors: ['Khaki', 'Navy Blue', 'Olive'],
    ),
  ];

  // Helper cho FirebaseSeeder
  List<Product> getAllProductsSync() {
    return _dummyProducts;
  }
}
