CREATE DATABASE RikkeiClinicDB;
USE RikkeiClinicDB;

-- PHẦN 1: KHỞI TẠO CẤU TRÚC BẢNG 

-- 1. Bảng Bệnh nhân (Patients)
CREATE TABLE Patients (
    patient_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) UNIQUE NOT NULL,
    date_of_birth DATE
);

-- 2. Bảng Nhân sự / Bác sĩ (Employees)
CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    position VARCHAR(50) NOT NULL,
    salary DECIMAL(18,2) NOT NULL
);

-- 3. Bảng Khoa (Departments)
CREATE TABLE Departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL
);

-- 4. Bảng Giường bệnh (Beds)
CREATE TABLE Beds (
    bed_id INT PRIMARY KEY,
    dept_id INT NOT NULL,
    patient_id INT DEFAULT NULL, -- NULL nghĩa là giường trống
    FOREIGN KEY (dept_id) REFERENCES Departments(dept_id),
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id)
);

-- 5. Bảng Lịch khám (Appointments)
CREATE TABLE Appointments (
    appointment_id INT PRIMARY KEY,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    appointment_date DATETIME NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'Pending', -- 'Pending', 'Completed', 'Cancelled'
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Employees(employee_id)
);

-- 6. Bảng Kho Vật tư Y tế (Inventory)
CREATE TABLE Inventory (
    item_id INT PRIMARY KEY,
    item_name VARCHAR(100) NOT NULL,
    stock_quantity INT NOT NULL DEFAULT 0
);

-- 7. Bảng Kho Thuốc (Medicines)
CREATE TABLE Medicines (
    medicine_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    price DECIMAL(18,2) NOT NULL,
    stock INT NOT NULL DEFAULT 0
);

-- 8. Bảng Công nợ Bệnh nhân (Patient_Invoices)
CREATE TABLE Patient_Invoices (
    patient_id INT PRIMARY KEY,
    total_due DECIMAL(18,2) NOT NULL DEFAULT 0,
    last_updated DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id)
);

-- 9. Bảng Sản phẩm (Products)
CREATE TABLE Products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    price DECIMAL(18,2) NOT NULL,
    stock INT NOT NULL DEFAULT 0
);

-- 10. Bảng Dịch vụ khám (Services) 
CREATE TABLE Services (
    service_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    price DECIMAL(18,2) NOT NULL
);

-- 11. Bảng Ví điện tử (Wallets) 
CREATE TABLE Wallets (
    patient_id INT PRIMARY KEY,
    balance DECIMAL(18,2) NOT NULL DEFAULT 0,
    status VARCHAR(20) NOT NULL DEFAULT 'Active', -- 'Active', 'Inactive'
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id)
);

-- 12. Bảng Lịch sử sử dụng dịch vụ (Service_Usages) 
CREATE TABLE Service_Usages (
    usage_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT NOT NULL,
    service_id INT NOT NULL,
    actual_price DECIMAL(18,2) DEFAULT 0,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (service_id) REFERENCES Services(service_id)
);

-- PHẦN 2: CHÈN DỮ LIỆU MẪU (TEST CASES)
-- Chèn Bệnh nhân
INSERT INTO Patients (patient_id, full_name, phone, date_of_birth) VALUES
(1, 'Nguyen Van An', '0901111222', '1990-05-15'),
(2, 'Tran Thi Binh', '0912222333', '1985-08-20'),
(3, 'Le Hoang Cuong', '0923333444', '2000-12-01');

-- Chèn Nhân sự 
INSERT INTO Employees (employee_id, full_name, position, salary) VALUES
(101, 'Dr. Hoang Minh', 'Doctor', 20000.00),
(102, 'Dr. Lan Anh', 'Doctor', 25000.00),
(103, 'Nurse Thu Ha', 'Nurse', 12000.00);

-- Chèn Khoa
INSERT INTO Departments (dept_id, dept_name) VALUES
(1, 'Khoa Ngoai'),
(2, 'Khoa Noi'),
(3, 'Khoa ICU');

