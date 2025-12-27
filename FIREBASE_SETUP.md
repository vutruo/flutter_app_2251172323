# 🔥 Hướng Dẫn Setup Firebase

## ✅ Firebase đã được cấu hình trong dự án

File `lib/firebase_options.dart` chứa các thông tin Firebase cho ứng dụng.

---

## 📋 Các Bước Đã Hoàn Thành

### 1. ✅ Firebase Core Initialized
```dart
// main.dart
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}
```

### 2. ✅ Firestore Collections Cần Tạo

Vào **Firebase Console** (https://console.firebase.google.com/) và tạo:

#### Collection 1: **customers**
```json
{
  "customerId": "string",
  "email": "string",
  "fullName": "string",
  "phoneNumber": "string",
  "address": "string",
  "city": "string",
  "postalCode": "string",
  "createdAt": "timestamp",
  "isActive": "boolean"
}
```

#### Collection 2: **products**
```json
{
  "productId": "string",
  "name": "string",
  "description": "string",
  "price": "number",
  "category": "string",
  "brand": "string",
  "stock": "number",
  "imageUrl": "string",
  "rating": "number",
  "reviewCount": "number",
  "isAvailable": "boolean",
  "createdAt": "timestamp"
}
```

#### Collection 3: **orders**
```json
{
  "orderId": "string",
  "customerId": "string",
  "items": "array",
  "subtotal": "number",
  "shippingFee": "number",
  "total": "number",
  "orderDate": "timestamp",
  "shippingAddress": "string",
  "status": "string",
  "paymentMethod": "string",
  "paymentStatus": "string",
  "notes": "string"
}
```

---

## 🔑 Firestore Security Rules

Thay đổi Firestore Rules sang:

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    
    // Customers collection
    match /customers/{customerId} {
      allow read: if request.auth.uid == customerId;
      allow create: if request.auth != null;
      allow update: if request.auth.uid == customerId;
      allow delete: if request.auth.uid == customerId;
    }
    
    // Products collection (public read)
    match /products/{document=**} {
      allow read: if true;
      allow write: if false; // Chỉ admin
    }
    
    // Orders collection
    match /orders/{orderId} {
      allow read: if request.auth != null && resource.data.customerId == request.auth.uid;
      allow create: if request.auth != null && request.resource.data.customerId == request.auth.uid;
      allow update: if request.auth != null && resource.data.customerId == request.auth.uid;
      allow delete: if false; // Không xóa, chỉ cancel
    }
  }
}
```

---

## 🧪 Dữ Liệu Test (Sample Data)

### Sample Products
```json
[
  {
    "productId": "PROD001",
    "name": "iPhone 15 Pro",
    "description": "Điện thoại cao cấp nhất hiện nay",
    "price": 25990000,
    "category": "Electronics",
    "brand": "Apple",
    "stock": 50,
    "imageUrl": "https://via.placeholder.com/400",
    "rating": 4.8,
    "reviewCount": 250,
    "isAvailable": true,
    "createdAt": "2024-01-01"
  },
  {
    "productId": "PROD002",
    "name": "T-Shirt Cotton",
    "description": "Áo phông 100% cotton cao cấp",
    "price": 299000,
    "category": "Clothing",
    "brand": "Nike",
    "stock": 200,
    "imageUrl": "https://via.placeholder.com/400",
    "rating": 4.5,
    "reviewCount": 150,
    "isAvailable": true,
    "createdAt": "2024-01-01"
  }
]
```

---

## 🚀 Cách Thêm Dữ Liệu Test Vào Firebase

### Option 1: Dùng Firebase Console
1. Vào https://console.firebase.google.com/
2. Chọn project của bạn
3. Vào Firestore Database
4. Tạo collection mới
5. Thêm documents theo mẫu ở trên

### Option 2: Dùng Flutter Code
Chạy đoạn code này một lần để seed dữ liệu:

```dart
Future<void> seedDemoData() async {
  final firestore = FirebaseFirestore.instance;
  
  // Add sample products
  final products = [
    {
      'productId': 'PROD001',
      'name': 'iPhone 15 Pro',
      'description': 'Điện thoại cao cấp',
      'price': 25990000.0,
      'category': 'Electronics',
      'brand': 'Apple',
      'stock': 50,
      'imageUrl': 'https://via.placeholder.com/400',
      'rating': 4.8,
      'reviewCount': 250,
      'isAvailable': true,
      'createdAt': Timestamp.now(),
    },
    // Thêm các sản phẩm khác...
  ];
  
  for (var product in products) {
    await firestore
        .collection('products')
        .doc(product['productId'])
        .set(product);
  }
}
```

---

## 📝 Firestore Indexes (Nếu Cần)

Nếu gặp lỗi về composite indexes, Firebase sẽ tự gợi ý tạo. Chỉ cần click vào link và tạo.

---

## ✅ Kiểm Tra Kết Nối

Chạy ứng dụng và thử:
1. ✅ Đăng ký tài khoản mới
2. ✅ Đăng nhập
3. ✅ Xem danh sách sản phẩm
4. ✅ Thêm vào giỏ hàng
5. ✅ Đặt hàng
6. ✅ Xem đơn hàng

---

## 🐛 Troubleshooting

| Lỗi | Giải Pháp |
|-----|---------|
| **"Permission denied"** | Kiểm tra Firestore Rules |
| **"Document not found"** | Đảm bảo collections đã tạo |
| **"Authentication error"** | Kiểm tra Firebase config |
| **Slow loading** | Kiểm tra Firestore indexes |

---

## 📞 Hỗ Trợ

Nếu có vấn đề:
- Kiểm tra Firebase Console logs
- Xem error messages trong debug console
- Đảm bảo network connection OK
