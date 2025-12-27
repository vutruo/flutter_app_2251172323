# 🌱 Hướng Dẫn Seed Dữ Liệu Mẫu

## 📋 Tổng Quan

Ứng dụng có tính năng tự động tạo dữ liệu mẫu để kiểm tra. Sau khi chạy seed, bạn sẽ có:

| Loại | Số Lượng | Chi Tiết |
|------|----------|---------|
| 👥 Customers | 5 | Thông tin khách hàng đầy đủ |
| 🛍️ Products | 15 | 5 danh mục khác nhau |
| 📦 Orders | 8 | 6 trạng thái khác nhau |

---

## 🚀 Cách Sử Dụng

### Bước 1: Đảm bảo Firebase đã setup
- Collections `customers`, `products`, `orders` đã tạo trên Firestore
- Xem [FIREBASE_SETUP.md](FIREBASE_SETUP.md) để biết chi tiết

### Bước 2: Chạy ứng dụng
```bash
flutter run
```

### Bước 3: Seed Dữ Liệu
1. Đăng nhập vào ứng dụng
2. Nhấn menu (☰) ở góc trên cùng bên phải
3. Chọn **"Seed Dữ Liệu"**
4. Nhấn nút **"Bắt Đầu Seed Dữ Liệu"**

Hoặc truy cập trực tiếp: `/seed`

---

## 📊 Dữ Liệu Được Tạo

### 👥 Customers (5 khách hàng)

| ID | Tên | Email | Địa Chỉ |
|----|----|-------|---------|
| CUST001 | Nguyễn Văn A | nguyenvana@gmail.com | 123 Đường Lê Lợi, HCM |
| CUST002 | Trần Thị B | tranthib@gmail.com | 456 Đường Trần Hưng Đạo, HN |
| CUST003 | Nguyễn Văn Phúc | phuc.nguyen@yahoo.com | 789 Đường Nguyễn Huệ, ĐN |
| CUST004 | Nguyễn Thị Lisa | lisa.nguyen@hotmail.com | 321 Đường Võ Văn Tần, HCM |
| CUST005 | David Smith | david.smith@gmail.com | 654 Đường Bạch Đằng, CT |

### 🛍️ Products (15 sản phẩm)

#### 📱 Điện Tử (5)
- iPhone 15 Pro Max - 35,000,000₫ (Stock: 10)
- Samsung Galaxy S24 Ultra - 28,000,000₫ (Stock: 8)
- MacBook Pro 16 M3 - 65,000,000₫ (Stock: 5)
- iPad Air 6 - 18,000,000₫ (Stock: 0 - Hết hàng)
- Sony WH-1000XM5 Headphones - 8,500,000₫ (Stock: 15)

#### 👔 Thời Trang (5)
- Áo Sơ Mi Nam Premium - 450,000₫ (Stock: 25)
- Quần Jeans Skinny Nam - 599,000₫ (Stock: 18)
- Váy Maxi Nữ Cao Cấp - 899,000₫ (Stock: 12)
- Giày Thể Thao Chạy Bộ - 1,200,000₫ (Stock: 20)
- Áo Khoác Jean Nam - 750,000₫ (Stock: 14)

#### 💄 Làm Đẹp (3)
- Serum Vitamin C Dưỡng Da - 350,000₫ (Stock: 30)
- Mặt Nạ Hydrating Mask - 180,000₫ (Stock: 22)
- Kem Chống Nắng SPF 50 - 280,000₫ (Stock: 0 - Hết hàng)

#### 🍜 Thực Phẩm (2)
- Cà Phê Arabica Premium 500g - 280,000₫ (Stock: 16)
- Nước Ngoại Tây Kỳ Mật Ong - 45,000₫ (Stock: 50)

### 📦 Orders (8 đơn hàng)

