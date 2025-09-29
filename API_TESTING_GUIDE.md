# HƯỚNG DẪN TEST RESTFUL API ĐẦY ĐỦ

## 🔧 **THÔNG TIN CƠ BẢN**

- **API Base URL**: `http://127.0.0.1:8000/api/v1`
- **Content-Type**: `application/json`
- **Authentication**: Bearer Token
- **Test User**: `test@example.com` / `password`

---

## 🔐 **1. AUTHENTICATION APIs**

### **1.1. Đăng ký tài khoản**
- **URL**: `POST http://127.0.0.1:8000/api/v1/auth/register`
- **Headers**: `Content-Type: application/json`
- **Body**:
  ```json
  {
    "name": "Nguyễn Văn A",
    "email": "nva@example.com",
    "password": "password123",
    "password_confirmation": "password123",
    "phone": "0123456789"
  }
  ```
- **Response Success**:
  ```json
  {
    "success": true,
    "message": "Đăng ký thành công",
    "data": {
      "user": {
        "id": 1,
        "name": "Nguyễn Văn A",
        "email": "nva@example.com",
        "role": "customer",
        "created_at": "2025-09-27T16:00:00.000000Z"
      },
      "token": "abc123def456...",
      "token_type": "Bearer"
    }
  }
  ```
- **Response Error**:
  ```json
  {
    "success": false,
    "message": "Dữ liệu không hợp lệ",
    "errors": {
      "email": ["Email đã tồn tại"],
      "password": ["Mật khẩu phải có ít nhất 8 ký tự"]
    }
  }
  ```

### **1.2. Đăng nhập**
- **URL**: `POST http://127.0.0.1:8000/api/v1/auth/login`
- **Headers**: `Content-Type: application/json`
- **Body**:
  ```json
  {
    "email": "test@example.com",
    "password": "password"
  }
  ```
- **Response Success**:
  ```json
  {
    "success": true,
    "message": "Đăng nhập thành công",
    "data": {
      "user": {
        "id": 4,
        "name": "Test User",
        "email": "test@example.com",
        "role": "customer",
        "created_at": "2025-09-27T15:57:20.000000Z"
      },
      "token": "9dfa5389b963d3eae037cda9c84af515892bbb55057892747cd55abee3a5ba39",
      "token_type": "Bearer"
    }
  }
  ```
- **Response Error**:
  ```json
  {
    "success": false,
    "message": "Email hoặc mật khẩu không đúng"
  }
  ```

### **1.3. Lấy thông tin user**
- **URL**: `GET http://127.0.0.1:8000/api/v1/user`
- **Headers**: `Authorization: Bearer {token}`
- **Response Success**:
  ```json
  {
    "success": true,
    "data": {
      "user": {
        "id": 4,
        "name": "Test User",
        "email": "test@example.com",
        "role": "customer",
        "avatar": null,
        "phone": null,
        "birth_date": null,
        "gender": null,
        "address": null
      }
    }
  }
  ```

### **1.4. Cập nhật thông tin user**
- **URL**: `PUT http://127.0.0.1:8000/api/v1/user`
- **Headers**: `Authorization: Bearer {token}`, `Content-Type: application/json`
- **Body**:
  ```json
  {
    "name": "Nguyễn Văn A Updated",
    "phone": "0987654321",
    "birth_date": "1990-01-01",
    "gender": "male",
    "address": "Số 123, đường ABC"
  }
  ```

### **1.5. Đăng xuất**
- **URL**: `POST http://127.0.0.1:8000/api/v1/auth/logout`
- **Headers**: `Authorization: Bearer {token}`
- **Response**:
  ```json
  {
    "success": true,
    "message": "Đăng xuất thành công"
  }
  ```

---

## 📦 **2. PRODUCT APIs**

### **2.1. Lấy danh sách sản phẩm**
- **URL**: `GET http://127.0.0.1:8000/api/v1/products`
- **Query Parameters**:
  - `page=1` (số trang)
  - `per_page=12` (số sản phẩm mỗi trang)
  - `category_id=1` (filter theo danh mục)
  - `min_price=1000000` (giá tối thiểu)
  - `max_price=10000000` (giá tối đa)
  - `search=bosch` (tìm kiếm theo tên)
  - `sort_by=price` (sắp xếp theo: created_at, price, name)
  - `sort_order=asc` (thứ tự: asc, desc)
