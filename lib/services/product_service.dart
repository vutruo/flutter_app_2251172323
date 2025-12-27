import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/product_model.dart';

class ProductService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String _collection = 'products';

  // Add Product
  Future<void> addProduct(ProductModel product) async {
    await _firestore
        .collection(_collection)
        .doc(product.productId)
        .set(product.toJson());
  }

  // Get Product by ID
  Future<ProductModel?> getProductById(String productId) async {
    try {
      DocumentSnapshot doc =
          await _firestore.collection(_collection).doc(productId).get();
      if (doc.exists) {
        return ProductModel.fromFirestore(doc);
      }
      return null;
    } catch (e) {
      throw Exception('Lỗi lấy thông tin sản phẩm: $e');
    }
  }

  // Get all products
  Future<List<ProductModel>> getAllProducts() async {
    try {
      QuerySnapshot snapshot = await _firestore.collection(_collection).get();
      return snapshot.docs
          .map((doc) => ProductModel.fromFirestore(doc))
          .toList();
    } catch (e) {
      throw Exception('Lỗi lấy danh sách sản phẩm: $e');
    }
  }

  // Search products by name, description, brand
  Future<List<ProductModel>> searchProducts(String query) async {
    try {
      QuerySnapshot snapshot = await _firestore.collection(_collection).get();
      return snapshot.docs
          .map((doc) => ProductModel.fromFirestore(doc))
          .toList()
          .where((product) =>
              product.name.toLowerCase().contains(query.toLowerCase()) ||
              product.description
                  .toLowerCase()
                  .contains(query.toLowerCase()) ||
              product.brand.toLowerCase().contains(query.toLowerCase()))
          .toList();
    } catch (e) {
      throw Exception('Lỗi tìm kiếm sản phẩm: $e');
    }
  }

  // Filter by category
  Future<List<ProductModel>> getProductsByCategory(String category) async {
    try {
      QuerySnapshot snapshot = await _firestore
          .collection(_collection)
          .where('category', isEqualTo: category)
          .get();
      return snapshot.docs
          .map((doc) => ProductModel.fromFirestore(doc))
          .toList();
    } catch (e) {
      throw Exception('Lỗi lọc sản phẩm theo danh mục: $e');
    }
  }

  // Filter by price range
  Future<List<ProductModel>> getProductsByPriceRange(
      double minPrice, double maxPrice) async {
    try {
      QuerySnapshot snapshot = await _firestore
          .collection(_collection)
          .where('price', isGreaterThanOrEqualTo: minPrice)
          .where('price', isLessThanOrEqualTo: maxPrice)
          .get();
      return snapshot.docs
          .map((doc) => ProductModel.fromFirestore(doc))
          .toList();
    } catch (e) {
      throw Exception('Lỗi lọc sản phẩm theo giá: $e');
    }
  }

  // Update product
  Future<void> updateProduct(ProductModel product) async {
    try {
      await _firestore
          .collection(_collection)
          .doc(product.productId)
          .update(product.toJson());
    } catch (e) {
      throw Exception('Lỗi cập nhật sản phẩm: $e');
    }
  }

  // Update stock
  Future<void> updateStock(String productId, int newStock) async {
    try {
      await _firestore
          .collection(_collection)
          .doc(productId)
          .update({'stock': newStock});
    } catch (e) {
      throw Exception('Lỗi cập nhật tồn kho: $e');
    }
  }

  // Stream all products
  Stream<List<ProductModel>> getProductsStream() {
    return _firestore
        .collection(_collection)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => ProductModel.fromFirestore(doc))
            .toList());
  }

  // Stream products by category
  Stream<List<ProductModel>> getProductsByCategoryStream(String category) {
    return _firestore
        .collection(_collection)
        .where('category', isEqualTo: category)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => ProductModel.fromFirestore(doc))
            .toList());
  }

  // Get available products
  Future<List<ProductModel>> getAvailableProducts() async {
    try {
      QuerySnapshot snapshot = await _firestore
          .collection(_collection)
          .where('isAvailable', isEqualTo: true)
          .get();
      return snapshot.docs
          .map((doc) => ProductModel.fromFirestore(doc))
          .toList();
    } catch (e) {
      throw Exception('Lỗi lấy sản phẩm có sẵn: $e');
    }
  }

  // Get categories
  Future<List<String>> getCategories() async {
    try {
      QuerySnapshot snapshot = await _firestore.collection(_collection).get();
      Set<String> categories = {};
      for (var doc in snapshot.docs) {
        categories.add(doc['category'] ?? '');
      }
      return categories.toList();
    } catch (e) {
      throw Exception('Lỗi lấy danh mục: $e');
    }
  }
}