| Order ID | Customer | Status | Tổng Tiền | Ngày |
|----------|----------|--------|-----------|------|
| ORD001 | CUST001 | 🟢 Delivered | 43,530,000₫ | 15 ngày trước |
| ORD002 | CUST002 | 🔵 Shipped | 1,930,000₫ | 10 ngày trước |
| ORD003 | CUST003 | 🟣 Processing | 65,030,000₫ | 7 ngày trước |
| ORD004 | CUST004 | ⚪ Confirmed | 910,000₫ | 5 ngày trước |
| ORD005 | CUST005 | ⚪ Pending | 870,000₫ | 3 ngày trước |
| ORD006 | CUST001 | 🔴 Cancelled | 1,379,000₫ | 2 ngày trước |
| ORD007 | CUST002 | ⚪ Pending | 929,000₫ | Hôm nay |
| ORD008 | CUST003 | 🟢 Delivered | 28,255,000₫ | 20 ngày trước |

#### Trạng Thái Đơn Hàng
- ⚪ **Pending** (Chờ xác nhận)
- ⚪ **Confirmed** (Đã xác nhận)
- 🟣 **Processing** (Đang xử lý)
- 🔵 **Shipped** (Đã gửi)
- 🟢 **Delivered** (Đã giao)
- 🔴 **Cancelled** (Đã hủy)

---

## 🔧 Chi Tiết Kỹ Thuật

### File Liên Quan
- `lib/utils/seed_data.dart` - Chứa hàm seed dữ liệu
- `lib/screens/seed_screen.dart` - UI cho seed screen
- `pubspec.yaml` - Thêm dependency `faker`

### Hàm Seed
```dart
// Seed tất cả dữ liệu
await SeedData.seedAllData();

// Hoặc seed từng phần
await SeedData.seedCustomers();
await SeedData.seedProducts();
await SeedData.seedOrders();
```

---

## ⚠️ Lưu Ý Quan Trọng

### 1. **Chỉ Seed Một Lần**
   - Mỗi lần seed sẽ tạo dữ liệu **mới**
   - Không xóa dữ liệu cũ
   - Nếu seed nhiều lần, sẽ có dữ liệu trùng lặp

### 2. **Kiểm Tra Firestore**
   - Sau khi seed, kiểm tra [Firebase Console](https://console.firebase.google.com)
   - Collections: `customers`, `products`, `orders`

### 3. **Xóa Dữ Liệu Cũ**
   Nếu cần xóa toàn bộ dữ liệu:
   ```
   1. Vào Firebase Console
   2. Chọn Firestore Database
   3. Chọn collection → Xóa tài liệu
   4. Hoặc xóa toàn bộ collection
   ```

### 4. **Testing**
   - Dùng tài khoản seed để test
   - Hoặc register tài khoản mới bình thường

---

## 🧪 Test Cases Sau Khi Seed

### Login Test
```
Email: nguyenvana@gmail.com
Password: (theo lúc tạo)
```

### Product Test
- Xem danh sách 15 products
- Tìm kiếm sản phẩm
- Lọc theo danh mục
- Lọc theo giá

### Order Test
- Xem 8 orders mẫu
- Kiểm tra các trạng thái khác nhau
- Hủy order (nếu status = pending)
- Kiểm tra stock được khôi phục sau khi hủy

### Cart Test
- Thêm products từ seed vào giỏ
- Tính toán giá đúng
- Thanh toán thành công

---

## 🐛 Troubleshooting

### Lỗi: "Collection not found"
**Giải pháp**: Tạo collections trên Firebase trước
- Xem [FIREBASE_SETUP.md](FIREBASE_SETUP.md)

### Lỗi: "Permission denied"
**Giải pháp**: Kiểm tra Firestore Security Rules
- Đảm bảo cho phép read/write từ authenticated users

### Seed không hiện button
**Giải pháp**: 
- Đảm bảo đã rebuild app
- Xóa app, cài lại
- Run `flutter clean && flutter pub get`

---

## 📞 Hỗ Trợ

Nếu có vấn đề:
1. Kiểm tra [FIREBASE_SETUP.md](FIREBASE_SETUP.md)
2. Xem [APP_DOCUMENTATION.md](APP_DOCUMENTATION.md)
3. Chạy lại: `flutter clean && flutter pub get && flutter run`

---

**Happy Testing! 🚀**
