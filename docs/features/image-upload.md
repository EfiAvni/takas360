# Feature Specification - Image Upload

Version: 1.0

---

# Purpose

İlanlara güvenli ve optimize edilmiş görsel yükleme imkânı sağlar.

---

# Limits

Minimum

1

Maximum

10

---

# Formats

* JPG
* JPEG
* PNG
* WEBP

---

# Maximum Size

10 MB

---

# Features

* Çoklu yükleme
* Drag & Drop
* Kapak fotoğrafı seçme
* Sıralama
* Silme
* Önizleme

---

# Image Processing

Sistem aşağıdaki versiyonları oluşturmalıdır.

* Thumbnail
* Medium
* Original

---

# Validation

* Dosya tipi
* Boyut
* Bozuk dosya kontrolü

---

# Security

* Zararlı dosya kontrolü
* MIME Type doğrulaması
* Rastgele dosya adı oluşturma

---

# API

POST /listings/{id}/images

DELETE /listings/images/{imageId}

---

# Acceptance Criteria

* Yükleme çalışıyor.
* Silme çalışıyor.
* Kapak seçilebiliyor.
* Sıralama çalışıyor.
* Responsive tamam.

---

# Future

* HEIC desteği
* AVIF
* AI Kalite Analizi
* Arka Plan Temizleme
* Otomatik Sıkıştırma