- **Response**:
  ```json
  {
    "success": true,
    "data": {
      "current_page": 1,
      "data": [
        {
          "id": 1,
          "name": "Máy hút mùi âm tủ Bosch DWF97CR50",
          "description": "Máy hút mùi âm tủ cao cấp của Bosch với công suất 650m³/h...",
          "image": "products/ifePMkhH7LcoPXjPY4gMYZKkmZiUpOPCLzh03UTv.jpg",
          "image2": null,
          "image3": null,
          "quantity": 13,
          "price": "8500000.00",
          "features": null,
          "category_id": 1,
          "is_active": true,
          "created_at": "2025-08-29T05:31:49.000000Z",
          "updated_at": "2025-09-27T13:43:27.000000Z",
          "average_rating": "5.0000",
          "reviews_count": 2,
          "category": {
            "id": 1,
            "name": "Máy hút mùi âm tủ"
          }
        }
      ],
      "first_page_url": "http://127.0.0.1:8000/api/v1/products?page=1",
      "from": 1,
      "last_page": 2,
      "last_page_url": "http://127.0.0.1:8000/api/v1/products?page=2",
      "next_page_url": "http://127.0.0.1:8000/api/v1/products?page=2",
      "path": "http://127.0.0.1:8000/api/v1/products",
      "per_page": 12,
      "prev_page_url": null,
      "to": 12,
      "total": 20
    },
    "message": "Lấy danh sách sản phẩm thành công"
  }
  ```

### **2.2. Chi tiết sản phẩm**
- **URL**: `GET http://127.0.0.1:8000/api/v1/products/1`
- **Response**:
  ```json
  {
    "success": true,
    "data": {
      "product": {
        "id": 1,
        "name": "Máy hút mùi âm tủ Bosch DWF97CR50",
        "description": "Máy hút mùi âm tủ cao cấp của Bosch...",
        "image": "products/ifePMkhH7LcoPXjPY4gMYZKkmZiUpOPCLzh03UTv.jpg",
        "quantity": 13,
        "price": "8500000.00",
        "category": {
          "id": 1,
          "name": "Máy hút mùi âm tủ"
        },
        "reviews": [
          {
            "id": 1,
            "rating": 5,
            "comment": "Sản phẩm rất tốt",
            "user": {
              "name": "Nguyễn Văn A"
            },
            "created_at": "2025-09-27T16:00:00.000000Z"
          }
        ]
      },
      "related_products": []
    }
  }
  ```

### **2.3. Tìm kiếm sản phẩm**
- **URL**: `GET http://127.0.0.1:8000/api/v1/products/search/bosch`
- **Response**: Tương tự như danh sách sản phẩm

### **2.4. Sản phẩm theo danh mục**
- **URL**: `GET http://127.0.0.1:8000/api/v1/products/category/1`
- **Response**: Tương tự như danh sách sản phẩm

---

## 📂 **3. CATEGORY APIs**

### **3.1. Lấy danh sách danh mục**
- **URL**: `GET http://127.0.0.1:8000/api/v1/categories`
- **Response**:
  ```json
  {
    "success": true,
    "data": [
      {
        "id": 1,
        "name": "Máy hút mùi âm tủ",
        "created_at": "2025-08-29T05:31:49.000000Z",
        "updated_at": "2025-08-29T05:31:49.000000Z",
        "products_count": 3
      },
      {
        "id": 2,
        "name": "Máy hút mùi kính cong",
        "created_at": "2025-08-29T05:31:49.000000Z",
        "updated_at": "2025-08-29T05:31:49.000000Z",
        "products_count": 3
      }
    ],
    "message": "Lấy danh sách danh mục thành công"
  }
  ```

### **3.2. Chi tiết danh mục**
- **URL**: `GET http://127.0.0.1:8000/api/v1/categories/1`
- **Response**:
  ```json
  {
    "success": true,
    "data": {
      "category": {
        "id": 1,
        "name": "Máy hút mùi âm tủ",
        "products": [
          {
            "id": 1,
            "name": "Máy hút mùi âm tủ Bosch DWF97CR50",
            "price": "8500000.00"
          }
        ]
      }
    }
  }
  ```

### **3.3. Thêm danh mục (Admin)**
- **URL**: `POST http://127.0.0.1:8000/api/v1/categories`
- **Headers**: `Authorization: Bearer {admin_token}`, `Content-Type: application/json`
- **Body**:
  ```json
  {
    "name": "Máy hút mùi đảo"
  }
  ```

### **3.4. Sửa danh mục (Admin)**
- **URL**: `PUT http://127.0.0.1:8000/api/v1/categories/2`
- **Headers**: `Authorization: Bearer {admin_token}`, `Content-Type: application/json`
- **Body**:
  ```json
  {
    "name": "Máy hút mùi kính phẳng"
  }
  ```

### **3.5. Xóa danh mục (Admin)**
- **URL**: `DELETE http://127.0.0.1:8000/api/v1/categories/2`
- **Headers**: `Authorization: Bearer {admin_token}`

