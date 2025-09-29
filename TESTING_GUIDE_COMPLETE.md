# HƯỚNG DẪN TEST ĐẦY ĐỦ WEB APP

## 🔧 **THÔNG TIN CƠ BẢN**

- **URL Base**: `http://127.0.0.1:8000`
- **Admin Email**: `admin@gmail.com`
- **Admin Password**: `password`
- **Test User Email**: `test@example.com`
- **Test User Password**: `password`

---

## 👨‍💼 **TEST CHỨC NĂNG ADMIN**

### **1. Đăng nhập Admin**
- **URL**: `http://127.0.0.1:8000/login`
- **Method**: GET
- **Nội dung**: Đăng nhập với tài khoản admin
- **Dữ liệu cần điền**:
  ```
  Email: admin@gmail.com
  Password: password
  ```

### **2. Dashboard Admin**
- **URL**: `http://127.0.0.1:8000/admin/dashboard`
- **Method**: GET
- **Nội dung**: Xem thống kê tổng quan
- **Kiểm tra**: Số liệu categories, products, users, news

### **3. Quản lý Danh mục**
#### **3.1. Xem danh sách danh mục**
- **URL**: `http://127.0.0.1:8000/admin/categories`
- **Method**: GET
- **Nội dung**: Xem tất cả danh mục

#### **3.2. Tạo danh mục mới**
- **URL**: `http://127.0.0.1:8000/admin/categories/create`
- **Method**: GET
- **Nội dung**: Form tạo danh mục
- **Dữ liệu cần điền**:
  ```
  Tên danh mục: Điện thoại
  Mô tả: Danh mục điện thoại di động
  ```

#### **3.3. Chỉnh sửa danh mục**
- **URL**: `http://127.0.0.1:8000/admin/categories/{id}/edit`
- **Method**: GET
- **Nội dung**: Form chỉnh sửa danh mục
- **Dữ liệu cần điền**:
  ```
  Tên danh mục: Điện thoại thông minh
  Mô tả: Danh mục điện thoại thông minh cao cấp
  ```

#### **3.4. Xóa danh mục**
- **URL**: `http://127.0.0.1:8000/admin/categories/{id}`
- **Method**: DELETE
- **Nội dung**: Xóa danh mục

### **4. Quản lý Sản phẩm**
#### **4.1. Xem danh sách sản phẩm**
- **URL**: `http://127.0.0.1:8000/admin/products`
- **Method**: GET
- **Nội dung**: Xem tất cả sản phẩm

#### **4.2. Tạo sản phẩm mới**
- **URL**: `http://127.0.0.1:8000/admin/products/create`
- **Method**: GET
- **Nội dung**: Form tạo sản phẩm
- **Dữ liệu cần điền**:
  ```
  Tên sản phẩm: iPhone 15 Pro Max
  Mô tả: Điện thoại iPhone 15 Pro Max 256GB
  Giá: 29990000
  Danh mục: Điện thoại
  Tồn kho: 50
  Hình ảnh: [Upload file]
  ```

#### **4.3. Chỉnh sửa sản phẩm**
- **URL**: `http://127.0.0.1:8000/admin/products/{id}/edit`
- **Method**: GET
- **Nội dung**: Form chỉnh sửa sản phẩm
- **Dữ liệu cần điền**:
  ```
  Tên sản phẩm: iPhone 15 Pro Max 512GB
  Giá: 32990000
  Tồn kho: 30
  ```

#### **4.4. Xóa sản phẩm**
- **URL**: `http://127.0.0.1:8000/admin/products/{id}`
- **Method**: DELETE
- **Nội dung**: Xóa sản phẩm

### **5. Quản lý Tin tức**
#### **5.1. Xem danh sách tin tức**
- **URL**: `http://127.0.0.1:8000/admin/news`
- **Method**: GET
- **Nội dung**: Xem tất cả tin tức

