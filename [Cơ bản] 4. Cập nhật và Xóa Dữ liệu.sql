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

DELETE FROM TacGia
WHERE Matacgia = 3;




SELECT * FROM DocGia
WHERE DiaChi = 'Hà Nội';

SELECT Tendocgia, SDT FROM Docgia;

UPDATE Docgia
SET Diachi = '200 Đường XYZ, TP. Thủ Đức'
WHERE Madocgia = 2;













