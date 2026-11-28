--- 1. Yazarlar Tablosu
CREATE TABLE Yazarlar (
    YazarID INT PRIMARY KEY IDENTITY(1,1),
    Ad NVARCHAR(50),
    Soyad NVARCHAR(50)
);
GO

--- 2. Kitaplar Tablosu
CREATE TABLE Kitaplar (
    KitapID INT PRIMARY KEY IDENTITY(1,1),
    KitapAd NVARCHAR(100),
    YayinYili INT,
    YazarID INT,
    FOREIGN KEY (YazarID) REFERENCES Yazarlar(YazarID) 
);
GO

--- 3. Üyeler Tablosu
CREATE TABLE Uyeler (
    UyeID INT PRIMARY KEY IDENTITY(1,1),
    Ad NVARCHAR(50),
    Soyad NVARCHAR(50),
    Eposta NVARCHAR(100),
    KayitTarihi DATETIME DEFAULT GETDATE() 
);
GO

--- 4. Ödünç Ýþlemleri Tablosu
CREATE TABLE OduncIslemleri (
    IslemID INT PRIMARY KEY IDENTITY(1,1),
    KitapID INT,
    UyeID INT,
    VerilisTarihi DATETIME,
    TeslimTarihi DATETIME,
    FOREIGN KEY (KitapID) REFERENCES Kitaplar(KitapID),
    FOREIGN KEY (UyeID) REFERENCES Uyeler(UyeID)
);
GO

--- Yazarlar Veri Giriþi
INSERT INTO Yazarlar (Ad, Soyad) VALUES 
('Orhan', 'Pamuk'), ('Yaþar', 'Kemal'), ('Sabahattin', 'Ali'), ('Elif', 'Þafak'), 
('Zülfü', 'Livaneli'), ('Ýskender', 'Pala'), ('Peyami', 'Safa'), ('Ahmet', 'Hamdi Tanpýnar'), 
('Oðuz', 'Atay'), ('Halide', 'Edib Adývar');

--- Kitaplar Veri Giriþi
INSERT INTO Kitaplar (KitapAd, YayinYili, YazarID) VALUES 
('Kara Kitap', 1990, 1), ('Ýnce Memed', 1955, 2), ('Kürk Mantolu Madonna', 1943, 3), 
('Aþk', 2009, 4), ('Serenad', 2011, 5), ('Od', 2011, 6), ('Dokuzuncu Hariciye Koðuþu', 1930, 7), 
('Saatleri Ayarlama Enstitüsü', 1961, 8), ('Tutunamayanlar', 1971, 9), ('Sinekli Bakkal', 1936, 10);

--- Üyeler Veri Giriþi
INSERT INTO Uyeler (Ad, Soyad, Eposta) VALUES 
('Ahmet', 'Yýlmaz', 'ahmet@mail.com'), ('Ayþe', 'Demir', 'ayse@mail.com'), 
('Mehmet', 'Kaya', 'mehmet@mail.com'), ('Fatma', 'Çelik', 'fatma@mail.com'), 
('Can', 'Öztürk', 'can@mail.com'), ('Ece', 'Aydýn', 'ece@mail.com'), 
('Murat', 'Arslan', 'murat@mail.com'), ('Selin', 'Yýldýz', 'selin@mail.com'), 
('Deniz', 'Bulut', 'deniz@mail.com'), ('Umut', 'Güneþ', 'umut@mail.com');

--- Ödünç Ýþlemleri Veri Giriþi
INSERT INTO OduncIslemleri (KitapID, UyeID, VerilisTarihi, TeslimTarihi) VALUES 
(1, 1, '2023-10-01', '2023-10-15'), (2, 2, '2023-10-05', '2023-10-20'), 
(3, 3, '2023-10-10', NULL), (4, 4, '2023-10-12', '2023-10-25'), 
(5, 5, '2023-11-01', NULL), (6, 6, '2023-11-05', '2023-11-15'), 
(7, 7, '2023-11-10', '2023-11-20'), (8, 8, '2023-11-12', NULL), 
(9, 9, '2023-11-15', '2023-11-30'), (10, 10, '2023-11-20', NULL);