#### **5.2. Tạo tin tức mới**
- **URL**: `http://127.0.0.1:8000/admin/news/create`
- **Method**: GET
- **Nội dung**: Form tạo tin tức
- **Dữ liệu cần điền**:
  ```
  Tiêu đề: iPhone 15 Pro Max ra mắt
  Nội dung: Apple vừa ra mắt iPhone 15 Pro Max với nhiều tính năng mới...
  Danh mục: Tin tức công nghệ
  Trạng thái: Xuất bản
  Nổi bật: Có
  ```

#### **5.3. Chỉnh sửa tin tức**
- **URL**: `http://127.0.0.1:8000/admin/news/{id}/edit`
- **Method**: GET
- **Nội dung**: Form chỉnh sửa tin tức

#### **5.4. Xóa tin tức**
- **URL**: `http://127.0.0.1:8000/admin/news/{id}`
- **Method**: DELETE
- **Nội dung**: Xóa tin tức

### **6. Quản lý FAQ**
#### **6.1. Xem danh sách FAQ**
- **URL**: `http://127.0.0.1:8000/admin/faqs`
- **Method**: GET
- **Nội dung**: Xem tất cả FAQ

#### **6.2. Tạo FAQ mới**
- **URL**: `http://127.0.0.1:8000/admin/faqs/create`
- **Method**: GET
- **Nội dung**: Form tạo FAQ
- **Dữ liệu cần điền**:
  ```
  Câu hỏi: Làm thế nào để đặt hàng?
  Câu trả lời: Bạn có thể đặt hàng bằng cách thêm sản phẩm vào giỏ hàng và tiến hành thanh toán...
  Thứ tự: 1
  Hiển thị: Có
  ```

#### **6.3. Chỉnh sửa FAQ**
- **URL**: `http://127.0.0.1:8000/admin/faqs/{id}/edit`
- **Method**: GET
- **Nội dung**: Form chỉnh sửa FAQ

#### **6.4. Xóa FAQ**
- **URL**: `http://127.0.0.1:8000/admin/faqs/{id}`
- **Method**: DELETE
- **Nội dung**: Xóa FAQ

### **7. Quản lý Đơn hàng**
#### **7.1. Xem danh sách đơn hàng**
- **URL**: `http://127.0.0.1:8000/admin/orders`
- **Method**: GET
- **Nội dung**: Xem tất cả đơn hàng

#### **7.2. Xem chi tiết đơn hàng**
- **URL**: `http://127.0.0.1:8000/admin/orders/{id}`
- **Method**: GET
- **Nội dung**: Xem chi tiết đơn hàng

#### **7.3. Cập nhật trạng thái đơn hàng**
- **URL**: `http://127.0.0.1:8000/admin/orders/{id}/update-status`
- **Method**: POST
- **Nội dung**: Cập nhật trạng thái đơn hàng
- **Dữ liệu JSON**:
  ```json
  {
    "status": "processing",
    "notes": "Đang chuẩn bị hàng"
  }
  ```

### **8. Quản lý Đánh giá**
#### **8.1. Xem danh sách đánh giá**
- **URL**: `http://127.0.0.1:8000/admin/reviews`
- **Method**: GET
- **Nội dung**: Xem tất cả đánh giá

#### **8.2. Duyệt đánh giá**
- **URL**: `http://127.0.0.1:8000/admin/reviews/{id}/approve`
- **Method**: POST
- **Nội dung**: Duyệt đánh giá

#### **8.3. Xóa đánh giá**
- **URL**: `http://127.0.0.1:8000/admin/reviews/{id}`
- **Method**: DELETE
- **Nội dung**: Xóa đánh giá

### **9. Quản lý Tồn kho**
#### **9.1. Xem danh sách tồn kho**
- **URL**: `http://127.0.0.1:8000/admin/inventory`
- **Method**: GET
- **Nội dung**: Xem tồn kho tất cả sản phẩm

#### **9.2. Cập nhật tồn kho**
- **URL**: `http://127.0.0.1:8000/admin/inventory/{id}/update`
- **Method**: POST
- **Nội dung**: Cập nhật tồn kho
- **Dữ liệu JSON**:
  ```json
  {
    "quantity": 100,
    "reason": "Nhập hàng mới"
  }
  ```

