2. Core - Nhận diện vấn đề
	1. Tương ứng với một row trong bảng, cột account_id giúp tìm đúng 1 dòng
	2. - Khách hàng (customer_id + customer_name)
		C01 (An) lặp lại ở A101 và A102.
		C03 (Chi) lặp lại ở A104 và A105.
	- Chi nhánh (branch_id + branch_name)
		B01 (Hà Nội) lặp lại ở A101, A102 và A103.
		B02 (Đà Nẵng) lặp lại ở A104 và A105.
	- Loại tài khoản (account_type)
		Thanh toán lặp lại ở A101, A103 và A104.
		Tiết kiệm lặp lại ở A102 và A105.
	3. An đổi tên cần sửa ở dòng account_id = A101 và A102
	Nếu sửa trên 1 dòng thì sẽ xảy ra cùng một mã khách hàng nhưng tồn tại 2 tên khác nhau, gây sai lệch dữ lieu khi truy vấn
	4. Có thể ghi nhận chi nhánh B03 ở bảng chứa thông tin chi nhánh tạo thêm vì nếu thêm ngay tại bảng w15_input.account_export có các trường đều không cho phép NULL
	5. Nếu xóa A103 ngoài thông tin tài khoản bảng còn mất thông tin khách hàng của Bình

3. Core - Thiết kế lại dữ liệu
- Danh mục chi nhánh
|branch_id|branch_name|
|B01|Hà Nội|
|B02|Đà Nẵng|
Grain: Mỗi dòng đại diện cho một chi nhánh ngân hàng.
Khóa chính / Khóa ngoại: PK là branch_id, không có FK.
Lý do nằm cùng bảng & minh họa: branch_name phụ thuộc hoàn toàn vào branch_id. Khi mở chi nhánh mới B03 chưa có khách hàng, chỉ cần thêm 1 dòng vào branches mà không phải tạo khách hàng hay tài khoản giả.

- Thông tin khách hàng
|customer_id|customer_name|
|C01|An|
|C02|Bình|
|C03|Chi|
Grain: Mỗi dòng đại diện cho một khách hàng.
Khóa chính / Khóa ngoại: PK là customer_id. Không có FK.
Lý do nằm cùng bảng & minh họa: customer_name phụ thuộc vào customer_id. Khi An (C01) đổi tên, chỉ cần sửa đúng 1 dòng ở customers thay vì sửa cả A101 và A102, tránh lệch tên giữa các tài khoản. Tương tự, khi Bình (C02) đóng tài khoản A103, hồ sơ khách hàng vẫn còn nguyên trong customers.

- Thông tin tài khoản
|account_id|account_type|customer_id|branch_id|
|A101|Thanh toán|C01|B01|
|A102|Tiết kiệm|C01|B01|
|A103|Thanh toán|C02|B01|
|A104|Thanh toán|C03|B02|
|A105|Tiết kiệm|C03|B02|
Grain: Mỗi dòng đại diện cho một tài khoản của khách hàng mở tại một chi nhánh.
Khóa chính / Khóa ngoại: PK là account_id. FK customer_id tham chiếu customers(customer_id); FK branch_id tham chiếu branches(branch_id).
Lý do nằm cùng bảng & minh họa: Khi xóa tài khoản của Bình mà không làm mất C02 ở customers.

