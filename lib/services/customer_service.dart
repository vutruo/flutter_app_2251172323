import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/customer_model.dart';

class CustomerService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String _collection = 'customers';

  // Add Customer
  Future<void> addCustomer(CustomerModel customer) async {
    await _firestore
        .collection(_collection)
        .doc(customer.customerId)
        .set(customer.toJson());
  }

  // Get Customer by ID
  Future<CustomerModel?> getCustomerById(String customerId) async {
    try {
      DocumentSnapshot doc =
          await _firestore.collection(_collection).doc(customerId).get();
      if (doc.exists) {
        return CustomerModel.fromFirestore(doc);
      }
      return null;
    } catch (e) {
      throw Exception('Lỗi lấy thông tin khách hàng: $e');
    }
  }

  // Get all customers
  Future<List<CustomerModel>> getAllCustomers() async {
    try {
      QuerySnapshot snapshot = await _firestore.collection(_collection).get();
      return snapshot.docs
          .map((doc) => CustomerModel.fromFirestore(doc))
          .toList();
    } catch (e) {
      throw Exception('Lỗi lấy danh sách khách hàng: $e');
    }
  }

  // Update Customer
  Future<void> updateCustomer(CustomerModel customer) async {
    try {
      await _firestore
          .collection(_collection)
          .doc(customer.customerId)
          .update(customer.toJson());
    } catch (e) {
      throw Exception('Lỗi cập nhật khách hàng: $e');
    }
  }

  // Delete Customer (check if has active orders)
  Future<void> deleteCustomer(String customerId) async {
    try {
      // Check if customer has active orders
      QuerySnapshot orders = await FirebaseFirestore.instance
          .collection('orders')
          .where('customerId', isEqualTo: customerId)
          .where('status', whereIn: ['pending', 'confirmed', 'processing'])
          .get();

      if (orders.docs.isNotEmpty) {
        throw Exception(
            'Không thể xóa khách hàng có đơn hàng đang xử lý');
      }

      await _firestore.collection(_collection).doc(customerId).delete();
    } catch (e) {
      throw Exception('Lỗi xóa khách hàng: $e');
    }
  }

  // Check if customer exists
  Future<bool> customerExists(String email) async {
    try {
      QuerySnapshot snapshot = await _firestore
          .collection(_collection)
          .where('email', isEqualTo: email)
          .get();
      return snapshot.docs.isNotEmpty;
    } catch (e) {
      return false;
    }
  }

  // Stream customers
  Stream<List<CustomerModel>> getCustomersStream() {
    return _firestore
        .collection(_collection)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => CustomerModel.fromFirestore(doc))
            .toList());
  }
}
