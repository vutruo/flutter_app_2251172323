import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:faker/faker.dart';

class SeedData {
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  static final faker = Faker();

  /// Seed dữ liệu mẫu vào Firestore
  static Future<void> seedAllData() async {
    try {
      print('🌱 Bắt đầu seed dữ liệu...');
      await seedCustomers();
      await seedProducts();
      await seedOrders();
      print('✅ Hoàn thành seed dữ liệu!');
    } catch (e) {
      print('❌ Lỗi khi seed dữ liệu: $e');
    }
  }

  /// Seed 5 customers mẫu
  static Future<void> seedCustomers() async {
    print('📝 Seed customers...');
    
    final customers = [
      {
        'customerId': 'CUST001',
        'email': 'nguyenvana@gmail.com',
        'fullName': 'Nguyễn Văn A',
        'phoneNumber': '0912345678',
        'address': '123 Đường Lê Lợi',
        'city': 'Hồ Chí Minh',
        'postalCode': '700000',
        'createdAt': Timestamp.now(),
        'isActive': true,
      },
      {
        'customerId': 'CUST002',
        'email': 'tranthib@gmail.com',
        'fullName': 'Trần Thị B',
        'phoneNumber': '0923456789',
        'address': '456 Đường Trần Hưng Đạo',
        'city': 'Hà Nội',
        'postalCode': '100000',
        'createdAt': Timestamp.now(),
        'isActive': true,
      },
      {
        'customerId': 'CUST003',
        'email': 'phuc.nguyen@yahoo.com',
        'fullName': 'Nguyễn Văn Phúc',
        'phoneNumber': '0934567890',
        'address': '789 Đường Nguyễn Huệ',
        'city': 'Đà Nẵng',
        'postalCode': '550000',
        'createdAt': Timestamp.now(),
        'isActive': true,
      },
      {
        'customerId': 'CUST004',
        'email': 'lisa.nguyen@hotmail.com',
        'fullName': 'Nguyễn Thị Lisa',
        'phoneNumber': '0945678901',
        'address': '321 Đường Võ Văn Tần',
        'city': 'Hồ Chí Minh',
        'postalCode': '700000',
        'createdAt': Timestamp.now(),
        'isActive': true,
      },
      {
        'customerId': 'CUST005',
        'email': 'david.smith@gmail.com',
        'fullName': 'David Smith',
        'phoneNumber': '0956789012',
        'address': '654 Đường Bạch Đằng',
        'city': 'Cần Thơ',
        'postalCode': '900000',
        'createdAt': Timestamp.now(),
        'isActive': true,
      },
    ];

    for (final customer in customers) {
      await _firestore.collection('customers').doc(customer['customerId'] as String).set(customer);
    }
    print('✓ Đã thêm 5 customers');
  }

