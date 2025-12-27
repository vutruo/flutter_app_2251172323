import 'package:cloud_firestore/cloud_firestore.dart';
import 'order_item_model.dart';

class OrderModel {
  final String orderId;
  final String customerId;
  final List<OrderItemModel> items;
  final double subtotal;
  final double shippingFee;
  final double total;
  final DateTime orderDate;
  final String shippingAddress;
  final String status;
  final String paymentMethod;
  final String paymentStatus;
  final String? notes;

  OrderModel({
    required this.orderId,
    required this.customerId,
    required this.items,
    required this.subtotal,
    required this.shippingFee,
    required this.total,
    required this.orderDate,
    required this.shippingAddress,
    required this.status,
    required this.paymentMethod,
    required this.paymentStatus,
    this.notes,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    List<OrderItemModel> items = [];
    if (json['items'] != null) {
      items = (json['items'] as List)
          .map((item) => OrderItemModel.fromJson(item as Map<String, dynamic>))
          .toList();
    }

    return OrderModel(
      orderId: json['orderId'] ?? '',
      customerId: json['customerId'] ?? '',
      items: items,
      subtotal: (json['subtotal'] ?? 0.0).toDouble(),
      shippingFee: (json['shippingFee'] ?? 0.0).toDouble(),
      total: (json['total'] ?? 0.0).toDouble(),
      orderDate: json['orderDate'] is Timestamp
          ? (json['orderDate'] as Timestamp).toDate()
          : DateTime.now(),
      shippingAddress: json['shippingAddress'] ?? '',
      status: json['status'] ?? 'pending',
      paymentMethod: json['paymentMethod'] ?? 'cash',
      paymentStatus: json['paymentStatus'] ?? 'pending',
      notes: json['notes'],
    );
  }

  factory OrderModel.fromFirestore(DocumentSnapshot doc) {
    return OrderModel.fromJson(doc.data() as Map<String, dynamic>);
  }

  Map<String, dynamic> toJson() {
    return {
      'orderId': orderId,
      'customerId': customerId,
      'items': items.map((item) => item.toJson()).toList(),
      'subtotal': subtotal,
      'shippingFee': shippingFee,
      'total': total,
      'orderDate': Timestamp.fromDate(orderDate),
      'shippingAddress': shippingAddress,
      'status': status,
      'paymentMethod': paymentMethod,
      'paymentStatus': paymentStatus,
      'notes': notes,
    };
  }

  OrderModel copyWith({
    String? orderId,
    String? customerId,
    List<OrderItemModel>? items,
    double? subtotal,
    double? shippingFee,
    double? total,
    DateTime? orderDate,
    String? shippingAddress,
    String? status,
    String? paymentMethod,
    String? paymentStatus,
    String? notes,
  }) {
    return OrderModel(
      orderId: orderId ?? this.orderId,
      customerId: customerId ?? this.customerId,
      items: items ?? this.items,
      subtotal: subtotal ?? this.subtotal,
      shippingFee: shippingFee ?? this.shippingFee,
      total: total ?? this.total,
      orderDate: orderDate ?? this.orderDate,
      shippingAddress: shippingAddress ?? this.shippingAddress,
      status: status ?? this.status,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      paymentStatus: paymentStatus ?? this.paymentStatus,
      notes: notes ?? this.notes,
    );
  }
}
