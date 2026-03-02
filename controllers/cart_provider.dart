import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/cart_item_model.dart';
import '../models/order_model.dart';
import '../models/product_model.dart';

class CartProvider extends ChangeNotifier {
  final Map<String, CartItem> _items = {};
  final List<ShopOrder> _orders = [];

  Map<String, CartItem> get items => _items;
  List<ShopOrder> get orders => _orders;

  int get itemCount => _items.length;

  double get totalAmount {
    var total = 0.0;
    _items.forEach((key, cartItem) {
      total += cartItem.price * cartItem.quantity;
    });
    return total;
  }

  double get shippingFee => totalAmount > 0 ? 5.0 : 0.0;
  double get finalAmount => totalAmount + shippingFee;

  void addItem(Product product, String size, String color) {
    // Unique key kết hợp Id + size + color để mua 1 SP nhưng 2 size khác nhau ko bị gộp chung lạ lùng
    final compositeKey = '${product.id}_${size}_$color';
    
    if (_items.containsKey(compositeKey)) {
      _items.update(
        compositeKey,
        (existing) => CartItem(
          id: existing.id,
          productId: existing.productId,
          name: existing.name,
          price: existing.price,
          imageUrl: existing.imageUrl,
          size: existing.size,
          color: existing.color,
          quantity: existing.quantity + 1,
        ),
      );
    } else {
      _items.putIfAbsent(
        compositeKey,
        () => CartItem(
          id: DateTime.now().toString(),
          productId: product.id,
          name: product.name,
          price: product.price,
          imageUrl: product.imageUrl,
          size: size,
          color: color,
        ),
      );
    }
    notifyListeners();
  }

  void removeItem(String productId) {
    _items.remove(productId);
    notifyListeners();
  }

  void decreaseQuantity(String compositeKey) {
    if (!_items.containsKey(compositeKey)) return;
    if (_items[compositeKey]!.quantity > 1) {
      _items.update(
        compositeKey,
        (existing) => CartItem(
          id: existing.id,
          productId: existing.productId,
          name: existing.name,
          price: existing.price,
          imageUrl: existing.imageUrl,
          size: existing.size,
          color: existing.color,
          quantity: existing.quantity - 1,
        ),
      );
    } else {
      _items.remove(compositeKey);
    }
    notifyListeners();
  }
  
  void increaseQuantity(String compositeKey) {
     if (!_items.containsKey(compositeKey)) return;
     _items[compositeKey]!.quantity += 1;
     notifyListeners();
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }

  Future<bool> placeOrder(String shippingAddress, String paymentMethod) async {
    if (_items.isEmpty) return false;
    
    try {
      final String orderId = 'ORD-${DateTime.now().millisecondsSinceEpoch.toString().substring(5)}';
      
      final newOrder = ShopOrder(
        id: orderId,
        items: _items.values.toList(), // Mảng Object CartItem
        status: 'Pending',
        createdAt: DateTime.now(),
        shippingAddress: shippingAddress,
        paymentMethod: paymentMethod,
        total: finalAmount,
      );
      
      // Chuyển List<CartItem> thành List<Map> để Firestore hiểu data JSON
      final itemsMap = _items.values.map((item) => {
        'id': item.id,
        'productId': item.productId,
        'name': item.name,
        'price': item.price,
        'imageUrl': item.imageUrl,
        'size': item.size,
        'color': item.color,
        'quantity': item.quantity,
      }).toList();

      await FirebaseFirestore.instance.collection('orders').doc(orderId).set({
        'id': orderId,
        'status': 'Pending',
        'createdAt': FieldValue.serverTimestamp(),
        'shippingAddress': shippingAddress,
        'paymentMethod': paymentMethod,
        'total': finalAmount,
        'items': itemsMap,
      });

      _orders.insert(0, newOrder);
      clearCart();
      return true;
    } catch (e) {
      debugPrint('Error placing order: $e');
      return false;
    }
  }
}
