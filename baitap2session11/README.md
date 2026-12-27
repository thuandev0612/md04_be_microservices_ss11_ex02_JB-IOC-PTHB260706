# Bài 2 Session 11 – Cập nhật giá thuốc và TTL

Cache `medicines` có thời hạn 60 phút. Sau khi cập nhật thành công, `@CacheEvict` xóa key của thuốc vừa sửa. Lần GET tiếp theo đọc giá mới từ PostgreSQL và lưu lại vào Redis.

## Chạy thử

Trên máy đã làm bài 1, chạy `.\start-local.ps1` rồi mở project bằng IntelliJ (JDK 21) và chạy `PharmacyApplication`. Bài 2 dùng cổng 8081, schema PostgreSQL `baitap2` và Redis DB 1. [schema.sql](src/main/resources/schema.sql) tự tạo bảng và thêm hai thuốc mẫu. Nếu dùng máy khác, tạo database `medicine_db`, chạy Redis và chỉnh [application.properties](src/main/resources/application.properties) cho phù hợp.

## Kiểm tra bằng PowerShell

```powershell
$url = 'http://127.0.0.1:8081/api/v1/medicines/1'
Invoke-RestMethod $url
Invoke-RestMethod $url
Invoke-RestMethod $url -Method Put -ContentType 'application/json' -Body '{"price":12000}'
Invoke-RestMethod $url
```

| Bước | Kết quả chạy thử |
| --- | --- |
| 1. GET lần đầu | Có SELECT, giá 10.000 đồng. TTL của `medicines::1` là 3.600 giây. |
| 2. GET lần hai | Không có SELECT, giá vẫn là 10.000 đồng. |
| 3. PUT sửa giá | PostgreSQL lưu 12.000 đồng. Key `medicines::1` bị xóa ngay. |
| 4. GET lại | Có SELECT, giá mới là 12.000 đồng. Redis lưu lại key với TTL 3.600 giây. |

Để kiểm tra trực tiếp, chạy từng dòng và dùng `redis-cli -n 1 TTL medicines::1` sau mỗi bước. Giá trị `-2` ở bước 3 cho biết key đã bị xóa.
