# Feature Specification - Favorites

Version: 1.0

---

# Purpose

Favorites sistemi kullanıcıların ilgilendikleri ilanları daha sonra tekrar görüntüleyebilmesi için oluşturulmuştur.

Favorilere eklenen ilanlar kullanıcının hesabında saklanır.

---

# Goals

* İlanları favorilere eklemek
* Favoriler listesini yönetmek
* Favori ilanlara hızlı erişim sağlamak
* Kullanıcı deneyimini geliştirmek

---

# User Stories

### Registered User

* Bir ilanı favorilere ekleyebilirim.
* Favorilerimden kaldırabilirim.
* Favorilerimi listeleyebilirim.
* Favorilerimden ilan detayına gidebilirim.

---

# Favorite Rules

Bir kullanıcı

↓

Bir ilanı

↓

Yalnızca

1 kez

favorileyebilir.

---

# Add Favorite

Kullanıcı

Kalp ikonuna bastığında

↓

Favorilere eklenir.

Kalp dolu görünür.

---

# Remove Favorite

Kullanıcı tekrar kalp ikonuna bastığında

↓

Favorilerden kaldırılır.

Kalp boş görünür.

---

# Favorite List

Her favori kartında

* Kapak Fotoğrafı
* Başlık
* Kategori
* Şehir
* Yayın Tarihi
* Favoriye Eklenme Tarihi

bulunmalıdır.

---

# Favorite Counter

İlanın favori sayısı

otomatik güncellenmelidir.

---

# Empty State

Hiç favori yoksa

"Henüz favori ilanınız bulunmuyor."

gösterilmelidir.

Buton

↓

İlanları Keşfet

---

# Archived Listings

Favori ilan

Archived olursa

↓

Favoriler listesinde

"Yayında Değil"

etiketi gösterilir.

---

# Deleted Listings

Silinen ilanlar

otomatik olarak

favorilerden kaldırılır.

---

# Search

Favoriler içerisinde

Başlık

Kategori

ile arama yapılabilir.

---

# Sorting

Sıralama

* En Yeni
* En Eski
* Başlığa Göre

---

# Business Rules

* Misafir kullanıcı favori oluşturamaz.
* Aynı ilan iki kez favorilenemez.
* Silinen ilan favorilerde tutulmaz.
* Kullanıcı yalnızca kendi favorilerini görebilir.

---

# API Dependencies

GET /favorites

POST /favorites/{listingId}

DELETE /favorites/{listingId}

---

# UI Requirements

Kart

* Fotoğraf
* Başlık
* Şehir
* Favori Tarihi

Aksiyonlar

* Favoriden Çıkar
* İlanı Aç

---

# Accessibility

Kalp butonu

klavye ile kullanılabilir olmalıdır.

Durum

yalnızca renkle ifade edilmemelidir.

---

# Security

Kullanıcı yalnızca

kendi favorilerini görebilir.

---

# Performance

Favoriler

sayfalanmalıdır.

Varsayılan

20 kayıt

---

# Acceptance Criteria

Tamamlanmış sayılır eğer

* Favoriye ekleme çalışıyorsa
* Favoriden çıkarma çalışıyorsa
* Sayaç güncelleniyorsa
* Liste doğru görüntüleniyorsa
* Responsive çalışıyorsa

---

# Future Improvements

* Favori Klasörleri
* Koleksiyonlar
* Favori Paylaşımı
* Favori Hatırlatma
* Fiyat / Durum Takibi
* Benzer İlan Önerileri

---

# Definition of Done

* Favori sistemi çalışıyor.
* Yetkilendirme doğru.
* Responsive tamam.
* Testler başarılı.
