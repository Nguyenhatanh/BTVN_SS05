CREATE DATABASE Them_du_lieu_quan_he;
USE Them_du_lieu_quan_he;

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

CREATE TABLE Sach (
    MaSach INT AUTO_INCREMENT PRIMARY KEY,
    TenSach VARCHAR(200) NOT NULL,
    NamXuatBan INT,
    MaTacGia INT,
    FOREIGN KEY (MaTacGia) REFERENCES TacGia(MaTacGia)
);

SELECT * FROM Sach

INSERT INTO Sach (MaSach, TenSach, NamXuatBan, MaTacGia) VALUES
(1, 'Cho tôi xin một vé đi tuổi thơ', 2008, 1),
(2, 'Mắt biếc', 1990, 1),
(3, 'Harry Potter và Hòn đá Phù thủy', 1997, 2),
(4, 'Harry Potter và Phòng chứa Bí mật', 1998, 2),
(5, 'Đắc nhân tâm', 1936, 4);

SELECT * FROM Sach
WHERE NamXuatBan >= 1990
  AND NamXuatBan <= 2000;
  
SELECT * FROM Sach
WHERE TenSach = 'Harry Potter và Hòn đá Phù thủy'
OR TenSach = 'Harry Potter và Phòng chứa Bí mật';
   
SELECT * FROM Sach
WHERE MaTacGia = 1
AND NamXuatBan > 2000;




