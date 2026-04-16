CREATE DATABASE session03_sql;
USE session03_sql;

-- PHẦN 1: THIẾT KẾ BẢNG (DDL)

DROP TABLE IF EXISTS san_pham;

CREATE TABLE san_pham (
    ma_sp VARCHAR(10) PRIMARY KEY,      -- Mã sản phẩm
    ten_sp VARCHAR(100) NOT NULL,       -- Tên sản phẩm
    kich_co VARCHAR(5),                 -- Size
    gia DECIMAL(10, 2) NOT NULL CHECK (gia > 0)        -- Giá tiền
														-- Chặn giá âm
);

-- PHẦN 2: NẠP DỮ LIỆU (INSERT)
INSERT INTO san_pham (ma_sp, ten_sp, kich_co, gia) VALUES 
('P01', 'Áo sơ mi trắng', 'L', 250000),
('P02', 'Quần Jean xanh', 'M', 450000),
('P03', 'Áo thun Basic', 'XL', 150000),
('P04', 'Áo hoodie', NULL, 200000); -- Đã sửa giá dương để không lỗi CHECK


-- PHẦN 3: HIỆU CHỈNH (UPDATE)
-- Giảm giá P02 còn 400.000
UPDATE san_pham 
SET gia = 400000 
WHERE ma_sp = 'P02';

-- Tăng giá tất cả lên 10%
UPDATE san_pham 
SET gia = gia * 1.1;


-- PHẦN 4: XỬ LÝ LỖI (DELETE)
-- Xóa sản phẩm P03 ngừng kinh doanh
DELETE FROM san_pham 
WHERE ma_sp = 'P03';

-- PHẦN 5: TRUY VẤN (SELECT)
-- Xem toàn bộ
SELECT * FROM san_pham;

-- In nhãn (Tên và Size)
SELECT ten_sp, kich_co FROM san_pham;

-- Tìm sản phẩm giá cao (> 300k)
SELECT * FROM san_pham WHERE gia > 300000;