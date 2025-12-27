# 🛍️ Cửa Hàng Online - E-commerce App

**Mã Sinh Viên:** 2251172323

Ứng dụng bán hàng trực tuyến hoàn chỉnh được xây dựng bằng **Flutter** và **Firebase Firestore**. Ứng dụng hỗ trợ đầy đủ các tính năng: đăng ký, đăng nhập, duyệt sản phẩm, quản lý giỏ hàng, đặt hàng, và theo dõi đơn hàng.

---

## ✨ Tính Năng Chính

### 🔐 **Authentication**
- ✅ Đăng ký tài khoản với 6 thông tin (email, tên, phone, địa chỉ, thành phố, mã bưu điện)
- ✅ Đăng nhập bằng email
- ✅ Lưu session với SharedPreferences
- ✅ Đăng xuất

### 🛒 **Quản Lý Sản Phẩm**
- ✅ Hiển thị 15+ sản phẩm (5 danh mục)
- ✅ Tìm kiếm (theo tên, mô tả, nhãn hiệu)
- ✅ Lọc theo danh mục
- ✅ Lọc theo giá (min-max)
- ✅ Badge "Hết hàng" khi stock = 0
- ✅ Xem chi tiết sản phẩm

### 🛍️ **Giỏ Hàng & Thanh Toán**
- ✅ Thêm sản phẩm vào giỏ
- ✅ Tăng/giảm số lượng
- ✅ Xóa sản phẩm
- ✅ Tính tổng tiền tự động
- ✅ Chọn phương thức thanh toán (3 loại)
- ✅ Chọn địa chỉ giao hàng
- ✅ Phí giao hàng cố định: 30,000₫

### 📦 **Quản Lý Đơn Hàng**
- ✅ Xem danh sách đơn hàng (sắp xếp mới nhất)
- ✅ Xem chi tiết đơn hàng
- ✅ Trạng thái đơn hàng (6 loại): pending, confirmed, processing, shipped, delivered, cancelled
- ✅ Hủy đơn hàng (tự động khôi phục stock)
- ✅ Hiển thị màu sắc theo trạng thái

### 👤 **Hồ Sơ Người Dùng**
- ✅ Xem thông tin cá nhân
- ✅ Cập nhật thông tin

---

## 🛠️ Công Nghệ Sử Dụng

| Công Nghệ | Phiên Bản | Mục Đích |
|-----------|----------|---------|
| **Flutter** | 3.x | Framework UI |
| **Dart** | 3.x | Ngôn ngữ lập trình |
| **Firebase Core** | ^3.0.0 | Firebase initialization |
| **Cloud Firestore** | ^5.0.0 | Database NoSQL |
| **Provider** | ^6.1.5+1 | State management |
| **SharedPreferences** | ^2.2.2 | Local storage (session) |
| **Intl** | ^0.19.0 | Date & currency formatting |
| **Google Fonts** | ^6.1.0 | Typography |
| **Faker** | ^2.1.0 | Generate sample data |

---

## 📁 Cấu Trúc Dự Án

```
flutter_app_2251172323/
│
├── lib/
│   ├── main.dart                    # Entry point
│   ├── firebase_options.dart        # Firebase config
│   │
│   ├── models/                      # Data models (4 files)
│   │   ├── customer_model.dart      # Customer data
│   │   ├── product_model.dart       # Product data
│   │   ├── order_model.dart         # Order data
│   │   └── order_item_model.dart    # Order item data
│   │
│   ├── services/                    # Business logic (3 files)
│   │   ├── customer_service.dart    # CRUD customer
│   │   ├── product_service.dart     # CRUD product
│   │   └── order_service.dart       # CRUD order
│   │
│   ├── providers/                   # State management (4 files)
│   │   ├── customer_provider.dart   # Auth state
│   │   ├── product_provider.dart    # Products state
│   │   ├── cart_provider.dart       # Cart state
│   │   └── order_provider.dart      # Orders state
│   │
│   ├── screens/                     # UI screens (10 files)
│   │   ├── login_screen.dart        # Login screen
│   │   ├── register_screen.dart     # Register screen
│   │   ├── home_screen.dart         # Home screen (4 tabs)
│   │   ├── product_list_screen.dart # Products list
│   │   ├── product_detail_screen.dart # Product detail
│   │   ├── cart_screen.dart         # Shopping cart
│   │   ├── checkout_screen.dart     # Checkout
│   │   ├── orders_screen.dart       # Orders list
│   │   ├── order_detail_screen.dart # Order detail
│   │   └── seed_screen.dart         # Seed data
│   │
│   └── utils/                       # Helper functions
│       └── seed_data.dart           # Sample data
│
├── pubspec.yaml                     # Dependencies
├── firebase.json                    # Firebase config
│
├── android/                         # Android build
├── ios/                            # iOS build
├── web/                            # Web build
├── linux/                          # Linux build
├── macos/                          # macOS build
├── windows/                        # Windows build
│
└── Documentation/
    ├── README.md                   # This file
    ├── QUICK_START.md              # 5-minute quick start
    ├── FIREBASE_SETUP.md           # Firebase configuration
    ├── APP_DOCUMENTATION.md        # Complete documentation
    ├── SEED_DATA_GUIDE.md          # How to seed data
    ├── SUBMISSION_CHECKLIST.md     # Submission checklist
    └── ... (6 more docs)
```

