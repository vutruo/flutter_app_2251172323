import 'package:flutter/material.dart';
import '../models/product_model.dart';
import '../services/product_service.dart';

class ProductProvider extends ChangeNotifier {
  final ProductService _productService = ProductService();
  List<ProductModel> _products = [];
  List<ProductModel> _filteredProducts = [];
  List<String> _categories = [];
  bool _isLoading = false;
  String? _error;
  String _selectedCategory = 'All';
  double _minPrice = 0;
  double _maxPrice = 10000000;
  String _searchQuery = '';

  List<ProductModel> get products => _filteredProducts;
  List<String> get categories => _categories;
  bool get isLoading => _isLoading;
  String? get error => _error;
  String get selectedCategory => _selectedCategory;

  // Load products
  Future<void> loadProducts() async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      _products = await _productService.getAllProducts();
      _filteredProducts = _products;

      // Load categories
      _categories = await _productService.getCategories();
      _categories.insert(0, 'All');

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = 'Lỗi tải sản phẩm: $e';
      _isLoading = false;
      notifyListeners();
    }
  }

  // Filter products
  void filterProducts() {
    _filteredProducts = _products.where((product) {
      bool categoryMatch = _selectedCategory == 'All' ||
          product.category == _selectedCategory;
      bool priceMatch =
          product.price >= _minPrice && product.price <= _maxPrice;
      bool searchMatch = _searchQuery.isEmpty ||
          product.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          product.description
              .toLowerCase()
              .contains(_searchQuery.toLowerCase()) ||
          product.brand.toLowerCase().contains(_searchQuery.toLowerCase());

      return categoryMatch && priceMatch && searchMatch;
    }).toList();
    notifyListeners();
  }

  // Set category filter
  void setCategory(String category) {
    _selectedCategory = category;
    filterProducts();
  }

  // Set price range
  void setPriceRange(double minPrice, double maxPrice) {
    _minPrice = minPrice;
    _maxPrice = maxPrice;
    filterProducts();
  }

  // Search
  void search(String query) {
    _searchQuery = query;
    filterProducts();
  }

  // Get product by ID
  Future<ProductModel?> getProductById(String productId) async {
    try {
      return await _productService.getProductById(productId);
    } catch (e) {
      _error = 'Lỗi: $e';
      notifyListeners();
      return null;
    }
  }
}