-- Chèn Giường bệnh
INSERT INTO Beds (bed_id, dept_id, patient_id) VALUES
(101, 1, 1),    -- Bệnh nhân 1 đang nằm giường 101 Khoa Ngoại
(201, 2, NULL), -- Giường 201 Khoa Nội đang trống
(301, 3, 2);    -- Bệnh nhân 2 đang nằm ICU

-- Chèn Lịch khám 
INSERT INTO Appointments (appointment_id, patient_id, doctor_id, appointment_date, status) VALUES
(104, 1, 101, '2026-06-10 08:30:00', 'Pending'),
(105, 2, 102, '2026-05-01 09:00:00', 'Completed'),
(106, 3, 101, '2026-05-02 10:00:00', 'Cancelled');

-- Chèn Vật tư 
INSERT INTO Inventory (item_id, item_name, stock_quantity) VALUES
(10, 'Khau trang y te N95', 1000),
(11, 'Gang tay vo trung', 500),
(12, 'Dung dich sat khuan', 200);

-- Chèn Thuốc
INSERT INTO Medicines (medicine_id, name, price, stock) VALUES
(1, 'Amoxicillin 500mg', 15000, 100),  -- Tồn kho nhiều
(2, 'Panadol Extra', 5000, 5);         -- Tồn kho ít

-- Chèn Công nợ Bệnh nhân
INSERT INTO Patient_Invoices (patient_id, total_due) VALUES
(1, 1500000.00), -- Đã sửa: Nợ 1.5tr để test bài Giải phóng giường bệnh
(2, 0),
(3, 0);

-- Chèn Sản phẩm E-commerce 
INSERT INTO Products (name, price, stock) VALUES
('May do huyet ap Omron', 850000.00, 20),
('May do duong huyet', 450000.00, 15);

-- Chèn Dịch vụ
INSERT INTO Services (service_id, name, price) VALUES
(1, 'Sieu am o bung', 200000.00),
(2, 'Xet nghiem mau', 150000.00),
(3, 'Chup X-Quang', 250000.00);

-- Chèn Ví điện tử
INSERT INTO Wallets (patient_id, balance, status) VALUES
(1, 500000.00, 'Active'),    -- Test Case 1: Đủ tiền thanh toán
(2, 50000.00, 'Active'),     -- Test Case 3: Cháy ví (Chỉ có 50k, không đủ khám 200k)
(3, 1000000.00, 'Inactive'); -- Test Case 2: Nhiều tiền nhưng thẻ bị khóa


-- Phần A: Phân tích & Đề xuất đa giải pháp 
-- Định nghĩa I/O
-- INPUT:
-- p_patient_id : Mã bệnh nhân
-- p_phone      : Số điện thoại

-- OUTPUT:
-- p_total_due  : Tổng nợ của bệnh nhân
-- p_message    : Thông báo trạng thái

-- IN  : nhận dữ liệu tra cứu từ Frontend
-- OUT : trả kết quả và trạng thái xử lý


-- Đề xuất 2 giải pháp

-- GIẢI PHÁP 1:
-- Dùng IF / ELSEIF để kiểm tra:
--     + Nếu có ID -> tìm theo ID
--     + Nếu có Phone -> tìm theo Phone
--     + Nếu có cả 2 -> ưu tiên ID hoặc kết hợp cả 2

-- GIẢI PHÁP 2:
-- Dùng WHERE linh hoạt:
-- WHERE
--      (patient_id = p_patient_id OR p_patient_id IS NULL)
--  AND (phone = p_phone OR p_phone IS NULL)

-- SO SÁNH ƯU / NHƯỢC ĐIỂM
-- GIẢI PHÁP 1:
-- ƯU ĐIỂM:
--     + Dễ đọc
--     + Dễ debug
--     + Kiểm soát logic rõ ràng
-- NHƯỢC ĐIỂM:
--     + Code dài hơn
--     + Nhiều nhánh IF