#### **9.3. Xem lịch sử tồn kho**
- **URL**: `http://127.0.0.1:8000/admin/inventory/{id}/history`
- **Method**: GET
- **Nội dung**: Xem lịch sử thay đổi tồn kho

### **10. Quản lý Người dùng**
#### **10.1. Xem danh sách người dùng**
- **URL**: `http://127.0.0.1:8000/admin/users`
- **Method**: GET
- **Nội dung**: Xem tất cả người dùng

#### **10.2. Tạo người dùng mới**
- **URL**: `http://127.0.0.1:8000/admin/users/create`
- **Method**: GET
- **Nội dung**: Form tạo người dùng
- **Dữ liệu cần điền**:
  ```
  Tên: Nguyễn Văn A
  Email: nva@example.com
  Mật khẩu: password123
  Xác nhận mật khẩu: password123
  Vai trò: Khách hàng
  ```

#### **10.3. Chỉnh sửa người dùng**
- **URL**: `http://127.0.0.1:8000/admin/users/{id}/edit`
- **Method**: GET
- **Nội dung**: Form chỉnh sửa người dùng

#### **10.4. Xóa người dùng**
- **URL**: `http://127.0.0.1:8000/admin/users/{id}`
- **Method**: DELETE
- **Nội dung**: Xóa người dùng

### **11. Báo cáo & Thống kê**
#### **11.1. Dashboard báo cáo**
- **URL**: `http://127.0.0.1:8000/admin/reports`
- **Method**: GET
- **Nội dung**: Xem báo cáo tổng quan

#### **11.2. Báo cáo doanh thu**
- **URL**: `http://127.0.0.1:8000/admin/reports/revenue`
- **Method**: GET
- **Nội dung**: Xem báo cáo doanh thu

#### **11.3. Báo cáo sản phẩm**
- **URL**: `http://127.0.0.1:8000/admin/reports/products`
- **Method**: GET
- **Nội dung**: Xem báo cáo sản phẩm

#### **11.4. Báo cáo khách hàng**
- **URL**: `http://127.0.0.1:8000/admin/reports/customers`
- **Method**: GET
- **Nội dung**: Xem báo cáo khách hàng

#### **11.5. Xuất báo cáo**
- **URL**: `http://127.0.0.1:8000/admin/reports/export`
- **Method**: POST
- **Nội dung**: Xuất báo cáo
- **Dữ liệu JSON**:
  ```json
  {
    "type": "revenue",
    "start_date": "2024-01-01",
    "end_date": "2024-12-31",
    "format": "excel"
  }
  ```

### **12. Chat với Khách hàng**
#### **12.1. Xem danh sách khách hàng**
- **URL**: `http://127.0.0.1:8000/admin/chatting`
- **Method**: GET
- **Nội dung**: Xem danh sách khách hàng để chat

#### **12.2. Chat với khách hàng**
- **URL**: `http://127.0.0.1:8000/admin/chatting/data`
- **Method**: GET
- **Nội dung**: Lấy dữ liệu chat

#### **12.3. Gửi tin nhắn**
- **URL**: `http://127.0.0.1:8000/admin/chatting/send-message`
- **Method**: POST
- **Nội dung**: Gửi tin nhắn cho khách hàng
- **Dữ liệu JSON**:
  ```json
  {
    "receiver_id": 1,
    "message": "Xin chào! Tôi có thể giúp gì cho bạn?"
  }
  ```

#### **12.4. Xem lịch sử chat**
- **URL**: `http://127.0.0.1:8000/admin/chatting/history/{customerId}`
- **Method**: GET
- **Nội dung**: Xem lịch sử chat với khách hàng

### **13. Quản lý Hỏi Đáp**
#### **13.1. Xem danh sách câu hỏi**
- **URL**: `http://127.0.0.1:8000/admin/questions`
- **Method**: GET
- **Nội dung**: Xem tất cả câu hỏi từ khách hàng

