# Feature Specification - Reviews

Version: 1.0

---

# Purpose

Reviews sistemi kullanıcıların tamamlanan takaslardan sonra birbirlerini değerlendirmesini sağlar.

Bu sistem platformdaki güveni artırmayı hedefler.

---

# Goals

* Güven oluşturmak
* Kullanıcı puanı hesaplamak
* Takas deneyimini değerlendirmek

---

# User Stories

* Takas yaptığım kullanıcıyı değerlendirebilirim.
* Aldığım değerlendirmeleri görebilirim.
* Ortalama puanımı görebilirim.

---

# Rating

1

2

3

4

5

Yıldız

---

# Comment

Opsiyonel

Maksimum

1000 karakter

---

# Rules

* Yalnızca Accepted Offer sonrası değerlendirme yapılabilir.
* Aynı teklif için yalnızca bir değerlendirme yapılabilir.
* Kullanıcı kendisini değerlendiremez.
* Değerlendirme düzenlenemez (MVP).
* Değerlendirme silinemez (MVP).

---

# Profile

Profilde

* Ortalama Puan
* Toplam Yorum
* Son Yorumlar

gösterilir.

---

# API

POST /reviews

GET /users/{id}/reviews

---

# Acceptance Criteria

* Değerlendirme oluşturulabiliyor.
* Ortalama puan hesaplanıyor.
* Profilde görüntüleniyor.

---

# Future

* Satıcı Rozeti
* Güven Skoru
* Detaylı Puanlama
* Yanıt Verme