---

## 🛒 **4. CART APIs (Cần Authentication)**

### **4.1. Lấy giỏ hàng**
- **URL**: `GET http://127.0.0.1:8000/api/v1/cart`
- **Headers**: `Authorization: Bearer {token}`
- **Response**:
  ```json
  {
    "success": true,
    "data": {
      "cart": {
        "id": 5,
        "user_id": 4,
        "items": [
          {
            "id": 1,
            "cart_id": 5,
            "product_id": 1,
            "quantity": 2,
            "product": {
              "id": 1,
              "name": "Máy hút mùi âm tủ Bosch DWF97CR50",
              "price": "8500000.00",
              "image": "products/ifePMkhH7LcoPXjPY4gMYZKkmZiUpOPCLzh03UTv.jpg"
            }
          }
        ]
      },
      "total_amount": 17000000,
      "items_count": 2
    },
    "message": "Lấy giỏ hàng thành công"
  }
  ```

### **4.2. Thêm sản phẩm vào giỏ hàng**
- **URL**: `POST http://127.0.0.1:8000/api/v1/cart/add`
- **Headers**: `Authorization: Bearer {token}`, `Content-Type: application/json`
- **Body**:
  ```json
  {
    "product_id": 1,
    "quantity": 2
  }
  ```
- **Response**:
  ```json
  {
    "success": true,
    "data": {
      "cart_item": {
        "id": 1,
        "cart_id": 5,
        "product_id": 1,
        "quantity": 2,
        "product": {
          "id": 1,
          "name": "Máy hút mùi âm tủ Bosch DWF97CR50",
          "price": "8500000.00"
        }
      }
    },
    "message": "Thêm sản phẩm vào giỏ hàng thành công"
  }
  ```

### **4.3. Cập nhật số lượng giỏ hàng**
- **URL**: `PUT http://127.0.0.1:8000/api/v1/cart/update`
- **Headers**: `Authorization: Bearer {token}`, `Content-Type: application/json`
- **Body**:
  ```json
  {
    "product_id": 1,
    "quantity": 3
  }
  ```

### **4.4. Xóa sản phẩm khỏi giỏ hàng**
- **URL**: `DELETE http://127.0.0.1:8000/api/v1/cart/remove/1`
- **Headers**: `Authorization: Bearer {token}`

### **4.5. Xóa toàn bộ giỏ hàng**
- **URL**: `DELETE http://127.0.0.1:8000/api/v1/cart/clear`
- **Headers**: `Authorization: Bearer {token}`

### **4.6. Chọn sản phẩm để checkout**
- **URL**: `POST http://127.0.0.1:8000/api/v1/cart/select-items`
- **Headers**: `Authorization: Bearer {token}`, `Content-Type: application/json`
- **Body**:
  ```json
  {
    "selected_items": [15, 16]
  }
  ```

---

## ❤️ **5. FAVORITE APIs (Cần Authentication)**

### **5.1. Lấy danh sách yêu thích**
- **URL**: `GET http://127.0.0.1:8000/api/v1/favorites`
- **Headers**: `Authorization: Bearer {token}`
- **Response**:
  ```json
  {
    "success": true,
    "data": [
      {
        "id": 1,
        "user_id": 4,
        "product_id": 1,
        "created_at": "2025-09-27T16:00:00.000000Z",
        "product": {
          "id": 1,
          "name": "Máy hút mùi âm tủ Bosch DWF97CR50",
          "price": "8500000.00",
          "image": "products/ifePMkhH7LcoPXjPY4gMYZKkmZiUpOPCLzh03UTv.jpg"
        }
      }
    ],
    "message": "Lấy danh sách yêu thích thành công"
  }
  ```

### **5.2. Thêm vào yêu thích**
- **URL**: `POST http://127.0.0.1:8000/api/v1/favorites/1`
- **Headers**: `Authorization: Bearer {token}`
- **Response**:
  ```json
  {
    "success": true,
    "message": "Đã thêm sản phẩm vào danh sách yêu thích"
  }
  ```

### **5.3. Xóa khỏi yêu thích**
- **URL**: `DELETE http://127.0.0.1:8000/api/v1/favorites/1`
- **Headers**: `Authorization: Bearer {token}`
- **Response**:
  ```json
  {
    "success": true,
    "message": "Đã xóa sản phẩm khỏi danh sách yêu thích"
  }
  ```

---

## 📋 **6. ORDER APIs (Cần Authentication)**

