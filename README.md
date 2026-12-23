# UTE Online Shop – Đề thi Quá trình Môn Lập Trình Web (Đề số 12)

- **Họ và tên:** Trần Nguyễn Tân Tiến
- **MSSV:** 24110061
- **Mã đề:** 12
- **Công nghệ:** Spring Boot 3.3.5 + Spring Data JPA + SQL Server + JSP/JSTL + SiteMesh 3.2.1

## 1. Cách tạo Database SQL Server
1. Mở **SQL Server Management Studio (SSMS)** (hoặc `sqlcmd`) và chạy file `database_24110061.sql` để tạo database `OnlineShop_De12_24110061`.
2. Khi chạy ứng dụng lần đầu, Hibernate (`ddl-auto=update`) tự động tạo đủ 7 bảng theo đúng sơ đồ đề thi (`UserRoles`, `Seller`, `Users`, `Category`, `Product`, `Cart`, `CartItem`) và `DataInitializer_24110061` tự động nạp dữ liệu mẫu (3 roles, 3 sellers, 8 users, 8 categories, 8 products).
3. **Giải thích xử lý ID tăng tự động cho `CartID` và `CartItemID`:**
   - Các bảng `UserRoles`, `Users`, `Seller`, `Category`, `Product` có khóa chính kiểu `int` sử dụng `@GeneratedValue(strategy = GenerationType.IDENTITY)`.
   - Riêng 2 bảng `Cart` và `CartItem` trong sơ đồ đề bài có khóa chính kiểu `nvarchar(50)` (không hỗ trợ `IDENTITY` trong SQL Server), nên trong JPA Entity (`Cart_24110061` và `CartItem_24110061`) sử dụng `@GeneratedValue(strategy = GenerationType.UUID)` để tự động sinh mã chuỗi duy nhất (36 ký tự, tương thích hoàn toàn với `NVARCHAR(50)`).

## 2. Cấu hình kết nối SQL Server
- File cấu hình: `src/main/resources/application.properties`
- Sử dụng **Windows Authentication**:
  `spring.datasource.url=jdbc:sqlserver://localhost:1433;databaseName=OnlineShop_De12_24110061;integratedSecurity=true;encrypt=true;trustServerCertificate=true`
- File DLL `mssql-jdbc_auth-12.6.4.x64.dll` đã được đặt sẵn tại thư mục gốc project.

## 3. Lệnh chạy ứng dụng
```powershell
mvn spring-boot:run "-Dspring-boot.run.jvmArguments=-Djava.library.path=."
```

## 4. URL & Tài khoản Demo (Mật khẩu chung: `123456`)
- **URL:** `http://localhost:8080`
- **Admin:** `admin` / `123456` (vào `/admin`, thấy menu `Trang quản trị` và CRUD `Users`, `Category`)
- **Seller:** `seller1` / `123456` (vào `/seller/home`)
- **User:** `24110061` / `123456` (vào `/home`, không truy cập được `/admin`)

---

## 5. Chức năng Chat Hỗ Trợ Khách Hàng với WebSocket & Spring Boot

### 5.1. Cơ chế hoạt động của WebSocket
- **WebSocket** (RFC 6455) là giao thức truyền thông **hai chiều toàn phần (Full-Duplex)** trên một kết nối TCP duy nhất, giữ kết nối mở liên tục giữa Client (trình duyệt) và Server.
- **Quá trình thiết lập kết nối (Handshake):**
  1. Client gửi yêu cầu HTTP `GET /ws-chat` kèm header `Upgrade: websocket` và `Connection: Upgrade`.
  2. Server phản hồi mã **`101 Switching Protocols`** để nâng cấp kết nối từ HTTP sang WebSocket.
  3. Sau khi nâng cấp, hai bên trao đổi dữ liệu trực tiếp qua các khung dữ liệu (frames) với độ trễ rất thấp, không cần gửi lại HTTP header như Polling hay Long-Polling.
- **STOMP & SockJS trong Spring Boot:**
  - **SockJS** (`/ws-chat`): Đóng vai trò lớp dự phòng (fallback sang HTTP streaming/long-polling) nếu trình duyệt hoặc mạng chặn WebSocket thuần.
  - **STOMP** (Simple Text Oriented Messaging Protocol): Giao thức tầng ứng dụng chạy trên WebSocket, cung cấp mô hình **Publish / Subscribe** theo từng đích đến (`/app/...`, `/topic/...`).

### 5.2. Kiến trúc triển khai trong OnlineShop
```
Khách hàng (/chat)                          Spring Boot Server                        Admin (/admin/chat)
       |                                            |                                          |
       |--- 1. Kết nối SockJS + STOMP (/ws-chat) -->|                                          |
       |--- 2. Subscribe /topic/room/{roomId} ----->|                                          |
       |                                            |<-- Subscribe /topic/support/rooms -------|
       |--- 3. SEND /app/chat.send/{roomId} ------->|                                          |
       |                                            |--- Broadcast /topic/room/{roomId} ------>|
       |                                            |--- Broadcast /topic/support/rooms ------>|
       |<-- 4. Nhận phản hồi real-time -------------|<-- SEND /app/chat.send/{roomId} --------|
```

- **Các thành phần đã tích hợp:**
  - `pom.xml`: Thêm `spring-boot-starter-websocket`.
  - `WebSocketConfig_24110061`: Kích hoạt `@EnableWebSocketMessageBroker`, đăng ký endpoint `/ws-chat` (SockJS) và message broker `/topic`, `/queue`, prefix `/app`.
  - `ChatMessage_24110061` & `ChatRoomSummary_24110061`: Model tin nhắn và thông tin phòng chat.
  - `ChatService_24110061`: Lưu trữ lịch sử hội thoại theo từng `roomId` và đếm tin chưa đọc.
  - `ChatController_24110061`: Xử lý `@MessageMapping("/chat.send/{roomId}")`, `@MessageMapping("/chat.join/{roomId}")` và các API `/api/chat/rooms`, `/api/chat/history/{roomId}`.
  - Giao diện Khách hàng: `/chat` (`views/chat/support.jsp`) + nút nổi **Hỗ trợ** trên tất cả trang người dùng.
  - Giao diện Nhân viên/Admin: `/admin/chat` (`views/admin/chat.jsp`) trong Admin Panel.

### 5.3. Cách kiểm thử (Demo 2 tab trình duyệt)
1. **Tab 1 (Khách hàng):** Mở `http://localhost:8080/chat` (hoặc đăng nhập `24110061` / `123456` rồi bấm **Hỗ trợ trực tuyến**) và gửi tin nhắn.
2. **Tab 2 (Admin/Nhân viên hỗ trợ):** Mở cửa sổ ẩn danh, đăng nhập `admin` / `123456` → vào menu **Hỗ trợ Khách hàng (Chat)** (`/admin/chat`), chọn phòng của khách hàng vừa nhắn và phản hồi trực tiếp theo thời gian thực.
