# 📚 Kütüphane Yönetim Sistemi — İlişkisel Veritabanı Tasarımı (MSSQL)

**Kütüphane Yönetim Sistemi**, kitapların, yazarların, üyelerin ve ödünç alma süreçlerinin ilişkisel veritabanı mimarisiyle yönetilmesini sağlayan uçtan uca bir **Microsoft SQL Server (T-SQL)** projesidir[span_4](start_span)[span_4](end_span). Normalizasyon kurallarına uygun tablo tasarımlarının yanı sıra otomasyon ve performans için **Stored Procedure**, **Trigger** ve **Index** yapılarını içerir[span_5](start_span)[span_5](end_span).

---

## 🗂️ Veritabanı Mimarisi ve İlişkiler (ER Diyagramı)

Sistem 4 temel tablo ve aralarındaki **Bire-Çok (1:N)** ilişkiler üzerine kuruludur[span_6](start_span)[span_6](end_span):

* **`Yazarlar` (`YazarID`, `Ad`, `Soyad`):** Yazar bilgilerini tutar[span_7](start_span)[span_7](end_span)[span_8](start_span)[span_8](end_span).
* **`Kitaplar` (`KitapID`, `KitapAd`, `YayinYili`, `YazarID`):** Kitap künyelerini saklar ve `YazarID` yabancı anahtarı (FK) ile `Yazarlar` tablosuna bağlanır[span_9](start_span)[span_9](end_span)[span_10](start_span)[span_10](end_span).
* **`Uyeler` (`UyeID`, `Ad`, `Soyad`, `Eposta`, `KayitTarihi`):** Üye kayıtlarını ve `GETDATE()` ile otomatik atanan kayıt tarihlerini tutar[span_11](start_span)[span_11](end_span)[span_12](start_span)[span_12](end_span).
* **`OduncIslemleri` (`IslemID`, `KitapID`, `UyeID`, `VerilisTarihi`, `TeslimTarihi`):** Kitap ve üye hareketlerini birbirine bağlayan merkez işlem tablosudur[span_13](start_span)[span_13](end_span)[span_14](start_span)[span_14](end_span).

![Veritabanı ER Diyagramı](er_diagram.png)

---

## ⚙️ Öne Çıkan SQL Özellikleri

* **Veri Sorgulama & Analiz:** `INNER JOIN` ile çoklu tablo birleştirme, `GROUP BY` ve `COUNT` ile yazar bazlı kitap dağılımı, alt sorgular (`NOT IN`) ile hiç ödünç alınmamış kitapların tespiti[span_15](start_span)[span_15](end_span)[span_16](start_span)[span_16](end_span).
* **Dahili MSSQL Fonksiyonları:** Metin biçimlendirme (`UPPER`, `LEFT`, `CONCAT`), geciken teslimat gün sayısı hesaplama (`DATEDIFF`, `GETDATE`) ve istatistiksel özetler (`AVG`, `SUM`, `COUNT`)[span_17](start_span)[span_17](end_span)[span_18](start_span)[span_18](end_span).
* **Stored Procedure (`KitapEkle`):** Yeni kitap kayıtlarının standart parametrelerle tek komutta eklenmesini sağlar[span_19](start_span)[span_19](end_span)[span_20](start_span)[span_20](end_span).
* **Trigger (`UyeSilindigindeGecmisiSil`):** `INSTEAD OF DELETE` tetikleyicisi ile bir üye silindiğinde ilişkili ödünç alma geçmişini önce temizleyerek veri bütünlüğünü (Referential Integrity) korur[span_21](start_span)[span_21](end_span)[span_22](start_span)[span_22](end_span).
* **Index (`IX_KitapAd`):** Kitap adlarına göre yapılan arama sorgularını hızlandırmak için tanımlanmıştır[span_23](start_span)[span_23](end_span)[span_24](start_span)[span_24](end_span).

---

## 🛠️ Kullanılan Teknolojiler

* **Veritabanı Yönetim Sistemi:** Microsoft SQL Server (MSSQL)
* **Sorgulama Dili:** T-SQL (Transact-SQL)
* **Geliştirme & Modelleme Aracı:** SQL Server Management Studio (SSMS)

---

## 🚀 Kurulum ve Çalıştırma

1. **SQL Server Management Studio (SSMS)** uygulamasını açın ve yeni bir veritabanı oluşturun (örneğin `CREATE DATABASE KutuphaneDB;`).
2. Repodaki `kutuphane_veritabani.sql` dosyasını SSMS içinde açın[span_25](start_span)[span_25](end_span).
3. `USE KutuphaneDB;` seçiliyken tüm betiği çalıştırarak tabloları, örnek verileri, prosedür ve tetikleyicileri oluşturun[span_26](start_span)[span_26](end_span).

---

## 👩‍💻 Geliştirici

**Ece Acun**
* GitHub: [@eceacun](https://github.com/eceacun)
* E-posta: eceacun05@gmail.com
