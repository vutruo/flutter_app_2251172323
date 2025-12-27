import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/customer_model.dart';
import '../services/customer_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CustomerProvider extends ChangeNotifier {
  final CustomerService _customerService = CustomerService();
  CustomerModel? _currentCustomer;
  bool _isLoading = false;
  String? _error;

  CustomerModel? get currentCustomer => _currentCustomer;
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get isLoggedIn => _currentCustomer != null;

  // Register
  Future<bool> register({
    required String customerId,
    required String email,
    required String fullName,
    required String phoneNumber,
    required String address,
    required String city,
    required String postalCode,
  }) async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      // Check if customer exists
      bool exists = await _customerService.customerExists(email);
      if (exists) {
        _error = 'Email đã được đăng ký';
        _isLoading = false;
        notifyListeners();
        return false;
      }

      CustomerModel customer = CustomerModel(
        customerId: customerId,
        email: email,
        fullName: fullName,
        phoneNumber: phoneNumber,
        address: address,
        city: city,
        postalCode: postalCode,
        createdAt: DateTime.now(),
        isActive: true,
      );

      await _customerService.addCustomer(customer);
      _currentCustomer = customer;

      // Save to SharedPreferences
      SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setString('customerId', customerId);
      await prefs.setString('email', email);

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = 'Lỗi đăng ký: $e';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Login
  Future<bool> login(String email) async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      QuerySnapshot snapshot = await FirebaseFirestore.instance
          .collection('customers')
          .where('email', isEqualTo: email)
          .limit(1)
          .get();

      if (snapshot.docs.isEmpty) {
        _error = 'Email không tồn tại';
        _isLoading = false;
        notifyListeners();
        return false;
      }

      _currentCustomer =
          CustomerModel.fromFirestore(snapshot.docs.first);

      // Save to SharedPreferences
      SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setString('customerId', _currentCustomer!.customerId);
      await prefs.setString('email', email);

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = 'Lỗi đăng nhập: $e';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Logout
  Future<void> logout() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.remove('customerId');
    await prefs.remove('email');
    _currentCustomer = null;
    _error = null;
    notifyListeners();
  }

  // Check logged in
  Future<void> checkLoggedIn() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? customerId = prefs.getString('customerId');

      if (customerId != null) {
        _currentCustomer = await _customerService.getCustomerById(customerId);
      }
    } catch (e) {
      _error = 'Lỗi kiểm tra đăng nhập: $e';
    }
    notifyListeners();
  }

  // Update customer
  Future<bool> updateCustomer(CustomerModel customer) async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      await _customerService.updateCustomer(customer);
      _currentCustomer = customer;

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = 'Lỗi cập nhật: $e';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }
}