#### **13.2. Trả lời câu hỏi**
- **URL**: `http://127.0.0.1:8000/admin/questions/{id}/answer`
- **Method**: POST
- **Nội dung**: Trả lời câu hỏi
- **Dữ liệu JSON**:
  ```json
  {
    "answer": "Câu trả lời chi tiết cho khách hàng..."
  }
  ```

#### **13.3. Xóa câu hỏi**
- **URL**: `http://127.0.0.1:8000/admin/questions/{id}`
- **Method**: DELETE
- **Nội dung**: Xóa câu hỏi

---

## 👤 **TEST CHỨC NĂNG CUSTOMER**

### **1. Đăng ký tài khoản**
- **URL**: `http://127.0.0.1:8000/register`
- **Method**: GET
- **Nội dung**: Form đăng ký
- **Dữ liệu cần điền**:
  ```
  Tên: Nguyễn Văn B
  Email: nvb@example.com
  Mật khẩu: password123
  Xác nhận mật khẩu: password123
  Số điện thoại: 0123456789
  ```

### **2. Đăng nhập**
- **URL**: `http://127.0.0.1:8000/login`
- **Method**: GET
- **Nội dung**: Form đăng nhập
- **Dữ liệu cần điền**:
  ```
  Email: nvb@example.com
  Password: password123
  ```

### **3. Xem trang chủ**
- **URL**: `http://127.0.0.1:8000/`
- **Method**: GET
- **Nội dung**: Trang chủ với sản phẩm mới nhất, danh mục, tin tức

### **4. Xem sản phẩm**
#### **4.1. Danh sách sản phẩm**
- **URL**: `http://127.0.0.1:8000/products`
- **Method**: GET
- **Nội dung**: Xem tất cả sản phẩm

#### **4.2. Chi tiết sản phẩm**
- **URL**: `http://127.0.0.1:8000/products/{id}`
- **Method**: GET
- **Nội dung**: Xem chi tiết sản phẩm

#### **4.3. Tìm kiếm sản phẩm**
- **URL**: `http://127.0.0.1:8000/products/search?q=laptop`
- **Method**: GET
- **Nội dung**: Tìm kiếm sản phẩm

### **5. Thêm sản phẩm vào giỏ hàng**
- **URL**: `http://127.0.0.1:8000/cart/add/{productId}`
- **Method**: POST
- **Nội dung**: Thêm sản phẩm vào giỏ hàng
- **Dữ liệu JSON**:
  ```json
  {
    "quantity": 2
  }
  ```

### **6. Xem giỏ hàng**
- **URL**: `http://127.0.0.1:8000/cart`
- **Method**: GET
- **Nội dung**: Xem giỏ hàng

### **7. Cập nhật số lượng giỏ hàng**
- **URL**: `http://127.0.0.1:8000/cart/update/{productId}`
- **Method**: PUT
- **Nội dung**: Cập nhật số lượng
- **Dữ liệu JSON**:
  ```json
  {
    "quantity": 3
  }
  ```

### **8. Xóa sản phẩm khỏi giỏ hàng**
- **URL**: `http://127.0.0.1:8000/cart/remove/{productId}`
- **Method**: DELETE
- **Nội dung**: Xóa sản phẩm khỏi giỏ hàng

### **9. Thêm vào yêu thích**
- **URL**: `http://127.0.0.1:8000/favorites/{productId}`
- **Method**: POST
- **Nội dung**: Thêm sản phẩm vào danh sách yêu thích

### **10. Xem danh sách yêu thích**
- **URL**: `http://127.0.0.1:8000/favorites`
- **Method**: GET
- **Nội dung**: Xem danh sách sản phẩm yêu thích

### **11. Xem tin tức**
#### **11.1. Danh sách tin tức**
- **URL**: `http://127.0.0.1:8000/news`
- **Method**: GET
- **Nội dung**: Xem tất cả tin tức

#### **11.2. Chi tiết tin tức**
- **URL**: `http://127.0.0.1:8000/news/{slug}`
- **Method**: GET
- **Nội dung**: Xem chi tiết tin tức

### **12. Xem FAQ**
- **URL**: `http://127.0.0.1:8000/`
- **Method**: GET
- **Nội dung**: FAQ hiển thị ở trang chủ

