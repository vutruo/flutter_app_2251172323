import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/order_model.dart';
import '../models/order_item_model.dart';
import 'product_service.dart';

class OrderService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final ProductService _productService = ProductService();
  final String _collection = 'orders';
  final double _shippingFee = 30000.0; // Fixed shipping fee

  // Create Order
  Future<String> createOrder(OrderModel order) async {
    try {
      // Check stock for all items
      for (OrderItemModel item in order.items) {
        var product = await _productService.getProductById(item.productId);
        if (product == null) {
          throw Exception('Sản phẩm ${item.productName} không tồn tại');
        }
        if (product.stock < item.quantity) {
          throw Exception(
              'Hết hàng hoặc số lượng không đủ cho ${item.productName}. Còn lại: ${product.stock}');
        }
      }

      // Create order
      DocumentReference docRef = await _firestore.collection(_collection).add(
            order.copyWith(status: 'pending', paymentStatus: 'pending').toJson(),
          );

      String orderId = docRef.id;

      // Update stock for all items
      for (OrderItemModel item in order.items) {
        var product = await _productService.getProductById(item.productId);
        if (product != null) {
          await _productService.updateStock(
            item.productId,
            product.stock - item.quantity,
          );
        }
      }

      // Update orderId in the document
      await docRef.update({'orderId': orderId});

      return orderId;
    } catch (e) {
      throw Exception('Lỗi tạo đơn hàng: $e');
    }
  }

  // Update Order Status
  Future<void> updateOrderStatus(String orderId, String newStatus) async {
    try {
      DocumentSnapshot orderDoc =
          await _firestore.collection(_collection).doc(orderId).get();

      if (!orderDoc.exists) {
        throw Exception('Đơn hàng không tồn tại');
      }

      OrderModel order = OrderModel.fromFirestore(orderDoc);

      // If cancelling, restore stock
      if (newStatus == 'cancelled' && order.status != 'cancelled') {
        for (OrderItemModel item in order.items) {
          var product = await _productService.getProductById(item.productId);
          if (product != null) {
            await _productService.updateStock(
              item.productId,
              product.stock + item.quantity,
            );
          }
        }
      }

      await _firestore
          .collection(_collection)
          .doc(orderId)
          .update({'status': newStatus});
    } catch (e) {
      throw Exception('Lỗi cập nhật trạng thái đơn hàng: $e');
    }
  }

  // Get Orders by Customer
  Future<List<OrderModel>> getOrdersByCustomer(String customerId) async {
    try {
      QuerySnapshot snapshot = await _firestore
          .collection(_collection)
          .where('customerId', isEqualTo: customerId)
          .orderBy('orderDate', descending: true)
          .get();
      return snapshot.docs
          .map((doc) => OrderModel.fromFirestore(doc))
          .toList();
    } catch (e) {
      throw Exception('Lỗi lấy đơn hàng của khách hàng: $e');
    }
  }

  // Get Orders by Status
  Future<List<OrderModel>> getOrdersByStatus(String status) async {
    try {
      QuerySnapshot snapshot = await _firestore
          .collection(_collection)
          .where('status', isEqualTo: status)
          .orderBy('orderDate', descending: true)
          .get();
      return snapshot.docs
          .map((doc) => OrderModel.fromFirestore(doc))
          .toList();
    } catch (e) {
      throw Exception('Lỗi lấy đơn hàng theo trạng thái: $e');
    }
  }

  // Get Order by ID
  Future<OrderModel?> getOrderById(String orderId) async {
    try {
      DocumentSnapshot doc =
          await _firestore.collection(_collection).doc(orderId).get();
      if (doc.exists) {
        return OrderModel.fromFirestore(doc);
      }
      return null;
    } catch (e) {
      throw Exception('Lỗi lấy thông tin đơn hàng: $e');
    }
  }

  // Get all orders
  Future<List<OrderModel>> getAllOrders() async {
    try {
      QuerySnapshot snapshot = await _firestore
          .collection(_collection)
          .orderBy('orderDate', descending: true)
          .get();
      return snapshot.docs
          .map((doc) => OrderModel.fromFirestore(doc))
          .toList();
    } catch (e) {
      throw Exception('Lỗi lấy danh sách đơn hàng: $e');
    }
  }

  // Stream orders by customer
  Stream<List<OrderModel>> getOrdersByCustomerStream(String customerId) {
    return _firestore
        .collection(_collection)
        .where('customerId', isEqualTo: customerId)
        .orderBy('orderDate', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => OrderModel.fromFirestore(doc))
            .toList());
  }

  // Get shipping fee
  double getShippingFee() => _shippingFee;

  // Calculate total
  double calculateTotal(double subtotal) => subtotal + _shippingFee;
}