  /// Seed 15+ products mẫu
  static Future<void> seedProducts() async {
    print('📝 Seed products...');
    
    final products = [
      // Electronics (5)
      {
        'productId': 'PROD001',
        'name': 'iPhone 15 Pro Max',
        'description': 'Smartphone cao cấp với camera 48MP, chip A17 Pro',
        'price': 35000000,
        'category': 'Điện Tử',
        'brand': 'Apple',
        'stock': 10,
        'imageUrl': 'https://picsum.photos/300/300?random=1',
        'rating': 4.8,
        'reviewCount': 245,
        'isAvailable': true,
        'createdAt': Timestamp.now(),
      },
      {
        'productId': 'PROD002',
        'name': 'Samsung Galaxy S24 Ultra',
        'description': 'Điện thoại flagship với màn hình AMOLED 120Hz',
        'price': 28000000,
        'category': 'Điện Tử',
        'brand': 'Samsung',
        'stock': 8,
        'imageUrl': 'https://picsum.photos/300/300?random=2',
        'rating': 4.7,
        'reviewCount': 189,
        'isAvailable': true,
        'createdAt': Timestamp.now(),
      },
      {
        'productId': 'PROD003',
        'name': 'MacBook Pro 16 M3',
        'description': 'Laptop chuyên nghiệp với chip M3, RAM 16GB',
        'price': 65000000,
        'category': 'Điện Tử',
        'brand': 'Apple',
        'stock': 5,
        'imageUrl': 'https://picsum.photos/300/300?random=3',
        'rating': 4.9,
        'reviewCount': 156,
        'isAvailable': true,
        'createdAt': Timestamp.now(),
      },
      {
        'productId': 'PROD004',
        'name': 'iPad Air 6',
        'description': 'Máy tính bảng mạnh mẽ cho sáng tạo nội dung',
        'price': 18000000,
        'category': 'Điện Tử',
        'brand': 'Apple',
        'stock': 0,
        'imageUrl': 'https://picsum.photos/300/300?random=4',
        'rating': 4.6,
        'reviewCount': 134,
        'isAvailable': false,
        'createdAt': Timestamp.now(),
      },
      {
        'productId': 'PROD005',
        'name': 'Sony WH-1000XM5 Headphones',
        'description': 'Tai nghe chống ồn cao cấp với pin 30 giờ',
        'price': 8500000,
        'category': 'Điện Tử',
        'brand': 'Sony',
        'stock': 15,
        'imageUrl': 'https://picsum.photos/300/300?random=5',
        'rating': 4.8,
        'reviewCount': 423,
        'isAvailable': true,
        'createdAt': Timestamp.now(),
      },
      // Fashion (5)
      {
        'productId': 'PROD006',
        'name': 'Áo Sơ Mi Nam Premium',
        'description': 'Áo sơ mi cotton 100% cao cấp, thoáng mát',
        'price': 450000,
        'category': 'Thời Trang',
        'brand': 'Zara',
        'stock': 25,
        'imageUrl': 'https://picsum.photos/300/300?random=6',
        'rating': 4.5,
        'reviewCount': 89,
        'isAvailable': true,
        'createdAt': Timestamp.now(),
      },
      {
        'productId': 'PROD007',
        'name': 'Quần Jeans Skinny Nam',
        'description': 'Quần jeans bền chắc, phong cách trẻ trung',
        'price': 599000,
        'category': 'Thời Trang',
        'brand': 'Levi\'s',
        'stock': 18,
        'imageUrl': 'https://picsum.photos/300/300?random=7',
        'rating': 4.4,
        'reviewCount': 67,
        'isAvailable': true,
        'createdAt': Timestamp.now(),
      },
      {
        'productId': 'PROD008',
        'name': 'Váy Maxi Nữ Cao Cấp',
        'description': 'Váy maxi thời trang, phù hợp các sự kiện',
        'price': 899000,
        'category': 'Thời Trang',
        'brand': 'H&M',
        'stock': 12,
        'imageUrl': 'https://picsum.photos/300/300?random=8',
        'rating': 4.6,
        'reviewCount': 145,
        'isAvailable': true,
        'createdAt': Timestamp.now(),
      },
      {
        'productId': 'PROD009',
        'name': 'Giày Thể Thao Chạy Bộ',
        'description': 'Giày chạy bộ nhẹ, đệm gốt chống sốc',
        'price': 1200000,
        'category': 'Thời Trang',
        'brand': 'Nike',
        'stock': 20,
        'imageUrl': 'https://picsum.photos/300/300?random=9',
        'rating': 4.7,
        'reviewCount': 234,
        'isAvailable': true,
        'createdAt': Timestamp.now(),
      },
      {
        'productId': 'PROD010',
        'name': 'Áo Khoác Jean Nam',
        'description': 'Áo khoác jean vintage, thoải mái và ấm',
        'price': 750000,
        'category': 'Thời Trang',
        'brand': 'Guess',
        'stock': 14,
        'imageUrl': 'https://picsum.photos/300/300?random=10',
        'rating': 4.5,
        'reviewCount': 112,
        'isAvailable': true,
        'createdAt': Timestamp.now(),
      },
      // Beauty & Care (3)
      {
        'productId': 'PROD011',
        'name': 'Serum Vitamin C Dưỡng Da',
        'description': 'Serum trắng da, chống oxy hóa toàn diện',
        'price': 350000,
        'category': 'Làm Đẹp',
        'brand': 'SK-II',
        'stock': 30,
        'imageUrl': 'https://picsum.photos/300/300?random=11',
        'rating': 4.6,
        'reviewCount': 267,
        'isAvailable': true,
        'createdAt': Timestamp.now(),
      },
      {
        'productId': 'PROD012',
        'name': 'Mặt Nạ Hydrating Mask',
        'description': 'Mặt nạ hydrating, cấp nước sâu cho da',
        'price': 180000,
        'category': 'Làm Đẹp',
        'brand': 'Shiseido',
        'stock': 22,
        'imageUrl': 'https://picsum.photos/300/300?random=12',
        'rating': 4.5,
        'reviewCount': 198,
        'isAvailable': true,
        'createdAt': Timestamp.now(),
      },
      {
        'productId': 'PROD013',
        'name': 'Kem Chống Nắng SPF 50',
        'description': 'Kem chống nắng toàn thân, bảo vệ tối đa',
        'price': 280000,
        'category': 'Làm Đẹp',
        'brand': 'Olay',
        'stock': 0,
        'imageUrl': 'https://picsum.photos/300/300?random=13',
        'rating': 4.4,
        'reviewCount': 156,
        'isAvailable': false,
        'createdAt': Timestamp.now(),
      },
      // Food & Drinks (2)
      {
        'productId': 'PROD014',
        'name': 'Cà Phê Arabica Premium 500g',
        'description': 'Cà phê arabica nhập khẩu từ Ethiopia, hương thơm đặc biệt',
        'price': 280000,
        'category': 'Thực Phẩm',
        'brand': 'Trung Nguyên',
        'stock': 16,
        'imageUrl': 'https://picsum.photos/300/300?random=14',
        'rating': 4.7,
        'reviewCount': 289,
        'isAvailable': true,
        'createdAt': Timestamp.now(),
      },
      {
        'productId': 'PROD015',
        'name': 'Nước Ngoại Tây Kỳ Mật Ong',
        'description': 'Nước uống hữu cơ với mật ong thiên nhiên, bổ dung và tốt cho sức khỏe',
        'price': 45000,
        'category': 'Thực Phẩm',
        'brand': 'Ngoại Tây Kỳ',
        'stock': 50,
        'imageUrl': 'https://picsum.photos/300/300?random=15',
        'rating': 4.3,
        'reviewCount': 134,
        'isAvailable': true,
        'createdAt': Timestamp.now(),
      },
    ];

    for (final product in products) {
      await _firestore.collection('products').doc(product['productId'] as String).set(product);
    }
    print('✓ Đã thêm 15 products');
  }