### **13. Đặt câu hỏi diễn đàn**
- **URL**: `http://127.0.0.1:8000/hoi-dap`
- **Method**: GET
- **Nội dung**: Trang hỏi đáp
- **Dữ liệu cần điền**:
  ```
  Tiêu đề: Làm thế nào để đặt hàng?
  Nội dung: Tôi muốn biết cách đặt hàng trên website này
  Danh mục: Hướng dẫn mua hàng
  ```

### **14. Quản lý địa chỉ**
#### **14.1. Xem danh sách địa chỉ**
- **URL**: `http://127.0.0.1:8000/addresses`
- **Method**: GET
- **Nội dung**: Xem danh sách địa chỉ

#### **14.2. Tạo địa chỉ mới**
- **URL**: `http://127.0.0.1:8000/addresses/create`
- **Method**: GET
- **Nội dung**: Form tạo địa chỉ
- **Dữ liệu cần điền**:
  ```
  Tên người nhận: Nguyễn Văn B
  Số điện thoại: 0123456789
  Tỉnh/Thành phố: Hà Nội
  Quận/Huyện: Cầu Giấy
  Phường/Xã: Dịch Vọng
  Địa chỉ chi tiết: Số 123, đường ABC
  Địa chỉ mặc định: Có
  ```

#### **14.3. Chỉnh sửa địa chỉ**
- **URL**: `http://127.0.0.1:8000/addresses/{id}/edit`
- **Method**: GET
- **Nội dung**: Form chỉnh sửa địa chỉ

#### **14.4. Xóa địa chỉ**
- **URL**: `http://127.0.0.1:8000/addresses/{id}`
- **Method**: DELETE
- **Nội dung**: Xóa địa chỉ

### **15. Đặt hàng COD**
#### **15.1. Trang checkout**
- **URL**: `http://127.0.0.1:8000/checkout`
- **Method**: GET
- **Nội dung**: Trang thanh toán

#### **15.2. Tạo đơn hàng COD**
- **URL**: `http://127.0.0.1:8000/checkout`
- **Method**: POST
- **Nội dung**: Tạo đơn hàng COD
- **Dữ liệu cần điền**:
  ```
  Tên người nhận: Nguyễn Văn B
  Số điện thoại: 0123456789
  Địa chỉ: Số 123, đường ABC, Dịch Vọng, Cầu Giấy, Hà Nội
  Phương thức thanh toán: COD
  Ghi chú: Giao hàng vào buổi chiều
  ```

### **16. Xem thông tin liên hệ**
- **URL**: `http://127.0.0.1:8000/contact`
- **Method**: GET
- **Nội dung**: Trang thông tin liên hệ shop

### **17. Xem đơn hàng**
#### **17.1. Danh sách đơn hàng**
- **URL**: `http://127.0.0.1:8000/orders`
- **Method**: GET
- **Nội dung**: Xem danh sách đơn hàng

#### **17.2. Chi tiết đơn hàng**
- **URL**: `http://127.0.0.1:8000/orders/{id}`
- **Method**: GET
- **Nội dung**: Xem chi tiết đơn hàng

### **18. Hủy đơn hàng**
- **URL**: `http://127.0.0.1:8000/orders/{id}/cancel`
- **Method**: POST
- **Nội dung**: Hủy đơn hàng
- **Dữ liệu JSON**:
  ```json
  {
    "reason": "Thay đổi ý định"
  }
  ```

### **19. Chat với admin**
#### **19.1. Trang chat**
- **URL**: `http://127.0.0.1:8000/chat`
- **Method**: GET
- **Nội dung**: Trang chat với admin

#### **19.2. Gửi tin nhắn**
- **URL**: `http://127.0.0.1:8000/chat/send`
- **Method**: POST
- **Nội dung**: Gửi tin nhắn cho admin
- **Dữ liệu JSON**:
  ```json
  {
    "message": "Xin chào! Tôi cần hỗ trợ về đơn hàng"
  }
  ```

