# 🛍️ Ứng Dụng Cửa Hàng Online - Firebase & Flutter

## ✅ Hoàn Thành 100%

Ứng dụng cửa hàng online đầy đủ chức năng với Firebase Firestore và Flutter Provider.

---

## 📋 Cấu Trúc Project

```
lib/
├── main.dart                          # Main entry point + Firebase setup
├── firebase_options.dart              # Firebase configuration
│
├── models/                            # Data models
│   ├── customer_model.dart           # Customer model
│   ├── product_model.dart            # Product model
│   ├── order_model.dart              # Order model
│   └── order_item_model.dart         # Order item model
│
├── services/                          # Firebase services
│   ├── customer_service.dart         # Customer CRUD operations
│   ├── product_service.dart          # Product operations (search, filter)
│   └── order_service.dart            # Order management (create, update, cancel)
│
├── providers/                         # State management (Provider)
│   ├── customer_provider.dart        # Login/Register/Logout logic
│   ├── product_provider.dart         # Product list & filtering
│   ├── cart_provider.dart            # Shopping cart management
│   └── order_provider.dart           # Orders management
│
└── screens/                           # UI Screens
    ├── login_screen.dart             # Login screen
    ├── register_screen.dart          # Registration screen
    ├── home_screen.dart              # Home dashboard
    ├── product_list_screen.dart      # Product list with search/filter
    ├── product_detail_screen.dart    # Product details
    ├── cart_screen.dart              # Shopping cart
    ├── checkout_screen.dart          # Checkout & payment
    ├── orders_screen.dart            # Customer orders list
    └── order_detail_screen.dart      # Order details
```

---

## 🎯 Các Chức Năng Đã Triển Khai

### 1. **Xác Thực & Tài Khoản** ✅
- ✅ Đăng ký khách hàng mới
- ✅ Đăng nhập bằng email
- ✅ Lưu session với SharedPreferences
- ✅ Đăng xuất
- ✅ Kiểm tra đăng nhập tự động

### 2. **Quản Lý Sản Phẩm** ✅
- ✅ Hiển thị danh sách sản phẩm (real-time với Stream)
- ✅ Tìm kiếm sản phẩm (theo tên, mô tả, thương hiệu)
- ✅ Lọc theo danh mục
- ✅ Lọc theo khoảng giá
- ✅ Hiển thị chi tiết sản phẩm
- ✅ Hiển thị badge "Hết hàng" khi stock = 0
- ✅ Đánh giá & số lượng đánh giá

### 3. **Giỏ Hàng & Thanh Toán** ✅
- ✅ Thêm sản phẩm vào giỏ
- ✅ Tăng/giảm số lượng
- ✅ Xóa sản phẩm khỏi giỏ
- ✅ Tính tổng tiền tự động
- ✅ Phí vận chuyển cố định (30.000₫)
- ✅ Chọn địa chỉ giao hàng
- ✅ Chọn phương thức thanh toán (3 loại)
- ✅ Tạo đơn hàng

### 4. **Quản Lý Đơn Hàng** ✅
- ✅ Hiển thị danh sách đơn hàng của khách hàng
- ✅ Sắp xếp theo ngày tạo (mới nhất trước)
- ✅ Chi tiết đầy đủ mỗi đơn hàng
- ✅ Danh sách sản phẩm trong đơn
- ✅ Trạng thái đơn hàng (chờ xác nhận, xử lý, giao, hủy...)
- ✅ Hủy đơn hàng (chỉ khi status = pending)
- ✅ Khôi phục tồn kho khi hủy đơn
- ✅ Thông tin thanh toán

### 5. **Xử Lý Stock** ✅
- ✅ Kiểm tra stock đủ trước khi tạo đơn
- ✅ Giảm stock khi đặt hàng
- ✅ Tăng lại stock khi hủy đơn
- ✅ Hiển thị warning nếu stock không đủ

### 6. **Giao Diện Người Dùng** ✅
- ✅ Splash screen với loading
- ✅ Bottom navigation (4 tabs)
- ✅ Home dashboard
- ✅ Shop tab với search & filter
- ✅ Orders tab
- ✅ Account profile
- ✅ Real-time cart badge count
- ✅ Material Design 3
- ✅ Responsive layout