-- GIẢI PHÁP 2:
-- ƯU ĐIỂM:
--     + Code ngắn gọn
--     + Query linh hoạt
-- NHƯỢC ĐIỂM:
--     + Khó đọc hơn
--     + Dễ viết sai logic điều kiện

-- Chọn GIẢI PHÁP 1 vì:
--  + Phù hợp xử lý nghiệp vụ nhiều điều kiện
--  + Dễ bảo trì và mở rộng


-- Phần B: Thiết kế & Triển khai 
-- Thiết kế luồng: Gạch đầu dòng tuần tự các bước xử lý của giải pháp đã chọn.


-- BƯỚC 1:
-- Kiểm tra nếu ID và Phone đều NULL
--  -> báo lỗi và dừng xử lý

-- BƯỚC 2:
-- Nếu có ID:
--  -> tìm bệnh nhân theo ID

-- BƯỚC 3:
-- Nếu không có ID nhưng có Phone:
--  -> tìm bệnh nhân theo Phone

-- BƯỚC 4:
-- Nếu không tìm thấy:
--  -> trả nợ = 0 và thông báo lỗi

-- BƯỚC 5:
-- Nếu tìm thấy:
--  -> trả tổng nợ và thông báo thành công

-- Triển khai Code: Viết Procedure GetPatientDebt hoàn chỉnh.
DROP PROCEDURE IF EXISTS GetPatientDebt;

DELIMITER //

CREATE PROCEDURE GetPatientDebt(
    IN p_patient_id INT,
    IN p_phone VARCHAR(15),
    OUT p_total_due DECIMAL(18,2),
    OUT p_message VARCHAR(100)
)
BEGIN

    DECLARE v_patient_id INT;

    -- KIỂM TRA NULL CẢ 2 INPUT
    IF p_patient_id IS NULL AND p_phone IS NULL THEN

        SET p_total_due = 0;
        SET p_message = 'Lỗi: Phải nhập ID hoặc số điện thoại';

    ELSE

        -- TÌM THEO ID
        IF p_patient_id IS NOT NULL THEN

            SELECT patient_id
            INTO v_patient_id
            FROM Patients
            WHERE patient_id = p_patient_id
            LIMIT 1;

        -- TÌM THEO PHONE
        ELSE

            SELECT patient_id
            INTO v_patient_id
            FROM Patients
            WHERE phone = p_phone
            LIMIT 1;

        END IF;

        -- KHÔNG TÌM THẤY
        IF v_patient_id IS NULL THEN

            SET p_total_due = 0;
            SET p_message = 'Không tìm thấy bệnh nhân';

        ELSE

            -- LẤY TỔNG NỢ
            SELECT total_due
            INTO p_total_due
            FROM Patient_Invoices
            WHERE patient_id = v_patient_id;

            SET p_message = 'Tra cứu thành công';

        END IF;

    END IF;

END //

DELIMITER ;

-- Nghiệm thu: Viết 4 lệnh CALL ứng với: (1) Chỉ truyền ID, (2) Chỉ truyền Phone, (3) Truyền NULL cả 2, (4) Truyền dữ liệu không tồn tại.
-- TEST 1: CHỈ TRUYỀN ID
CALL GetPatientDebt(
    1,
    NULL,
    @total_due,
    @message
);

SELECT @total_due, @message;

-- TEST 2: CHỈ TRUYỀN PHONE
CALL GetPatientDebt(
    NULL,
    '0912222333',
    @total_due,
    @message
);

SELECT @total_due, @message;

-- TEST 3: NULL CẢ 2
CALL GetPatientDebt(
    NULL,
    NULL,
    @total_due,
    @message
);

SELECT @total_due, @message;

-- TEST 4: DỮ LIỆU KHÔNG TỒN TẠI
CALL GetPatientDebt(
    999,
    NULL,
    @total_due,
    @message
);

SELECT @total_due, @message;