### **20. Đánh giá sản phẩm**
- **URL**: `http://127.0.0.1:8000/products/{id}/reviews`
- **Method**: POST
- **Nội dung**: Đánh giá sản phẩm
- **Dữ liệu JSON**:
  ```json
  {
    "rating": 5,
    "comment": "Sản phẩm rất tốt, giao hàng nhanh"
  }
  ```

### **21. Cập nhật thông tin cá nhân**
#### **21.1. Xem profile**
- **URL**: `http://127.0.0.1:8000/profile`
- **Method**: GET
- **Nội dung**: Xem thông tin cá nhân

#### **21.2. Chỉnh sửa profile**
- **URL**: `http://127.0.0.1:8000/profile/edit`
- **Method**: GET
- **Nội dung**: Form chỉnh sửa thông tin
- **Dữ liệu cần điền**:
  ```
  Tên: Nguyễn Văn B Updated
  Số điện thoại: 0987654321
  Ngày sinh: 1990-01-01
  Giới tính: Nam
  Địa chỉ: Số 456, đường XYZ
  ```

---

## 🔧 **TEST API ENDPOINTS**

### **1. Authentication APIs**
#### **1.1. Đăng ký**
- **URL**: `http://127.0.0.1:8000/api/v1/auth/register`
- **Method**: POST
- **Content-Type**: `application/json`
- **Body JSON**:
  ```json
  {
    "name": "API Test User",
    "email": "apitest@example.com",
    "password": "password123",
    "password_confirmation": "password123",
    "phone": "0123456789"
  }
  ```

#### **1.2. Đăng nhập**
- **URL**: `http://127.0.0.1:8000/api/v1/auth/login`
- **Method**: POST
- **Content-Type**: `application/json`
- **Body JSON**:
  ```json
  {
    "email": "apitest@example.com",
    "password": "password123"
  }
  ```

#### **1.3. Lấy thông tin user**
- **URL**: `http://127.0.0.1:8000/api/v1/user`
- **Method**: GET
- **Headers**: `Authorization: Bearer {token}`

### **2. Product APIs**
#### **2.1. Lấy danh sách sản phẩm**
- **URL**: `http://127.0.0.1:8000/api/v1/products`
- **Method**: GET

#### **2.2. Chi tiết sản phẩm**
- **URL**: `http://127.0.0.1:8000/api/v1/products/{id}`
- **Method**: GET

#### **2.3. Tìm kiếm sản phẩm**
- **URL**: `http://127.0.0.1:8000/api/v1/products/search/laptop`
- **Method**: GET

### **3. Cart APIs**
#### **3.1. Lấy giỏ hàng**
- **URL**: `http://127.0.0.1:8000/api/v1/cart`
- **Method**: GET
- **Headers**: `Authorization: Bearer {token}`

#### **3.2. Thêm sản phẩm vào giỏ**
- **URL**: `http://127.0.0.1:8000/api/v1/cart/add`
- **Method**: POST
- **Headers**: `Authorization: Bearer {token}`
- **Body JSON**:
  ```json
  {
    "product_id": 1,
    "quantity": 2
  }
  ```

#### **3.3. Cập nhật giỏ hàng**
- **URL**: `http://127.0.0.1:8000/api/v1/cart/update`
- **Method**: PUT
- **Headers**: `Authorization: Bearer {token}`
- **Body JSON**:
  ```json
  {
    "product_id": 1,
    "quantity": 3
  }
  ```

#### **3.4. Xóa sản phẩm khỏi giỏ**
- **URL**: `http://127.0.0.1:8000/api/v1/cart/remove/{productId}`
- **Method**: DELETE
- **Headers**: `Authorization: Bearer {token}`

