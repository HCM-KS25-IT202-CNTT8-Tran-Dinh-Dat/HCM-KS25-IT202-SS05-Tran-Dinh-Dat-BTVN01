SELECT restaurant_name, address, rating
FROM Restaurants
WHERE (district = 'Quận 1' OR district = 'Quận 3') AND rating > 4.0;

/*
Nguyên nhân cốt lõi của việc câu lệnh SQL lấy sai dữ liệu nằm ở quy tắc ưu tiên toán tử trong SQL, 
cụ thể là toán tử AND luôn được xử lý trước OR.Trong câu lệnh WHERE district = 'Quận 1' OR district = 'Quận 3' AND rating > 4.0,
hệ quản trị cơ sở dữ liệu không hiểu theo thứ tự viết từ trái sang phải, 
mà sẽ tự động nhóm lại thành district = 'Quận 1' OR (district = 'Quận 3' AND rating > 4.0). 
Điều này dẫn đến việc điều kiện rating > 4.0 chỉ áp dụng cho các nhà hàng ở Quận 3, 
còn các nhà hàng ở Quận 1 thì không bị ràng buộc bởi điều kiện đánh giá. 
Kết quả là tất cả nhà hàng ở Quận 1, kể cả những nhà hàng có rating thấp, 
vẫn xuất hiện trong danh sách, gây sai lệch so với yêu cầu ban đầu.
*/