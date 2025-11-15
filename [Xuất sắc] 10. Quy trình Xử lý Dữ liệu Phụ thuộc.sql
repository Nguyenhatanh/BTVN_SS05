USE them_du_lieu_quan_he;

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
ORDER BY TenDocGia ASC;

SELECT * FROM Sach
ORDER BY NamXuatBan DESC;

CREATE TABLE PhieuMuon (
    MaPhieuMuon INT AUTO_INCREMENT PRIMARY KEY,
    NgayMuon DATE,
    NgayTra DATE NULL,
    MaDocGia INT,
    MaSach INT,
    FOREIGN KEY (MaDocGia) REFERENCES DocGia(MaDocGia),
    FOREIGN KEY (MaSach) REFERENCES Sach(MaSach)
);

ALTER TABLE Sach
ADD COLUMN TrangThai VARCHAR(50);

UPDATE Sach
SET TrangThai = 'Còn hàng'
WHERE NamXuatBan < 2000;

UPDATE Sach
SET TrangThai = 'Mới nhập'
WHERE NamXuatBan >= 2000;

SELECT * FROM Sach

INSERT INTO PhieuMuon (MaDocGia, MaSach, NgayMuon, NgayTra) VALUES
(1, 1, '2024-01-10', '2024-01-25'),
(2, 3, '2024-02-15', NULL),
(1, 2, '2024-03-01', '2024-03-15'),
(3, 4, '2024-03-05', NULL),
(5, 5, '2024-04-20', '2024-05-01');

SELECT * FROM PhieuMuon
WHERE MaDocGia = 1;

SELECT * FROM PhieuMuon
WHERE NgayTra IS NULL;

SELECT * FROM PhieuMuon
WHERE MaDocGia = 1
AND NgayTra IS NULL;

DELETE FROM PhieuMuon
WHERE MaDocGia = 1;

DELETE FROM DocGia
WHERE MaDocGia = 1;









