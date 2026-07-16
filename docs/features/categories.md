# Feature Specification - Categories

Version: 1.0

---

# Purpose

Kategori sistemi, ilanların düzenli şekilde sınıflandırılmasını sağlar.

Kullanıcılar kategori yapısını kullanarak istedikleri ürünlere daha hızlı ulaşabilir.

Kategori yapısı gelecekte genişletilebilir olacak şekilde tasarlanmalıdır.

---

# Goals

* İlanları kategorilere ayırmak
* Aramayı kolaylaştırmak
* Filtreleme işlemlerini desteklemek
* SEO dostu kategori yapısı oluşturmak

---

# User Stories

### Guest

* Kategorileri görüntüleyebilirim.
* Bir kategoriye girerek ilgili ilanları görebilirim.

### Registered User

* İlan oluştururken kategori seçebilirim.
* Kategoriye göre filtreleme yapabilirim.

---

# Category Structure

Kategori sistemi hiyerarşik yapıyı desteklemelidir.

Örnek

Elektronik

* Telefon
* Tablet
* Bilgisayar
* Akıllı Saat

Oyun

* Konsol
* Oyun
* Aksesuar

Otomotiv

* Otomobil
* Motosiklet
* Yedek Parça

Ev Yaşam

* Mobilya
* Beyaz Eşya
* Dekorasyon

Moda

* Kadın
* Erkek
* Çocuk

Spor

* Fitness
* Bisiklet
* Kamp

Koleksiyon

* Kart
* Antika
* Figür

Diğer

---

# Category Rules

* Her ilan yalnızca bir kategoriye ait olabilir.
* Alt kategori seçimi zorunludur (varsa).
* Pasif kategoriler kullanıcıya gösterilmez.
* Kategoriler sıralama numarasına göre listelenir.

---

# Category Card

Kategori kartında aşağıdaki bilgiler bulunmalıdır.

* İkon
* Kategori Adı
* Toplam İlan Sayısı

Kart tıklandığında ilgili kategori sayfası açılmalıdır.

---

# Navigation

Kategori sayfasına aşağıdaki alanlardan erişilebilir.

* Navbar
* Ana Sayfa
* Arama Filtreleri
* İlan Oluşturma Formu

---

# Category Page

Kategori sayfasında aşağıdaki alanlar bulunmalıdır.

* Kategori Başlığı
* Açıklama (isteğe bağlı)
* Alt Kategoriler
* Filtreler
* İlan Listesi
* Sayfalama

---

# Empty State

Bir kategoride ilan bulunmuyorsa kullanıcıya aşağıdaki mesaj gösterilir.

Başlık

"Bu kategoride henüz ilan bulunmuyor."

Buton

"Tüm İlanlara Dön"

---

# Business Rules

* Silinen kategoriler görüntülenmez.
* Pasif kategoriler yeni ilan oluştururken seçilemez.
* Kategori değiştirildiğinde ilan güncellenir.
* Kategori silinmeden önce bağlı ilanlar taşınmalı veya kategori pasif hale getirilmelidir.

Detaylı iş kuralları PRODUCT_RULES.md dosyasında tanımlanmıştır.

---

# API Dependencies

GET /categories

GET /listings?category={categoryId}

---

# Validation Rules

* Kategori seçimi zorunludur.
* Geçersiz kategori seçilemez.
* Pasif kategori seçilemez.

---

# UI Requirements

Kategori kartları

* İkon
* Başlık
* İlan Sayısı

Hover durumunda kart hafif yükselmelidir.

Kartlar responsive grid yapısında gösterilmelidir.

---

# Accessibility

* Tüm kategori kartları klavye ile erişilebilir olmalıdır.
* İkonlar açıklayıcı metinlerle desteklenmelidir.

---

# Performance

* Kategoriler önbelleğe alınabilir.
* Gereksiz tekrar istekleri önlenmelidir.
* Kategori listesi hızlı yüklenmelidir.

---

# Acceptance Criteria

Bu özellik tamamlanmış sayılır eğer;

* Kategoriler listelenebiliyorsa.
* Kategori detay sayfası açılabiliyorsa.
* Kategori filtresi çalışıyorsa.
* İlan oluştururken kategori seçilebiliyorsa.
* Responsive görünüm eksiksiz çalışıyorsa.

---

# Future Improvements

* Çok seviyeli kategori yapısı
* Popüler kategoriler
* Trend kategoriler
* Kategori bazlı öneriler
* Kategori banner görselleri
* Kategori istatistikleri
