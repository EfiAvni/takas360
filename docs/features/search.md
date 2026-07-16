# Feature Specification - Search

Version: 1.0

---

# Purpose

Search özelliği, kullanıcıların istedikleri takas ilanlarını hızlı ve kolay şekilde bulmasını sağlar.

Arama sistemi platformun en sık kullanılacak özelliklerinden biridir ve hızlı, doğru ve kullanıcı dostu çalışmalıdır.

---

# Goals

* Anahtar kelime ile ilan arama
* Kategoriye göre filtreleme
* Şehre göre filtreleme
* Çoklu filtre desteği
* Sıralama seçenekleri
* Hızlı sonuç gösterimi

---

# User Stories

### Guest

* İlanları arayabilirim.
* Kategorilere göre filtreleme yapabilirim.
* Şehir seçebilirim.
* Sonuçları sıralayabilirim.

### Registered User

* Arama yapabilirim.
* Filtreleri birlikte kullanabilirim.
* Sonuçları favorilere ekleyebilirim.
* İlan detayına gidebilirim.

---

# Search Input

Arama kutusu aşağıdaki alanları desteklemelidir.

* Başlık
* Açıklama

Arama büyük/küçük harf duyarsız olmalıdır.

Örnek

iphone

IPHONE

iPhone

aynı sonucu döndürmelidir.

---

# Filters

Kullanıcı aşağıdaki filtreleri kullanabilir.

Kategori

Şehir

Ürün Durumu

* Sıfır
* Az Kullanılmış
* İyi
* Orta

Yayın Tarihi

* Bugün
* Son 7 Gün
* Son 30 Gün

---

# Sorting

Sonuçlar aşağıdaki seçeneklere göre sıralanabilir.

* En Yeni
* En Eski
* En Çok Görüntülenen
* En Çok Favorilenen

Varsayılan sıralama

En Yeni

---

# Search Results

Her sonuç kartında aşağıdaki bilgiler bulunmalıdır.

* Kapak Fotoğrafı
* Başlık
* Kategori
* Şehir
* Yayın Tarihi
* Kullanıcı Adı
* Favori Butonu

Kart tıklandığında ilan detay sayfası açılmalıdır.

---

# Empty State

Hiç sonuç bulunamazsa kullanıcıya aşağıdaki bilgiler gösterilmelidir.

Başlık

"Sonuç Bulunamadı"

Açıklama

"Arama kriterlerinize uygun ilan bulunamadı."

Buton

"Tüm İlanları Gör"

---

# Loading State

Arama sırasında

* Skeleton kartlar
  veya
* Loading göstergesi

kullanılmalıdır.

---

# Search Rules

* Draft ilanlar gösterilmez.
* Archived ilanlar gösterilmez.
* Silinen ilanlar gösterilmez.
* Pasif kullanıcı ilanları gösterilmez.

---

# Performance Requirements

* Sonuçlar sayfalanmalıdır.
* Arama sorguları optimize edilmelidir.
* Gereksiz istekler önlenmelidir.
* Büyük veri kümelerinde performans korunmalıdır.

---

# Pagination

Varsayılan

20 ilan

Kullanıcı sayfa değiştirebilmelidir.

---

# API Dependencies

GET /listings

Query Parameters

* page
* pageSize
* search
* category
* city
* condition
* sort

---

# Error Cases

* Geçersiz filtre
* Sunucu hatası
* Sonuç bulunamadı

Hata mesajları kullanıcı dostu olmalıdır.

---

# UI Requirements

Arama alanı

Filtre Paneli

Sonuç Sayısı

Sıralama Menüsü

İlan Kartları

Sayfalama

Mobil görünümde filtreler açılır/kapanır panel olarak gösterilmelidir.

---

# Accessibility

* Klavye ile kullanılabilir olmalıdır.
* Filtreler ekran okuyucular tarafından okunabilir olmalıdır.
* Form alanları etiketlenmelidir.

---

# Acceptance Criteria

Bu özellik tamamlanmış sayılır eğer;

* Anahtar kelime ile arama yapılabiliyorsa.
* Kategori filtresi çalışıyorsa.
* Şehir filtresi çalışıyorsa.
* Sıralama seçenekleri çalışıyorsa.
* Sonuçlar doğru listeleniyorsa.
* Boş sonuç ekranı gösteriliyorsa.
* Sayfalama çalışıyorsa.
* Responsive tasarım eksiksiz çalışıyorsa.

---

# Future Improvements

* Anlık arama önerileri (Autocomplete)
* Son aramalar
* Popüler aramalar
* Yapay zekâ destekli arama
* Yazım hatası düzeltme önerileri
* Kaydedilmiş arama filtreleri
* Konuma göre yakın ilanlar
