import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart' as auth;
import 'package:cloud_firestore/cloud_firestore.dart';

class AppUser {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String address;
  final String role;

  AppUser({
    required this.id,
    required this.name,
    required this.email,
    this.phone = '',
    this.address = '',
    this.role = 'user',
  });

  AppUser copyWith({
    String? name,
    String? phone,
    String? address,
    String? role,
  }) {
    return AppUser(
      id: id,
      name: name ?? this.name,
      email: email,
      phone: phone ?? this.phone,
      address: address ?? this.address,
      role: role ?? this.role,
    );
  }
}

class AuthProvider extends ChangeNotifier {
  AppUser? _currentUser;
  bool _isLoading = false;
  String? _errorMessage; // Added for error messages

  final auth.FirebaseAuth _firebaseAuth = auth.FirebaseAuth.instance; // Firebase Auth instance
  final FirebaseFirestore _db = FirebaseFirestore.instance; // Xài thêm Firestore

  AppUser? get currentUser => _currentUser;
  bool get isLoading => _isLoading;
  bool get isLoggedIn => _currentUser != null;
  String? get errorMessage => _errorMessage; // Getter for error message

  Future<bool> login(String email, String password) async {
    _setLoading(true);
    _errorMessage = null; // Clear previous errors
    try {
      final userCredential = await _firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      
      final user = userCredential.user;
      if (user != null) {
        // Lấy thông tin role và address từ Firestore
        final docSnapshot = await _db.collection('users').doc(user.uid).get();
        String role = 'user';
        String phone = '';
        String address = '';
        
        if (docSnapshot.exists) {
           final data = docSnapshot.data() as Map<String, dynamic>;
           role = data['role'] ?? 'user';
           phone = data['phone'] ?? '';
           address = data['address'] ?? '';
        }

        _currentUser = AppUser(
          id: user.uid,
          name: user.displayName ?? 'Firebase User',
          email: user.email ?? email,
          phone: phone,
          address: address,
          role: role,
        );
      }
      _setLoading(false);
      return true;
    } on auth.FirebaseAuthException catch (e) {
      _errorMessage = e.message ?? 'Đã xảy ra lỗi khi đăng nhập';
      _setLoading(false);
      return false;
    } catch (e) {
      _errorMessage = 'Đã xảy ra lỗi không xác định: $e';
      _setLoading(false);
      return false;
    }
  }

  Future<bool> signUp(String name, String email, String password) async {
    _setLoading(true);
    _errorMessage = null;
    try {
      final userCredential = await _firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      
      final user = userCredential.user;
      if (user != null) {
        await user.updateDisplayName(name); 
        
        // Thêm bản ghi vào Collection `users` bên Firestore
        await _db.collection('users').doc(user.uid).set({
          'id': user.uid,
          'name': name,
          'email': email,
          'phone': '',
          'address': '',
          'role': 'user', // Mặc định Đăng ký mới luôn là 'user'
          'createdAt': FieldValue.serverTimestamp(),
        });
        
        _currentUser = AppUser(
          id: user.uid,
          name: name,
          email: user.email ?? email,
          phone: '',
          address: '',
          role: 'user',
        );
      }
      _setLoading(false);
      return true;
    } on auth.FirebaseAuthException catch (e) {
      _errorMessage = e.message ?? 'Đã xảy ra lỗi khi đăng ký';
      _setLoading(false);
      return false;
    } catch (e) {
      _errorMessage = 'Đã xảy ra lỗi không xác định: $e';
      _setLoading(false);
      return false;
    }
  }

  void logout() async {
    await _firebaseAuth.signOut();
    _currentUser = null;
    notifyListeners();
  }

  void updateProfile(String name, String phone, String address) {
    if (_currentUser != null) {
      _currentUser = _currentUser!.copyWith(
        name: name,
        phone: phone,
        address: address,
      );
      notifyListeners();
    }
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }
}