### **6.1. Tạo đơn hàng**
- **URL**: `POST http://127.0.0.1:8000/api/v1/checkout`
- **Headers**: `Authorization: Bearer {token}`, `Content-Type: application/json`
- **Body**:
  ```json
  {
    "shipping_name": "Nguyễn Văn A",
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
- **Response**:
  ```json
  {
    "success": true,
    "data": {
      "order": {
        "id": 1,
        "order_number": "ORD-20250927-ABC123",
        "user_id": 4,
        "subtotal": 17000000,
        "shipping_fee": 30000,
        "total_amount": 17030000,
        "payment_method": "cod",
        "payment_status": "pending",
        "status": "pending",
        "shipping_name": "Nguyễn Văn A",
        "shipping_phone": "0123456789",
        "shipping_address": "Số 123, đường ABC",
        "items": [
          {
            "id": 1,
            "product_id": 1,
            "product_name": "Máy hút mùi âm tủ Bosch DWF97CR50",
            "product_price": "8500000.00",
            "quantity": 2,
            "subtotal": 17000000
          }
        ]
      }
    },
    "message": "Tạo đơn hàng thành công"
  }
  ```

### **6.2. Lấy danh sách đơn hàng**
- **URL**: `GET http://127.0.0.1:8000/api/v1/orders`
- **Headers**: `Authorization: Bearer {token}`
- **Query Parameters**:
  - `status=pending` (pending, processing, delivered, cancelled)
  - `payment_method=cod` (cod, bank_transfer, momo)
  - `sort_by=created_at` (created_at, total_amount)
  - `sort_order=desc` (asc, desc)
- **Response**:
  ```json
  {
    "success": true,
    "data": [
      {
        "id": 1,
        "order_number": "ORD-20250927-ABC123",
        "total_amount": 17030000,
        "payment_method": "cod",
        "payment_status": "pending",ok, nhu
        "status": "pending",
        "created_at": "2025-09-27T16:00:00.000000Z",
        "items_count": 2
      }
    ],
    "message": "Lấy danh sách đơn hàng thành công"
  }
  ```

### **6.3. Chi tiết đơn hàng**
- **URL**: `GET http://127.0.0.1:8000/api/v1/orders/8`
- **Headers**: `Authorization: Bearer {token}`
- **Response**:
  ```json
  {
    "success": true,
    "data": {
      "order": {
        "id": 1,
        "order_number": "ORD-20250927-ABC123",
        "user_id": 4,
        "subtotal": 17000000,
        "shipping_fee": 30000,
        "total_amount": 17030000,
        "payment_method": "cod",
        "payment_status": "pending",
        "status": "pending",
        "shipping_name": "Nguyễn Văn A",
        "shipping_phone": "0123456789",
        "shipping_address": "Số 123, đường ABC",
        "shipping_province_name": "Hà Nội",
        "shipping_district_name": "Cầu Giấy",
        "shipping_ward_name": "Dịch Vọng",
        "notes": "Giao hàng vào buổi chiều",
        "created_at": "2025-09-27T16:00:00.000000Z",
        "items": [
          {
            "id": 1,
            "product_id": 1,
            "product_name": "Máy hút mùi âm tủ Bosch DWF97CR50",
            "product_price": "8500000.00",
            "quantity": 2,
            "subtotal": 17000000
          }
        ]
      }
    }
  }
  ```

### **6.4. Hủy đơn hàng**
- **URL**: `POST http://127.0.0.1:8000/api/v1/orders/11/cancel`
- **Headers**: `Authorization: Bearer {token}`
- **Body**:
  ```json
  {
    "reason": "Thay đổi ý định"
  }
  ```

- Lưu ý:
  - Cho phép hủy khi trạng thái đơn là `pending`, `waiting_payment`, `processing`.
  - Nếu đơn không thuộc các trạng thái trên, API sẽ trả `400` với thông báo không thể hủy.

### **6.5. Lấy trạng thái đơn hàng**
- **URL**: `GET http://127.0.0.1:8000/api/v1/orders/11/status`
- **Headers**: `Authorization: Bearer {token}`
- **Response**:
  ```json
  {
    "success": true,
    "data": {
      "order_id": 1,
      "status": "processing",
      "payment_status": "paid",
      "updated_at": "2025-09-27T16:30:00.000000Z"
    }
  }
  ```

---

## ⭐ **7. REVIEW APIs**

### **7.1. Lấy đánh giá sản phẩm**
- **URL**: `GET http://127.0.0.1:8000/api/v1/products/1/reviews`
- **Query Parameters**:
  - `rating=5` (filter theo rating 1-5)
  - `sort_by=created_at` (created_at, rating)
  - `sort_order=desc` (asc, desc)