--- Mevcut yazarlar üzerinden yeni kitaplar ekleyelim, bunlar hiç ödünç alýnmamýþ kitaplar.
INSERT INTO Kitaplar (KitapAd, YayinYili, YazarID) VALUES 
('Beyaz Kale', 1985, 1), 
('Yýlaný Öldürseler', 1976, 2), 
('Ýçimizdeki Þeytan', 1940, 3),
('On Dakika Otuz Sekiz Saniye', 2019, 4),
('Leyla''nýn Evi', 2006, 5);

--- 1970 yýlýndan sonra basýlan kitaplarý listeler.
SELECT * FROM Kitaplar WHERE YayinYili > 1970;

--- Kitap adýný ve yazarýnýn tam adýný birleþtirerek getirir.
SELECT K.KitapAd, Y.Ad, Y.Soyad 
FROM Kitaplar K
INNER JOIN Yazarlar Y ON K.YazarID = Y.YazarID;

--- Her yazarýn sistemde kaç adet kitabý olduðunu gösterir.
SELECT YazarID, COUNT(*) AS KitapSayisi 
FROM Kitaplar 
GROUP BY YazarID;

--- Hiç ödünç alýnmamýþ kitaplarý bulur.
SELECT KitapAd FROM Kitaplar 
WHERE KitapID NOT IN (SELECT KitapID FROM OduncIslemleri);

--- E-postasý hatalý olan bir üyeyi günceller ve teslim tarihi çok eski bir kaydý siler.
UPDATE Uyeler SET Eposta = 'yeni.ahmet@mail.com' WHERE UyeID = 1;
DELETE FROM OduncIslemleri WHERE IslemID = 10;

--- Üye isimlerini düzenleyerek listeler.
SELECT 
    UPPER(Ad) AS BuyukAd, 
    LEFT(Soyad, 1) AS SoyadBasharf,
    CONCAT(Ad, ' ', Soyad) AS TamAd 
FROM Uyeler;

--- Kitaplarýn kaç gündür ödünçte olduðunu hesaplar.
SELECT 
    KitapID, 
    VerilisTarihi, 
    DATEDIFF(day, VerilisTarihi, GETDATE()) AS GecenGunSayisi 
FROM OduncIslemleri 
WHERE TeslimTarihi IS NULL;

--- Kitaplarýn ortalama basým yýlýný ve toplam sayýsýný bulur.
SELECT 
    AVG(YayinYili) AS OrtalamaYil, 
    COUNT(KitapID) AS ToplamKitap,
    SUM(KitapID) AS KimlikToplami 
FROM Kitaplar;

--- Store procedure: Manuel kod yazmak yerine tek bir komutla yeni bir kitap eklemeyi saðlar.
CREATE PROCEDURE KitapEkle
    @Ad NVARCHAR(100),
    @Yil INT,
    @YazarID INT
AS
BEGIN
    INSERT INTO Kitaplar (KitapAd, YayinYili, YazarID)
    VALUES (@Ad, @Yil, @YazarID);
END;
GO
-- Kullanýmý:
-- EXEC KitapEkle 'Nutuk', 1927, 1;

--- Trigger: Bir üye silindiðinde, o üyeye ait tüm ödünç alma geçmiþini de otomatik oalrak silen bir güvenlik mekanizmasýdýr.
CREATE TRIGGER UyeSilindigindeGecmisiSil
ON Uyeler
INSTEAD OF DELETE
AS
BEGIN
    DECLARE @SilinecekUyeID INT;
    SELECT @SilinecekUyeID = UyeID FROM deleted;

    -- Önce iliþkili tablodaki (OduncIslemleri) verileri siler
    DELETE FROM OduncIslemleri WHERE UyeID = @SilinecekUyeID;
    
    -- Sonra asýl tabloyu (Uyeler) temizler
    DELETE FROM Uyeler WHERE UyeID = @SilinecekUyeID;
END;
GO

--- Index: Kitap isimlerine göre yapýlan aramalarýn (örneðin binlerce kitap arasýnda) çok daha hýzlý sonuçlanmasýný saðlar.
CREATE INDEX IX_KitapAd ON Kitaplar(KitapAd);
GO