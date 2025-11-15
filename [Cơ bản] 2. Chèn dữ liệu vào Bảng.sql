CREATE DATABASE Quanlythuvien;
USE Quanlythuvien;

CREATE TABLE TacGia(
Matacgia INT PRIMARY KEY,
Tentacgia VARCHAR(100) NOT NULL,
Quoctich VARCHAR (50)
);

INSERT INTO TacGia (Matacgia, Tentacgia, Quoctich) VALUES
(1, 'Nguyễn Nhật Ánh', 'Việt Nam'),
(2, 'J.K. Rowling', 'Anh'),
(3, 'Haruki Murakami', 'Nhật Bản'),
(4, 'Dale Carnegie', 'Mỹ');

SELECT * FROM TacGia
WHERE QuocTich = 'Việt Nam';



CREATE TABLE Docgia(
Madocgia INT PRIMARY KEY,
Tendocgia VARCHAR(100) NOT NULL,
Diachi VARCHAR(255),
SDT VARCHAR(15) UNIQUE
);

INSERT INTO Docgia (Madocgia, Tendocgia, Diachi, SDT) VALUES
(1, 'Nguyễn Văn A', '123 Đường ABC, Hà Nội', '0901234567'),
(2, 'Trần Thị B', '456 Đường XYZ, TP.HCM', '0912345678'),
(3, 'Lê Văn C', '789 Đường LMN, Đà Nẵng', '0923456789'),
(4, 'Phạm Thị D', '101 Đường QRS, Hà Nội', '0934567890'),
(5, 'Hoàng Văn E', '202 Đường UVW, Cần Thơ', '0945678901');

SELECT * FROM DocGia
WHERE DiaChi = 'Hà Nội';

SELECT Tendocgia, SDT FROM Docgia;








