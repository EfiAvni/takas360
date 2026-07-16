# Feature Specification - Profile

Version: 1.0

---

# Purpose

Profile özelliği, kullanıcıların hesap bilgilerini yönetmesini, diğer kullanıcıların profilini görüntülemesini ve platform üzerinde güven oluşturmasını sağlar.

Profil sayfası kullanıcı hakkında temel bilgileri, ilanlarını ve platformdaki geçmişini göstermelidir.

---

# Goals

* Kullanıcı profilini görüntüleyebilmelidir.
* Kullanıcı profilini düzenleyebilmelidir.
* Diğer kullanıcıların profilleri görüntülenebilmelidir.
* Kullanıcının ilanları listelenebilmelidir.
* Güven oluşturan bilgiler gösterilmelidir.

---

# User Stories

### Registered User

* Kendi profilimi görüntüleyebilirim.
* Profil bilgilerimi düzenleyebilirim.
* Profil fotoğrafımı değiştirebilirim.
* Kendi ilanlarımı görebilirim.

### Visitor

* Başka kullanıcıların profilini görüntüleyebilirim.
* Kullanıcının aktif ilanlarını görebilirim.
* Kullanıcının puanını görebilirim.

---

# Profile Information

Profil aşağıdaki bilgileri içermelidir.

* Profil Fotoğrafı
* Ad Soyad
* Kullanıcı Adı
* Şehir
* Hakkında
* Katılım Tarihi
* Ortalama Puan
* Değerlendirme Sayısı
* Aktif İlan Sayısı

---

# Profile Tabs

Profil sayfası aşağıdaki sekmelerden oluşmalıdır.

* Aktif İlanlar
* Tamamlanan Takaslar
* Değerlendirmeler
* Hakkında

---

# Edit Profile

Kullanıcı aşağıdaki alanları düzenleyebilir.

* Ad
* Soyad
* Kullanıcı Adı
* Şehir
* Profil Fotoğrafı
* Hakkında

Aşağıdaki bilgiler kullanıcı tarafından değiştirilemez.

* E-posta
* Katılım Tarihi

Telefon numarası değişikliği sonraki fazlarda desteklenecektir.

---

# Avatar

Kullanıcı profil fotoğrafı yükleyebilir.

Desteklenen formatlar

* JPG
* JPEG
* PNG
* WEBP

Varsayılan avatar bulunmalıdır.

---

# Listings Section

Kullanıcının aktif ilanları kart görünümünde listelenmelidir.

Her kart aşağıdaki bilgileri göstermelidir.

* Kapak Fotoğrafı
* Başlık
* Kategori
* Şehir
* Yayın Tarihi

Kart tıklandığında ilan detay sayfasına yönlendirilmelidir.

---

# Reviews Section

Profilde aşağıdaki bilgiler gösterilmelidir.

* Ortalama Puan
* Toplam Değerlendirme
* Son Yorumlar

Her yorumda

* Değerlendiren Kullanıcı
* Puan
* Yorum
* Tarih

bulunmalıdır.

---

# Privacy Rules

Misafir kullanıcılar yalnızca herkese açık profil bilgilerini görebilir.

Aşağıdaki bilgiler hiçbir zaman gösterilmez.

* E-posta
* Telefon Numarası
* Son Giriş Tarihi

---

# Validation Rules

Ad

* Zorunlu
* Maksimum 50 karakter

Soyad

* Zorunlu
* Maksimum 50 karakter

Kullanıcı Adı

* Benzersiz
* 3–30 karakter
* Boşluk içeremez

Hakkında

* Maksimum 500 karakter

---

# Business Rules

* Kullanıcı yalnızca kendi profilini düzenleyebilir.
* Askıya alınmış kullanıcı profilini güncelleyemez.
* Kullanıcı adı benzersiz olmalıdır.
* Silinen kullanıcı profili görüntülenemez.

Detaylı kurallar için PRODUCT_RULES.md referans alınmalıdır.

---

# UI Requirements

Profil sayfası aşağıdaki bileşenlerden oluşmalıdır.

* Kapak Alanı
* Avatar
* Profil Bilgileri
* Düzenle Butonu
* Sekmeler
* İlan Kartları
* Değerlendirme Kartları

Desktop görünümünde iki sütunlu yapı kullanılmalıdır.

Mobil görünümde tek sütun kullanılmalıdır.

---

# API Dependencies

* GET /users/me
* PUT /users/me
* GET /users/{id}
* GET /users/{id}/reviews
* GET /users/{id}/listings

---

# Error Cases

* Profil bulunamadı
* Kullanıcı adı kullanımda
* Geçersiz profil fotoğrafı
* Yetkisiz işlem

Tüm hata mesajları kullanıcı dostu olmalıdır.

---

# Acceptance Criteria

Bu özellik tamamlanmış sayılır eğer;

* Kullanıcı kendi profilini görüntüleyebiliyorsa.
* Profil bilgilerini güncelleyebiliyorsa.
* Profil fotoğrafı değiştirebiliyorsa.
* Diğer kullanıcıların profilleri görüntülenebiliyorsa.
* Aktif ilanlar listeleniyorsa.
* Değerlendirmeler görüntüleniyorsa.
* Responsive tasarım eksiksiz çalışıyorsa.

---

# Future Improvements

* Rozet Sistemi
* Doğrulanmış Kullanıcı Rozeti
* Sosyal Medya Bağlantıları
* Takip Et Sistemi
* Profil İstatistikleri
* Profil Ziyaretçi Sayısı
* Çevrimiçi Durumu