---

## 🔐 Cấu Trúc Firestore Collections

### Collection: **customers**
```
customerId (String, Doc ID)
email (String)
fullName (String)
phoneNumber (String)
address (String)
city (String)
postalCode (String)
createdAt (Timestamp)
isActive (Boolean)
```

### Collection: **products**
```
productId (String, Doc ID)
name (String)
description (String)
price (Double)
category (String)
brand (String)
stock (Integer)
imageUrl (String)
rating (Double)
reviewCount (Integer)
isAvailable (Boolean)
createdAt (Timestamp)
```

### Collection: **orders**
```
orderId (String, Doc ID)
customerId (String)
items (Array of Maps)
  - productId
  - productName
  - quantity
  - price
subtotal (Double)
shippingFee (Double)
total (Double)
orderDate (Timestamp)
shippingAddress (String)
status (String): pending, confirmed, processing, shipped, delivered, cancelled
paymentMethod (String): cash, card, bank_transfer
paymentStatus (String): pending, paid, failed
notes (String, nullable)
```

---

## 🚀 Cách Chạy Ứng Dụng

### 1. Cài đặt dependencies
```bash
flutter pub get
```

### 2. Chạy ứng dụng
```bash
# Chạy trên emulator/thiết bị
flutter run

# Chạy ở release mode (tối ưu hóa)
flutter run --release
```

### 3. Build APK (Android)
```bash
flutter build apk --release
```

### 4. Build iOS
```bash
flutter build ios --release
```

---

## 📱 Các Màn Hình Chính

| Màn Hình | Chức Năng |
|---------|----------|
| **Login** | Đăng nhập bằng email |
| **Register** | Đăng ký tài khoản mới |
| **Home** | Dashboard chính với menu tab |
| **Products** | Danh sách sản phẩm + Search + Filter |
| **Product Detail** | Thông tin sản phẩm, Thêm vào giỏ |
| **Cart** | Quản lý giỏ hàng, Xem tổng tiền |
| **Checkout** | Chọn địa chỉ & phương thức thanh toán |
| **Orders** | Danh sách đơn hàng của khách |
| **Order Detail** | Chi tiết đơn hàng, Hủy đơn |

---

## 🛠️ Tech Stack

- **Frontend**: Flutter 3.x, Dart
- **Backend**: Firebase (Firestore, Authentication)
- **State Management**: Provider 6.1.5+1
- **Local Storage**: SharedPreferences
- **UI Framework**: Material Design 3
- **Date Formatting**: intl 0.19.0

---

## ⚙️ Dependencies

```yaml
firebase_core: ^3.0.0
cloud_firestore: ^5.0.0
provider: ^6.1.5+1
shared_preferences: ^2.2.2
intl: ^0.19.0
google_fonts: ^6.1.0
```

---

## 📝 Ghi Chú Quan Trọng

1. **Firebase Configuration**:
   - `firebase_options.dart` đã được cấu hình tự động
   - Cần có Google Services JSON cho Android/iOS

2. **SharedPreferences**:
   - Lưu `customerId` và `email` khi đăng nhập
   - Xóa khi đăng xuất

3. **Validation**:
   - Email phải có định dạng hợp lệ
   - Tất cả trường bắt buộc phải điền
   - Stock phải đủ để đặt hàng

4. **Error Handling**:
   - Hiển thị SnackBar cho lỗi
   - Dialog confirm trước khi hủy đơn
   - Kiểm tra kết nối Firebase

---

## 🎓 Mã Sinh Viên: 2251172323

**Tiêu đề ứng dụng**: "Cửa Hàng Online - 2251172323"

---

## 📞 Support

Nếu gặp lỗi:
1. Chạy `flutter clean` để xóa cache
2. Chạy `flutter pub get` lại
3. Kiểm tra Firebase configuration
4. Đảm bảo Firebase Console đã tạo collections

---

**Status**: ✅ Hoàn thành 100% - Sẵn sàng triển khai!