---

## 🚀 Hướng Dẫn Chạy Dự Án

### 📋 Yêu Cầu Trước

- **Flutter**: Version 3.x trở lên ([Download](https://flutter.dev/docs/get-started/install))
- **Dart**: SDK tự động cài kèm với Flutter
- **Git**: Để clone project
- **Firebase**: Tài khoản Google (miễn phí)

### ⚙️ Cài Đặt & Chạy (5 Bước)

#### **Bước 1: Clone Project**
```bash
git clone https://github.com/your-repo/flutter_app_2251172323.git
cd flutter_app_2251172323
```

#### **Bước 2: Cài Đặt Dependencies**
```bash
flutter pub get
```

#### **Bước 3: Cấu Hình Firebase (Quan Trọng)**

Xem chi tiết: [FIREBASE_SETUP.md](FIREBASE_SETUP.md)

**Nhanh gọn:**
1. Tạo 3 collections trên Firestore:
   - `customers`
   - `products`
   - `orders`

2. (Optional) Thêm dữ liệu mẫu:
   - Cách 1: Dùng Seed feature (tự động)
   - Cách 2: Input manual (form)

#### **Bước 4: Chạy Ứng Dụng**

**Trên Android Emulator/Device:**
```bash
flutter run
```

**Trên Web (Chrome):**
```bash
flutter run -d chrome
```

**Trên iOS Simulator (Mac):**
```bash
flutter run -d ios
```

#### **Bước 5: Kiểm Tra**

- ✅ Splash screen hiển thị (3 giây)
- ✅ Chuyển hướng đến Login
- ✅ Có thể Register & Login
- ✅ Danh sách sản phẩm tải từ Firebase

---

## 🧪 Cách Sử Dụng Ứng Dụng

### 1️⃣ **Đăng Ký Tài Khoản**
```
1. Nhấn "Đăng Ký" trên login screen
2. Nhập: Email, Tên, Phone, Địa chỉ, Thành phố, Mã bưu điện
3. Validate: Kiểm tra email hợp lệ
4. Nhấn "Đăng Ký" → Lưu vào Firestore
5. Tự động chuyển sang login
```

### 2️⃣ **Đăng Nhập**
```
1. Nhập email tài khoản đã đăng ký
2. Nhấn "Đăng Nhập"
3. Session lưu vào SharedPreferences
4. Chuyển hướng đến Home
```

### 3️⃣ **Duyệt Sản Phẩm**
```
Trên tab "Cửa Hàng":
1. Xem 15 sản phẩm trong GridView
2. Tìm kiếm: Gõ tên/nhãn hiệu → tự động filter
3. Lọc danh mục: Nhấn chip danh mục
4. Lọc giá: Nhập min-max → Lọc
5. Nhấn sản phẩm → Xem chi tiết
```

### 4️⃣ **Thêm Vào Giỏ**
```
1. Trên chi tiết sản phẩm:
   - Chọn số lượng (increment/decrement)
   - Nhấn "Thêm Vào Giỏ" (disabled nếu hết hàng)
2. Xem số lượng trong giỏ (badge AppBar)
```

### 5️⃣ **Thanh Toán**
```
1. Nhấn icon giỏ → Xem giỏ hàng
2. Kiểm tra sản phẩm & tổng tiền
3. Nhấn "Tiến Hành Thanh Toán"
4. Chọn địa chỉ (pre-filled) & phương thức thanh toán
5. Xác nhận → Tạo order → Lưu Firestore
6. Success message + Chuyển đến Orders
```

### 6️⃣ **Theo Dõi Đơn Hàng**
```
Tab "Đơn Hàng":
1. Xem danh sách đơn hàng (sắp xếp mới nhất)
2. Mỗi đơn hiển thị: ID, ngày, tổng tiền, trạng thái
3. Nhấn đơn → Xem chi tiết:
   - Thông tin giao hàng
   - Danh sách sản phẩm
   - Tóm tắt giá
   - Phương thức thanh toán
   - Nút "Hủy Đơn" (chỉ khi pending)
4. Hủy → Xác nhận → Stock tự động khôi phục
```

### 7️⃣ **Quản Lý Tài Khoản**
```
Tab "Tài Khoản":
1. Xem thông tin cá nhân (read-only)
2. Hoặc nhấn menu → "Hồ Sơ" để cập nhật
3. Nhấn menu → "Đăng Xuất" để logout
```

---

## 🌱 Thêm Dữ Liệu Mẫu

### Cách 1: Dùng Seed Feature (Tự Động) ⭐ Khuyên Dùng
```
1. Chạy ứng dụng
2. Đăng nhập
3. Nhấn menu (☰) → "Seed Dữ Liệu"
4. Nhấn "Bắt Đầu Seed Dữ Liệu"
5. Tự động tạo:
   - 5 customers
   - 15 products
   - 8 orders
```

### Cách 2: Input Manual (Form)
```
1. Đăng ký các customer mới
2. Admin console → Thêm products
3. Mua sắm → Tạo orders
```

**Xem chi tiết:** [SEED_DATA_GUIDE.md](SEED_DATA_GUIDE.md)

---

## 📊 Dữ Liệu Mẫu

### 👥 Customers (5)
```
CUST001: Nguyễn Văn A (nguyenvana@gmail.com)
CUST002: Trần Thị B (tranthib@gmail.com)
CUST003: Nguyễn Văn Phúc (phuc.nguyen@yahoo.com)
CUST004: Nguyễn Thị Lisa (lisa.nguyen@hotmail.com)
CUST005: David Smith (david.smith@gmail.com)
```

### 🛍️ Products (15)
```
Điện Tử (5):    iPhone, Galaxy, MacBook, iPad, Headphones
Thời Trang (5): Áo, Quần, Váy, Giày, Áo Khoác
Làm Đẹp (3):    Serum, Mặt Nạ, Kem Chống Nắng
Thực Phẩm (2):  Cà Phê, Nước Mật Ong
```

### 📦 Orders (8)
```
Status: pending (2), confirmed (1), processing (1), 
        shipped (1), delivered (2), cancelled (1)
```

---

## 📚 Tài Liệu Thêm

| Tài Liệu | Mục Đích |
|---------|---------|
| [QUICK_START.md](QUICK_START.md) | Bắt đầu nhanh (5 phút) |
| [FIREBASE_SETUP.md](FIREBASE_SETUP.md) | Cấu hình Firebase chi tiết |
| [APP_DOCUMENTATION.md](APP_DOCUMENTATION.md) | Tài liệu toàn diện |
| [SEED_DATA_GUIDE.md](SEED_DATA_GUIDE.md) | Hướng dẫn seed dữ liệu |
| [DOCUMENTATION_GUIDE.md](DOCUMENTATION_GUIDE.md) | Hướng dẫn đọc tài liệu |
| [SUBMISSION_CHECKLIST.md](SUBMISSION_CHECKLIST.md) | Checklist nộp bài |

---

## ✅ Kiểm Tra & Testing

### Checklist Trước Nộp

- [x] Project chạy được (no errors)
- [x] Firebase connected
- [x] 5 customers mẫu ✅
- [x] 15 products mẫu ✅
- [x] 8 orders mẫu ✅
- [x] CRUD hoạt động
- [x] UI load dữ liệu từ Firestore
- [x] Error handling
- [x] Code organized
- [x] README.md (this file)

### Test Cases (20 tests)

Xem chi tiết: [SUBMISSION_CHECKLIST.md](SUBMISSION_CHECKLIST.md)

```
[x] Register new account
[x] Login
[x] Browse products
[x] Search products
[x] Filter by category
[x] Filter by price
[x] View product detail
[x] Add to cart
[x] View cart
[x] Increase/decrease quantity
[x] Remove from cart
[x] Checkout
[x] View orders
[x] View order detail
[x] Cancel order
[x] Check stock restored
[x] View account
[x] Logout
[x] Login with different account
[x] Seed data works
```

---

## 🐛 Troubleshooting

### App không tải
```
❌ Lỗi: Black/white screen, loading forever
✅ Giải pháp:
   1. Kiểm tra Firebase collections đã tạo chưa
   2. Chạy: flutter clean && flutter pub get
   3. Restart app
```

### Login/Register không hoạt động
```
❌ Lỗi: "Email không tồn tại" hoặc form lỗi
✅ Giải pháp:
   1. Kiểm tra email format: xxx@xxx.xxx
   2. Đảm bảo customers collection tồn tại
   3. Kiểm tra Firestore security rules
```

### Sản phẩm không hiển thị
```
❌ Lỗi: "Không tìm thấy sản phẩm"
✅ Giải pháp:
   1. Seed dữ liệu: menu → "Seed Dữ Liệu"
   2. Hoặc thêm manual vào Firestore
   3. Refresh: Pull down screen
```

### Stock không khôi phục khi cancel
```
❌ Lỗi: Stock vẫn giảm sau khi hủy
✅ Giải pháp:
   1. Kiểm tra OrderService.updateOrderStatus()
   2. Nếu status='cancelled': tự động restore stock
```

---

## 📞 Hỗ Trợ

**Mã Sinh Viên:** 2251172323

**Các file hỗ trợ:**
- Lỗi chung: Xem [QUICK_START.md](QUICK_START.md)
- Chi tiết code: Xem [APP_DOCUMENTATION.md](APP_DOCUMENTATION.md)
- Firebase issues: Xem [FIREBASE_SETUP.md](FIREBASE_SETUP.md)

---

## 📝 Ghi Chú

- ✅ Ứng dụng hoàn chỉnh 100% theo yêu cầu
- ✅ Code clean & well-organized
- ✅ Error handling đầy đủ
- ✅ Ready for submission
- ✅ Tested and verified

---

**Created: Dec 27, 2025**  
**Status: ✅ COMPLETE - Ready to Submit**