- **Response**:
  ```json
  {
    "success": true,
    "data": [
      {
        "id": 1,
        "product_id": 1,
        "user_id": 4,
        "rating": 5,
        "comment": "Sản phẩm rất tốt, giao hàng nhanh",
        "created_at": "2025-09-27T16:00:00.000000Z",
        "user": {
          "id": 4,
          "name": "Test User"
        }
      }
    ],
    "message": "Lấy đánh giá sản phẩm thành công"
  }
  ```

### **7.2. Tạo đánh giá (Cần Authentication)**
- **URL**: `POST http://127.0.0.1:8000/api/v1/products/21/reviews`
- **Headers**: `Authorization: Bearer {token}`, `Content-Type: application/json`
- **Body**:
  ```json
  {
    "rating": 5,
    "comment": "Sản phẩm rất tốt, giao hàng nhanh"
  }
  ```

### **7.3. Xóa đánh giá (Cần Authentication)**
- **URL**: `DELETE http://127.0.0.1:8000/api/v1/reviews/4`
- **Headers**: `Authorization: Bearer {token}`

---

## 📰 **8. NEWS APIs**

### **8.1. Lấy danh sách tin tức**
- **URL**: `GET http://127.0.0.1:8000/api/v1/news`
- **Query Parameters**:
  - `category=xu-hướng` (filter theo danh mục)
  - `search=Xu hướng` (tìm kiếm theo tiêu đề)
  - `sort_by=created_at` (created_at, title)
  - `sort_order=desc` (asc, desc)
- **Response**:
  ```json
  {
    "success": true,
    "data": [
      {
        "id": 1,
        "title": "iPhone 15 Pro Max ra mắt",
        "slug": "iphone-15-pro-max-ra-mat",
        "excerpt": "Apple vừa ra mắt iPhone 15 Pro Max...",
        "content": "Apple vừa ra mắt iPhone 15 Pro Max với nhiều tính năng mới...",
        "category": "Tin tức công nghệ",
        "is_published": true,
        "is_featured": true,
        "created_at": "2025-09-27T16:00:00.000000Z"
      }
    ],
    "message": "Lấy danh sách tin tức thành công"
  }
  ```

### **8.2. Chi tiết tin tức**
- **URL**: `GET http://127.0.0.1:8000/api/v1/news/1`
- **Response**:
  ```json
  {
    "success": true,
    "data": {
      "news": {
        "id": 1,
            "title": "Xu Hướng Máy Hút Mùi 2025",
            "slug": "xu-huong-may-hut-mui-2025",
            "excerpt": "Khám phá những xu hướng mới nhất trong thiết kế và công nghệ máy hút mùi cho căn bếp hiện đại năm 2025.",
            "content": "<h2>Xu Hướng Thiết Kế 2025</h2>\r\n<p>Năm 2025 mang đến những xu hướng thiết kế m&aacute;y h&uacute;t m&ugrave;i ho&agrave;n to&agrave;n mới, tập trung v&agrave;o t&iacute;nh thẩm mỹ v&agrave; hiệu quả sử dụng.</p>\r\n<h3>1. Thiết Kế Tối Giản</h3>\r\n<p>Xu hướng thiết kế tối giản tiếp tục thống trị thị trường với những đường n&eacute;t sạch sẽ, m&agrave;u sắc trung t&iacute;nh v&agrave; kiểu d&aacute;ng hiện đại.</p>\r\n<h3>2. C&ocirc;ng Nghệ Th&ocirc;ng Minh</h3>\r\n<p>C&aacute;c d&ograve;ng m&aacute;y h&uacute;t m&ugrave;i mới được t&iacute;ch hợp c&ocirc;ng nghệ IoT, cho ph&eacute;p điều khiển từ xa qua smartphone v&agrave; tự động điều chỉnh tốc độ h&uacute;t.</p>\r\n<h3>3. Tiết Kiệm Năng Lượng</h3>\r\n<p>Với c&ocirc;ng nghệ inverter ti&ecirc;n tiến, m&aacute;y h&uacute;t m&ugrave;i 2025 tiết kiệm điện năng l&ecirc;n đến 40% so với c&aacute;c d&ograve;ng cũ.</p>\r\n<h3>4. Vật Liệu Cao Cấp</h3>\r\n<p>Sử dụng th&eacute;p kh&ocirc;ng gỉ 304, k&iacute;nh cường lực v&agrave; c&aacute;c vật liệu chống b&aacute;m d&iacute;nh gi&uacute;p dễ d&agrave;ng vệ sinh v&agrave; bảo tr&igrave;.</p>",
            "image": "news/WkQu7U1dPTc77E45lWFxzIsL0EsQCqUu5bcdX6U4.jpg",
            "category": "xu-hướng",
            "author": "Admin",
            "is_featured": true,
            "is_published": true,
            "views": 159,
            "created_at": "2025-08-29T05:31:56.000000Z",
            "updated_at": "2025-09-12T03:25:03.000000Z"
      },
      "related_news": []
    }
  }
  ```

