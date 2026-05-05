-- Giải pháp 1: Sử dụng liên tiếp các toán tử = kết hợp với logic OR.

select * from Orders
where failure_reason = 'KHACH_HUY'
or failure_reason = 'QUAN_DONG_CUA'
or failure_reason = 'KHONG_CO_TAI_XE'
or failure_reason = 'BOM_HANG';

-- Giải pháp 2: Sử dụng toán tử tập hợp IN (...).

select * from Orders
where failure_reason in ('KHACH_HUY', 'QUAN_DONG_CUA', 'KHONG_CO_TAI_XE', 'BOM_HANG');

-- So sánh ưu nhược điểm
-- 1. code sạch: IN chiếm ưu thế về sự ngắn gọn còn OR thì dễ đọc dành cho người mới học tuy nhiên nó lại rất dài, mất nhiều thời gian để code
-- 2. nhiều giá trị: IN sẽ giúp mình mở rộng dễ dàng còn OR thì sẽ rối vì cần code và lặp lại rất nhiều lần
-- 3. Hiệu năng: SQL tối ưu như nhau nên cả IN và OR gần như tương đương về hiệu năng
-- 4. Độ phổ biến thực tế: IN được dùng nhiều hơn về sự tối ưu và clean code, OR hầu như ít người dùng về dễ gây rối dẫn đến bug không mong muốn

-- Trả lời câu hỏi: Nếu hệ thống mạng chập chờn gửi xuống một mảng rỗng (không có nguyên nhân nào), bạn sẽ dùng logic code Backend chặn như thế nào để câu lệnh SQL không bị lỗi Syntax?

-- Cách xử lý: 
-- Có dữ liệu thì dùng IN
-- Không có dữ liệu thì không dùng IN mà dùng WHERE 1 = 0 , luôn luôn sai và không trả về dòng nào

-- Chốt code:

-- Trường hợp rỗng: 
SELECT *
FROM Orders
WHERE 1 = 0;

-- Trường hợp bình thường:
select * from Orders
where failure_reason in ('KHACH_HUY', 'QUAN_DONG_CUA', 'KHONG_CO_TAI_XE', 'BOM_HANG');

