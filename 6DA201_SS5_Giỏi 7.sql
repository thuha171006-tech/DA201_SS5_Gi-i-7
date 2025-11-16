-- Các câu lệnh SQL sẽ được thực thi trên cơ sở dữ liệu 'sakila' có sẵn.
-- Ví dụ, để xem dữ liệu trong bảng payment:
-- SELECT * FROM sakila.payment LIMIT 10;

SELECT 
    customer_id,
    amount,
    payment_date
FROM sakila.payment
WHERE payment_date > '2005-08-01'
  AND amount > 9.00
ORDER BY amount DESC;

SELECT 
    payment_id,
    customer_id,
    staff_id,
    amount
FROM sakila.payment
WHERE amount = 0.00
   OR (staff_id = 1 AND amount > 10.00)
ORDER BY customer_id ASC;

/* 
=== PHÂN TÍCH & NHẬN ĐỊNH ===
1. Khách hàng VIP:
   - Dựa trên kết quả Nhiệm vụ 1, các giao dịch có amount > 9.00 sau 2005-08-01 thường do các khách hàng chi tiêu mạnh, 
     có xu hướng thuê phim nhiều hoặc thuê phim đắt hơn.
   - Việc sắp xếp amount theo thứ tự giảm dần giúp nhà quản lý nhanh chóng nhận diện những khách hàng chi tiêu nhiều nhất,
     hỗ trợ xác định nhóm khách hàng VIP để triển khai ưu đãi hoặc chương trình tri ân.
2. Giao dịch Bất thường:
   - Các giao dịch có amount = 0.00 có thể là: 
       + giao dịch khuyến mãi, 
       + miễn phí, 
       + điều chỉnh thủ công, 
       + hoặc lỗi hệ thống.
   - Quản lý cần kiểm tra vì giao dịch 0.00 có thể gây thất thoát doanh thu nếu không phải chương trình hợp lệ, 
     hoặc là dấu hiệu bất thường trong hoạt động vận hành.
3. Hiệu suất Nhân viên:
   - Nhân viên có staff_id = 1 thực hiện nhiều giao dịch giá trị cao (> 10.00). 
     Đây có thể là dấu hiệu tích cực, cho thấy nhân viên xử lý các giao dịch quan trọng hoặc khách hàng lớn.
   - Tuy nhiên, để kết luận chắc chắn, cần thêm dữ liệu như: tổng số giao dịch của nhân viên này, 
     doanh số theo thời gian, tỷ lệ giao dịch lỗi, số khách hàng phục vụ, và hiệu suất so sánh với nhân viên khác.
*/