### **8.3. Tạo tin tức (Admin)**
- **URL**: `POST http://127.0.0.1:8000/api/v1/news`
- **Headers**: `Authorization: Bearer {admin_token}`, `Content-Type: application/json`
- **Body**:
  ```json
  {
    "title": "Mẫu máy hút mùi mới 2025",
    "excerpt": "Tóm tắt ngắn...",
    "content": "Nội dung chi tiết...",
    "image": "news/abc.jpg",
    "category": "xu-hướng",
    "is_featured": false,
    "is_published": true
  }
  ```

### **8.4. Sửa tin tức (Admin)**
- **URL**: `PUT http://127.0.0.1:8000/api/v1/news/1`
- **Headers**: `Authorization: Bearer {admin_token}`, `Content-Type: application/json`
- **Body**:
  ```json
  {
    "title": "Tiêu đề mới",
    "is_published": false
  }
  ```

### **8.5. Xóa tin tức (Admin)**
- **URL**: `DELETE http://127.0.0.1:8000/api/v1/news/1`
- **Headers**: `Authorization: Bearer {admin_token}`

> Lưu ý: Các API ghi của News yêu cầu tài khoản admin.

---

## ❓ **9. FAQ APIs**

### **9.1. Lấy danh sách FAQ**
- **URL**: `GET http://127.0.0.1:8000/api/v1/faqs`

### **9.2. Tạo FAQ (Admin)**
- **URL**: `POST http://127.0.0.1:8000/api/v1/faqs`
- **Headers**: `Authorization: Bearer {admin_token}`, `Content-Type: application/json`
- **Body**:
  ```json
  {
    "question": "Thời gian giao hàng?",
    "answer": "2-5 ngày làm việc",
    "sort_order": 1,
    "is_visible": true
  }
  ```

### **9.3. Sửa FAQ (Admin)**
- **URL**: `PUT http://127.0.0.1:8000/api/v1/faqs/1`

### **9.4. Xóa FAQ (Admin)**
- **URL**: `DELETE http://127.0.0.1:8000/api/v1/faqs/1`



## 👤 **10. USER MANAGEMENT APIs (Admin)**

- **Xem chi tiết**: `GET http://127.0.0.1:8000/api/v1/users/{id}`
- **Cập nhật**: `PUT http://127.0.0.1:8000/api/v1/users/{id}`
- **Xóa**: `DELETE http://127.0.0.1:8000/api/v1/users/{id}`
- **Vô hiệu hóa/Kích hoạt**: `PATCH http://127.0.0.1:8000/api/v1/users/{id}/toggle-status`

Body cập nhật (ví dụ):
```json
{
  "name": "Nguyễn Văn B",
  "email": "b@example.com",
  "role": "customer"
}
```

---

## 📈 **11. REPORT/STATISTICS APIs**

### **11.1. Báo cáo tổng hợp (Admin)**
- **URL**: `GET http://127.0.0.1:8000/api/v1/reports/summary`
- **Headers**: `Authorization: Bearer {admin_token}`, `Accept: application/json`
- **Query Params**:
  - `date_from=01/09/2025` (dd/mm/yyyy, mặc định 30 ngày gần nhất)
  - `date_to=29/09/2025` (dd/mm/yyyy)
  - `group_by=day` (day|month)
- **Response**:
  ```json
  {
    "success": true,
    "data": {
      "range": { "from": "2025-09-01", "to": "2025-09-29" },
      "summary": {
        "revenue": 123456789,
        "orders_total": 120,
        "status_counts": {
          "pending": 10,
          "processing": 15,
          "shipped": 5,
          "delivered": 80,
          "cancelled": 10
        }
      },
      "revenue_by_period": [
        { "period": "2025-09-01", "revenue": 10000000 }
      ],
      "top_products": [
        { "product_id": 21, "total_qty": 35, "product": { "id": 21, "name": "Sản phẩm A", "price": "8500000.00" } }
      ],
      "top_customers": [
        { "user_id": 4, "spent": 50000000, "user": { "id": 4, "name": "Test User", "email": "test@example.com" } }
      ]
    },
    "message": "Lấy báo cáo tổng hợp thành công"
  }
  ```

---

## 💬 **12. CHAT APIs (Cần Authentication)**

- **Lịch sử hội thoại với user**: `GET http://127.0.0.1:8000/api/v1/chat/history/{userId}`
- **Gửi tin nhắn**: `POST http://127.0.0.1:8000/api/v1/chat/send`
  - Body:
  ```json
  {
    "receiver_id": 1,
    "message": "Xin chào"
  }
  ```
