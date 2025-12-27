import 'package:flutter/material.dart';
import '../models/order_model.dart';
import '../models/order_item_model.dart';
import '../models/product_model.dart';
import '../services/order_service.dart';

class CartProvider extends ChangeNotifier {
  final OrderService _orderService = OrderService();
  Map<String, OrderItemModel> _cartItems = {};
  bool _isLoading = false;
  String? _error;

  Map<String, OrderItemModel> get cartItems => _cartItems;
  List<OrderItemModel> get items => _cartItems.values.toList();
  int get cartCount => _cartItems.length;
  bool get isLoading => _isLoading;
  String? get error => _error;

  double get subtotal {
    return _cartItems.values
        .fold(0.0, (sum, item) => sum + item.subtotal);
  }

  double get total => subtotal + _orderService.getShippingFee();

  // Add to cart
  void addToCart(ProductModel product, int quantity) {
    if (quantity <= 0) {
      _error = 'Số lượng phải lớn hơn 0';
      notifyListeners();
      return;
    }

    if (product.stock < quantity) {
      _error = 'Số lượng tồn kho không đủ';
      notifyListeners();
      return;
    }

    if (_cartItems.containsKey(product.productId)) {
      int newQuantity = _cartItems[product.productId]!.quantity + quantity;
      if (newQuantity > product.stock) {
        _error = 'Số lượng tồn kho không đủ';
        notifyListeners();
        return;
      }
      _cartItems[product.productId] = OrderItemModel(
        productId: product.productId,
        productName: product.name,
        quantity: newQuantity,
        price: product.price,
      );
    } else {
      _cartItems[product.productId] = OrderItemModel(
        productId: product.productId,
        productName: product.name,
        quantity: quantity,
        price: product.price,
      );
    }

    _error = null;
    notifyListeners();
  }

  // Update quantity
  void updateQuantity(String productId, int quantity, int maxStock) {
    if (quantity <= 0) {
      removeFromCart(productId);
      return;
    }

    if (quantity > maxStock) {
      _error = 'Số lượng tồn kho không đủ';
      notifyListeners();
      return;
    }

    OrderItemModel item = _cartItems[productId]!;
    _cartItems[productId] = OrderItemModel(
      productId: item.productId,
      productName: item.productName,
      quantity: quantity,
      price: item.price,
    );

    _error = null;
    notifyListeners();
  }

  // Remove from cart
  void removeFromCart(String productId) {
    _cartItems.remove(productId);
    _error = null;
    notifyListeners();
  }

  // Clear cart
  void clearCart() {
    _cartItems.clear();
    _error = null;
    notifyListeners();
  }

  // Checkout
  Future<String?> checkout({
    required String customerId,
    required String shippingAddress,
    required String paymentMethod,
  }) async {
    try {
      if (_cartItems.isEmpty) {
        _error = 'Giỏ hàng trống';
        notifyListeners();
        return null;
      }

      _isLoading = true;
      _error = null;
      notifyListeners();

      OrderModel order = OrderModel(
        orderId: '',
        customerId: customerId,
        items: _cartItems.values.toList(),
        subtotal: subtotal,
        shippingFee: _orderService.getShippingFee(),
        total: total,
        orderDate: DateTime.now(),
        shippingAddress: shippingAddress,
        status: 'pending',
        paymentMethod: paymentMethod,
        paymentStatus: 'pending',
      );

      String orderId = await _orderService.createOrder(order);
      _cartItems.clear();

      _isLoading = false;
      notifyListeners();

      return orderId;
    } catch (e) {
      _error = 'Lỗi đặt hàng: $e';
      _isLoading = false;
      notifyListeners();
      return null;
    }
  }
}
