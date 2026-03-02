import 'package:flutter/material.dart';
import '../../models/user_model.dart';

class AuthController extends ChangeNotifier {
  UserModel? _currentUser;
  bool _isLoading = false;
// add new test
  UserModel? get currentUser => _currentUser;
  bool get isLoading => _isLoading;
  bool get isAuthenticated => _currentUser != null;

  Future<bool> login(String email, String password) async {
    _isLoading = true;
    notifyListeners();

    try {
      // Mock API call: await ApiService.postRequest('login', {'email': email, 'password': password});
      await Future.delayed(const Duration(seconds: 2)); // Giả lập mạng~~
      
      // Giả lập trả về từ API
      if (email == 'admin@gmail.com' && password == '123456') {
         _currentUser = UserModel(id: '1', name: 'Admin User', email: email);
         _isLoading = false;
         notifyListeners();
         return true;
      }
      
      _isLoading = false;
      notifyListeners();
      return false;
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  void logout() {
    _currentUser = null;
    notifyListeners();
  }
}