- **Đánh dấu đã đọc**: `POST http://127.0.0.1:8000/api/v1/chat/mark-read/{userId}`

---

## 📦 **13. INVENTORY APIs (Admin)**

- **Xem tồn kho**: `GET http://127.0.0.1:8000/api/v1/inventory`
- **Nhập thêm sản phẩm**: `POST http://127.0.0.1:8000/api/v1/inventory/{productId}/add-stock`
  - Body:
  ```json
  {
    "quantity": 10,
    "notes": "Nhập bổ sung"
  }
  ```
- **Lịch sử giao dịch**: `GET http://127.0.0.1:8000/api/v1/inventory/history?product_id=1&type=in&per_page=20`

---

## 💳 **14. PAYMENT APIs (Cần Authentication)**

### **14.1. Tạo thanh toán MoMo**
- **URL**: `POST http://127.0.0.1:8000/api/v1/payment/momo/1`
- **Headers**: `Authorization: Bearer {token}`
- **Response**:
  ```json
  {
    "success": true,
    "data": {
      "pay_url": "https://payment.momo.vn/v2/gateway/pay/1234567890",
      "order_id": "1234567890_1",
      "amount": 17030000,
      "request_id": "1234567890"
    },
    "message": "Tạo thanh toán MoMo thành công"
  }
  ```

- Hướng dẫn test end-to-end với Postman (khuyến nghị):
  1) Thêm sản phẩm vào giỏ hàng
     - Method: `POST`
     - URL: `http://127.0.0.1:8000/api/v1/cart/add`
     - Headers: `Authorization: Bearer {token}`, `Content-Type: application/json`, `Accept: application/json`
     - Body (raw JSON):
       ```json
       {
         "product_id": 1,
         "quantity": 1
       }
       ```
  2) Chọn item để checkout (lấy `cart_item_id` từ bước 1 hoặc gọi GET `/api/v1/cart` để xem)
     - Method: `POST`
     - URL: `http://127.0.0.1:8000/api/v1/cart/select-items`
     - Headers: giống bước 1
     - Body:
       ```json
       {
         "selected_items": [15]
       }
       ```
  3) Tạo đơn hàng (checkout)
     - Method: `POST`
     - URL: `http://127.0.0.1:8000/api/v1/checkout`
     - Headers: giống bước 1
     - Body:
       ```json
       {
         "shipping_name": "Nguyễn Văn A",
         "shipping_phone": "0123456789",
         "shipping_address": "Số 123, đường ABC",
         "shipping_province_id": 1,
         "shipping_province_name": "Hà Nội",
         "shipping_district_id": 1,
         "shipping_district_name": "Cầu Giấy",
         "shipping_ward_id": 1,
         "shipping_ward_name": "Dịch Vọng",
         "payment_method": "momo",
         "notes": "Test thanh toán"
       }
       ```
     - Ghi lại `order.id` trong response (dùng cho bước 4)
  4) Tạo thanh toán MoMo cho đơn vừa tạo
     - Method: `POST`
     - URL: `http://127.0.0.1:8000/api/v1/payment/momo/{order_id}`
     - Headers: `Authorization: Bearer {token}`, `Accept: application/json`
     - Kỳ vọng: 200 + `data.pay_url` (link chuyển tới cổng MoMo)

- Lưu ý/Khắc phục lỗi thường gặp:
  - 404 "Không tìm thấy đơn hàng hoặc bạn không có quyền": `order_id` không tồn tại hoặc token không phải chủ đơn (trừ admin). Hãy dùng `order_id` ở bước 3 hoặc token admin.
  - 400 "Đơn hàng không ở trạng thái chờ thanh toán": chỉ hỗ trợ `payment_status` là `pending` hoặc `waiting_payment`. Hãy tạo đơn mới theo flow trên.
  - 500 "cURL error 3: URL rejected: No host part in the URL": thiếu cấu hình endpoint MoMo. Dự án đã có fallback sandbox `https://test-payment.momo.vn`; nếu bạn cấu hình riêng, đảm bảo `services.momo.endpoint` là một URL đầy đủ domain (ví dụ: `https://test-payment.momo.vn`).