  /// Seed 8+ orders mẫu
  static Future<void> seedOrders() async {
    print('📝 Seed orders...');
    
    final orders = [
      {
        'orderId': 'ORD001',
        'customerId': 'CUST001',
        'orderDate': Timestamp.fromDate(DateTime.now().subtract(Duration(days: 15))),
        'items': [
          {
            'productId': 'PROD001',
            'productName': 'iPhone 15 Pro Max',
            'quantity': 1,
            'price': 35000000,
          },
          {
            'productId': 'PROD005',
            'productName': 'Sony WH-1000XM5 Headphones',
            'quantity': 1,
            'price': 8500000,
          },
        ],
        'subtotal': 43500000,
        'shippingFee': 30000,
        'total': 43530000,
        'shippingAddress': '123 Đường Lê Lợi, Hồ Chí Minh',
        'paymentMethod': 'card',
        'paymentStatus': 'paid',
        'status': 'delivered',
        'createdAt': Timestamp.fromDate(DateTime.now().subtract(Duration(days: 15))),
        'updatedAt': Timestamp.now(),
        'notes': 'Giao hàng thành công',
      },
      {
        'orderId': 'ORD002',
        'customerId': 'CUST002',
        'orderDate': Timestamp.fromDate(DateTime.now().subtract(Duration(days: 10))),
        'items': [
          {
            'productId': 'PROD006',
            'productName': 'Áo Sơ Mi Nam Premium',
            'quantity': 2,
            'price': 450000,
          },
          {
            'productId': 'PROD009',
            'productName': 'Giày Thể Thao Chạy Bộ',
            'quantity': 1,
            'price': 1200000,
          },
        ],
        'subtotal': 1900000,
        'shippingFee': 30000,
        'total': 1930000,
        'shippingAddress': '456 Đường Trần Hưng Đạo, Hà Nội',
        'paymentMethod': 'bank_transfer',
        'paymentStatus': 'paid',
        'status': 'shipped',
        'createdAt': Timestamp.fromDate(DateTime.now().subtract(Duration(days: 10))),
        'updatedAt': Timestamp.now(),
        'notes': 'Đã gửi từ kho',
      },
      {
        'orderId': 'ORD003',
        'customerId': 'CUST003',
        'orderDate': Timestamp.fromDate(DateTime.now().subtract(Duration(days: 7))),
        'items': [
          {
            'productId': 'PROD003',
            'productName': 'MacBook Pro 16 M3',
            'quantity': 1,
            'price': 65000000,
          },
        ],
        'subtotal': 65000000,
        'shippingFee': 30000,
        'total': 65030000,
        'shippingAddress': '789 Đường Nguyễn Huệ, Đà Nẵng',
        'paymentMethod': 'card',
        'paymentStatus': 'paid',
        'status': 'processing',
        'createdAt': Timestamp.fromDate(DateTime.now().subtract(Duration(days: 7))),
        'updatedAt': Timestamp.now(),
        'notes': 'Đang chuẩn bị lấy hàng',
      },
      {
        'orderId': 'ORD004',
        'customerId': 'CUST004',
        'orderDate': Timestamp.fromDate(DateTime.now().subtract(Duration(days: 5))),
        'items': [
          {
            'productId': 'PROD011',
            'productName': 'Serum Vitamin C Dưỡng Da',
            'quantity': 2,
            'price': 350000,
          },
          {
            'productId': 'PROD012',
            'productName': 'Mặt Nạ Hydrating Mask',
            'quantity': 1,
            'price': 180000,
          },
        ],
        'subtotal': 880000,
        'shippingFee': 30000,
        'total': 910000,
        'shippingAddress': '321 Đường Võ Văn Tần, Hồ Chí Minh',
        'paymentMethod': 'cash',
        'paymentStatus': 'pending',
        'status': 'confirmed',
        'createdAt': Timestamp.fromDate(DateTime.now().subtract(Duration(days: 5))),
        'updatedAt': Timestamp.now(),
        'notes': null,
      },
      {
        'orderId': 'ORD005',
        'customerId': 'CUST005',
        'orderDate': Timestamp.fromDate(DateTime.now().subtract(Duration(days: 3))),
        'items': [
          {
            'productId': 'PROD014',
            'productName': 'Cà Phê Arabica Premium 500g',
            'quantity': 3,
            'price': 280000,
          },
        ],
        'subtotal': 840000,
        'shippingFee': 30000,
        'total': 870000,
        'shippingAddress': '654 Đường Bạch Đằng, Cần Thơ',
        'paymentMethod': 'bank_transfer',
        'paymentStatus': 'paid',
        'status': 'pending',
        'createdAt': Timestamp.fromDate(DateTime.now().subtract(Duration(days: 3))),
        'updatedAt': Timestamp.now(),
        'notes': 'Chờ xác nhận',
      },
      {
        'orderId': 'ORD006',
        'customerId': 'CUST001',
        'orderDate': Timestamp.fromDate(DateTime.now().subtract(Duration(days: 2))),
        'items': [
          {
            'productId': 'PROD007',
            'productName': 'Quần Jeans Skinny Nam',
            'quantity': 1,
            'price': 599000,
          },
          {
            'productId': 'PROD010',
            'productName': 'Áo Khoác Jean Nam',
            'quantity': 1,
            'price': 750000,
          },
        ],
        'subtotal': 1349000,
        'shippingFee': 30000,
        'total': 1379000,
        'shippingAddress': '123 Đường Lê Lợi, Hồ Chí Minh',
        'paymentMethod': 'card',
        'paymentStatus': 'paid',
        'status': 'cancelled',
        'createdAt': Timestamp.fromDate(DateTime.now().subtract(Duration(days: 2))),
        'updatedAt': Timestamp.now(),
        'notes': 'Khách hàng hủy đơn',
      },
      {
        'orderId': 'ORD007',
        'customerId': 'CUST002',
        'orderDate': Timestamp.now(),
        'items': [
          {
            'productId': 'PROD008',
            'productName': 'Váy Maxi Nữ Cao Cấp',
            'quantity': 1,
            'price': 899000,
          },
        ],
        'subtotal': 899000,
        'shippingFee': 30000,
        'total': 929000,
        'shippingAddress': '456 Đường Trần Hưng Đạo, Hà Nội',
        'paymentMethod': 'cash',
        'paymentStatus': 'pending',
        'status': 'pending',
        'createdAt': Timestamp.now(),
        'updatedAt': Timestamp.now(),
        'notes': null,
      },
      {
        'orderId': 'ORD008',
        'customerId': 'CUST003',
        'orderDate': Timestamp.fromDate(DateTime.now().subtract(Duration(days: 20))),
        'items': [
          {
            'productId': 'PROD002',
            'productName': 'Samsung Galaxy S24 Ultra',
            'quantity': 1,
            'price': 28000000,
          },
          {
            'productId': 'PROD015',
            'productName': 'Nước Ngoại Tây Kỳ Mật Ong',
            'quantity': 5,
            'price': 45000,
          },
        ],
        'subtotal': 28225000,
        'shippingFee': 30000,
        'total': 28255000,
        'shippingAddress': '789 Đường Nguyễn Huệ, Đà Nẵng',
        'paymentMethod': 'card',
        'paymentStatus': 'paid',
        'status': 'delivered',
        'createdAt': Timestamp.fromDate(DateTime.now().subtract(Duration(days: 20))),
        'updatedAt': Timestamp.now(),
        'notes': 'Giao hàng thành công, khách hàng đã nhận',
      },
    ];

    for (final order in orders) {
      await _firestore.collection('orders').doc(order['orderId'] as String).set(order);
    }
    print('✓ Đã thêm 8 orders');
  }
}
