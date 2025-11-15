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