### **4. Order APIs**
#### **4.1. Tạo đơn hàng**
- **URL**: `http://127.0.0.1:8000/api/v1/checkout`
- **Method**: POST
- **Headers**: `Authorization: Bearer {token}`
- **Body JSON**:
  ```json
  {
    "shipping_name": "Nguyễn Văn B",
    "shipping_phone": "0123456789",
    "shipping_address": "Số 123, đường ABC",
    "shipping_province_id": 1,
    "shipping_province_name": "Hà Nội",
    "shipping_district_id": 1,
    "shipping_district_name": "Cầu Giấy",
    "shipping_ward_id": 1,
    "shipping_ward_name": "Dịch Vọng",
    "payment_method": "cod",
    "notes": "Giao hàng vào buổi chiều"
  }
  ```

#### **4.2. Lấy danh sách đơn hàng**
- **URL**: `http://127.0.0.1:8000/api/v1/orders`
- **Method**: GET
- **Headers**: `Authorization: Bearer {token}`

#### **4.3. Chi tiết đơn hàng**
- **URL**: `http://127.0.0.1:8000/api/v1/orders/{id}`
- **Method**: GET
- **Headers**: `Authorization: Bearer {token}`

#### **4.4. Hủy đơn hàng**
- **URL**: `http://127.0.0.1:8000/api/v1/orders/{id}/cancel`
- **Method**: POST
- **Headers**: `Authorization: Bearer {token}`

### **5. Payment APIs**
#### **5.1. Tạo thanh toán MoMo**
- **URL**: `http://127.0.0.1:8000/api/v1/payment/momo/{orderId}`
- **Method**: POST
- **Headers**: `Authorization: Bearer {token}`

---

## 📋 **CHECKLIST TEST**

### **Admin Functions**
- [ ] Đăng nhập admin
- [ ] Dashboard admin
- [ ] Quản lý danh mục (CRUD)
- [ ] Quản lý sản phẩm (CRUD)
- [ ] Quản lý tin tức (CRUD)
- [ ] Quản lý FAQ (CRUD)
- [ ] Quản lý đơn hàng
- [ ] Quản lý đánh giá
- [ ] Quản lý tồn kho
- [ ] Quản lý người dùng (CRUD)
- [ ] Báo cáo & thống kê
- [ ] Chat với khách hàng
- [ ] Quản lý hỏi đáp

### **Customer Functions**
- [ ] Đăng ký tài khoản
- [ ] Đăng nhập
- [ ] Xem trang chủ
- [ ] Xem sản phẩm
- [ ] Thêm sản phẩm vào giỏ hàng
- [ ] Xem giỏ hàng
- [ ] Cập nhật số lượng giỏ hàng
- [ ] Xóa sản phẩm khỏi giỏ hàng
- [ ] Thêm vào yêu thích
- [ ] Xem danh sách yêu thích
- [ ] Xem tin tức
- [ ] Xem FAQ
- [ ] Đặt câu hỏi diễn đàn
- [ ] Quản lý địa chỉ (CRUD)
- [ ] Đặt hàng COD
- [ ] Xem thông tin liên hệ
- [ ] Xem đơn hàng
- [ ] Hủy đơn hàng
- [ ] Chat với admin
- [ ] Đánh giá sản phẩm
- [ ] Cập nhật thông tin cá nhân

### **API Functions**
- [ ] Authentication APIs
- [ ] Product APIs
- [ ] Cart APIs
- [ ] Order APIs
- [ ] Payment APIs

---

## 🚨 **LƯU Ý KHI TEST**

1. **Đăng nhập trước khi test**: Đảm bảo đăng nhập với tài khoản phù hợp
2. **Kiểm tra dữ liệu**: Đảm bảo có dữ liệu test trong database
3. **Test theo thứ tự**: Test các chức năng theo thứ tự logic
4. **Kiểm tra response**: Xem response có đúng format không
5. **Test error cases**: Test các trường hợp lỗi
6. **Kiểm tra validation**: Test validation của form
7. **Test permissions**: Kiểm tra quyền truy cập

---

## 📊 **KẾT QUẢ TEST**

Sau khi test xong, ghi lại kết quả:
- ✅ **Pass**: Chức năng hoạt động đúng
- ❌ **Fail**: Chức năng có lỗi
- ⚠️ **Warning**: Chức năng hoạt động nhưng có vấn đề nhỏ

**Chúc bạn test thành công!** 🎉