### **14.2. Tạo thanh toán MoMo tạm thời**
- **URL**: `POST http://127.0.0.1:8000/api/v1/payment/momo/temp`
- **Headers**: `Authorization: Bearer {token}`, `Content-Type: application/json`
- **Body**:
  ```json
  {
    "shipping_name": "Nguyễn Văn A",
    "shipping_phone": "0123456789",
    "shipping_address": "Số 123, đường ABC",
    "shipping_province_id": 1,
    "shipping_province_name": "Hà Nội",
    "shipping_district_id": 1,
    "shipping_district_name": "Cầu Giấy",
    "shipping_ward_id": 1,
    "shipping_ward_name": "Dịch Vọng",
    "payment_method": "momo",
    "notes": "Giao hàng vào buổi chiều"
  }
  ```

### **14.3. Callback MoMo (Webhook)**
- **URL**: `GET http://127.0.0.1:8000/api/v1/payment/momo/callback`
- **Query Parameters**: MoMo sẽ gửi các tham số callback
- **Response**: Redirect đến trang success

---

## 🚨 **ERROR RESPONSES**

### **Validation Error (422)**
```json
{
  "success": false,
  "message": "Dữ liệu không hợp lệ",
  "errors": {
    "email": ["Email đã tồn tại"],
    "password": ["Mật khẩu phải có ít nhất 8 ký tự"],
    "phone": ["Số điện thoại không hợp lệ"]
  }
}
```

### **\ Authentication Error (401)**
```json
{
  "success": false,
  "message": "Unauthorized. Token not provided."
}
```

### **. Authorization Error (403)**
```json
{
  "success": false,
  "message": "Bạn không có quyền truy cập tài nguyên này"
}
```

### **. Not Found Error (404)**
```json
{
  "success": false,
  "message": "Không tìm thấy tài nguyên"
}
```

### **. Server Error (500)**
```json
{
  "success": false,
  "message": "Lỗi máy chủ nội bộ"
}
```

---

## 📋 **CHECKLIST TEST**

### **Authentication APIs**
- [ ] Đăng ký tài khoản
- [ ] Đăng nhập
- [ ] Lấy thông tin user
- [ ] Cập nhật thông tin user
- [ ] Đăng xuất

### **Product APIs**
- [ ] Lấy danh sách sản phẩm (có filter, sort, pagination)
- [ ] Chi tiết sản phẩm
- [ ] Tìm kiếm sản phẩm
- [ ] Sản phẩm theo danh mục

### **Category APIs**
- [ ] Lấy danh sách danh mục
- [ ] Chi tiết danh mục

### **Cart APIs**
- [ ] Lấy giỏ hàng
- [ ] Thêm sản phẩm vào giỏ hàng
- [ ] Cập nhật số lượng giỏ hàng
- [ ] Xóa sản phẩm khỏi giỏ hàng
- [ ] Xóa toàn bộ giỏ hàng
- [ ] Chọn sản phẩm để checkout

### **Favorite APIs**
- [ ] Lấy danh sách yêu thích
- [ ] Thêm vào yêu thích
- [ ] Xóa khỏi yêu thích

### **Order APIs**
- [ ] Tạo đơn hàng
- [ ] Lấy danh sách đơn hàng (có filter, sort)
- [ ] Chi tiết đơn hàng
- [ ] Hủy đơn hàng
- [ ] Lấy trạng thái đơn hàng

### **Review APIs**
- [ ] Lấy đánh giá sản phẩm (có filter, sort)
- [ ] Tạo đánh giá
- [ ] Cập nhật đánh giá
- [ ] Xóa đánh giá

### **News APIs**
- [ ] Lấy danh sách tin tức (có filter, search, sort)
- [ ] Chi tiết tin tức

### **Payment APIs**
- [ ] Tạo thanh toán MoMo
- [ ] Tạo thanh toán MoMo tạm thời
- [ ] Callback MoMo
- [ ] IPN MoMo

### **Error Handling**
- [ ] Validation errors (422)
- [ ] Authentication errors (401)
- [ ] Authorization errors (403)
- [ ] Not found errors (404)
- [ ] Server errors (500)

---

## 🔧 **CÁCH SỬ DỤNG POSTMAN**

1. **Import Collection**: Tạo collection mới trong Postman
2. **Set Environment Variables**:
   - `base_url`: `http://127.0.0.1:8000/api/v1`
   - `token`: `{token_from_login}`
3. **Authentication**: Sử dụng Bearer Token cho các API cần authentication
4. **Headers**: Luôn set `Content-Type: application/json` cho POST/PUT requests
5. **Test Scripts**: Thêm script để tự động lưu token sau khi login

---

## 📊 **KẾT QUẢ TEST**

Sau khi test xong, ghi lại kết quả:
- ✅ **Pass**: API hoạt động đúng, trả về JSON đúng format
- ❌ **Fail**: API có lỗi hoặc trả về sai format
- ⚠️ **Warning**: API hoạt động nhưng có vấn đề nhỏ

**Chúc bạn test thành công!** 🎉
