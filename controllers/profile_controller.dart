import 'package:flutter/material.dart';

class ProfileController extends ChangeNotifier {
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<void> updateProfile(String newName) async {
    _isLoading = true;
    notifyListeners();
    
    // Gọi API update Profile ở đây
    await Future.delayed(const Duration(seconds: 1));
    
    _isLoading = false;
    notifyListeners();
  }
}
