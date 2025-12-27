import 'package:flutter/material.dart';
import '../models/order_model.dart';
import '../services/order_service.dart';

class OrderProvider extends ChangeNotifier {
  final OrderService _orderService = OrderService();
  List<OrderModel> _orders = [];
  bool _isLoading = false;
  String? _error;

  List<OrderModel> get orders => _orders;
  bool get isLoading => _isLoading;
  String? get error => _error;

  // Load orders by customer
  Future<void> loadOrdersByCustomer(String customerId) async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      _orders = await _orderService.getOrdersByCustomer(customerId);

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = 'Lỗi tải đơn hàng: $e';
      _isLoading = false;
      notifyListeners();
    }
  }

  // Get order by ID
  Future<OrderModel?> getOrderById(String orderId) async {
    try {
      return await _orderService.getOrderById(orderId);
    } catch (e) {
      _error = 'Lỗi: $e';
      notifyListeners();
      return null;
    }
  }

  // Cancel order
  Future<bool> cancelOrder(String orderId) async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      await _orderService.updateOrderStatus(orderId, 'cancelled');

      // Update local list
      int index = _orders.indexWhere((order) => order.orderId == orderId);
      if (index != -1) {
        _orders[index] = _orders[index].copyWith(status: 'cancelled');
      }

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = 'Lỗi hủy đơn: $e';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Update order status
  Future<bool> updateOrderStatus(String orderId, String newStatus) async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      await _orderService.updateOrderStatus(orderId, newStatus);

      // Update local list
      int index = _orders.indexWhere((order) => order.orderId == orderId);
      if (index != -1) {
        _orders[index] = _orders[index].copyWith(status: newStatus);
      }

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = 'Lỗi cập nhật đơn hàng: $e';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Listen to orders stream
  Stream<List<OrderModel>> getOrdersStream(String customerId) {
    return _orderService.getOrdersByCustomerStream(customerId);
  }
}
