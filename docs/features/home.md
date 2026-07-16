# Feature Specification - Home Page

Version: 1.0

---

# Purpose

Home Page, Takas360 platformunun giriş noktasıdır.

Kullanıcılara platformun amacını anlatmalı, ilanları keşfetmelerini sağlamalı ve kullanıcıları kayıt olmaya teşvik etmelidir.

İlk izlenim modern, güvenilir ve profesyonel olmalıdır.

---

# Goals

Ana sayfa aşağıdaki amaçlara hizmet etmelidir.

* Platformu tanıtmak
* İlan aramayı kolaylaştırmak
* Kategorileri göstermek
* Öne çıkan ilanları göstermek
* Yeni kullanıcı kazandırmak
* Güven oluşturmak

---

# User Stories

### Guest

* Platform hakkında bilgi alabilirim.
* İlanları inceleyebilirim.
* Arama yapabilirim.
* Kategorilere göz atabilirim.
* Kayıt olmaya yönlendirilebilirim.

### Registered User

* İlan arayabilirim.
* Son eklenen ilanları görebilirim.
* Kendi hesabıma giriş yapabilirim.
* Yeni ilan oluşturma sayfasına ulaşabilirim.

---

# Page Structure

Ana sayfa aşağıdaki bölümlerden oluşmalıdır.

1. Navbar
2. Hero Section
3. Search Bar
4. Categories
5. Featured Listings
6. Latest Listings
7. How It Works
8. Statistics
9. Call To Action
10. Footer

---

# Navbar

İçerik

* Logo
* Ana Sayfa
* İlanlar
* Kategoriler
* Nasıl Çalışır
* Yardım

Sağ tarafta

* Arama
* Giriş Yap
* Kayıt Ol
* Ücretsiz İlan Ver

Giriş yapan kullanıcılar için

* Bildirimler
* Favoriler
* Profil Menüsü

Navbar sticky olmalıdır.

---

# Hero Section

Başlık

"Kullanmadığın Ürünleri İhtiyacın Olanlarla Takas Et"

Alt açıklama

"Takas360 ile binlerce ilan arasında güvenli şekilde takas yap."

Butonlar

* İlanlara Göz At
* Ücretsiz İlan Ver

Hero alanında modern bir görsel veya illüstrasyon kullanılmalıdır.

---

# Search Bar

Arama alanı

Filtreler

* Anahtar kelime
* Kategori
* Şehir

Arama butonu

---

# Categories

Kategori kartları gösterilir.

Örnek

* Telefon
* Bilgisayar
* Oyun Konsolu
* Otomobil
* Motosiklet
* Ev Eşyaları
* Moda
* Spor
* Koleksiyon

Kategori kartları tıklanabilir olmalıdır.

---

# Featured Listings

Sistem tarafından öne çıkarılan ilanlar gösterilir.

Kartta

* Kapak fotoğrafı
* Başlık
* Şehir
* Kategori
* Kullanıcı adı
* Yayın tarihi

bulunmalıdır.

---

# Latest Listings

Son eklenen ilanlar listelenmelidir.

Kart yapısı Featured Listings ile aynı olmalıdır.

---

# How It Works

3 adımda sistem anlatılır.

1.

İlanını Oluştur

2.

Teklif Al veya Gönder

3.

Güvenle Takasını Tamamla

Her adım ikon ile desteklenmelidir.

---

# Statistics

Örnek istatistikler

* Toplam Kullanıcı
* Toplam İlan
* Başarılı Takas
* Aktif Kategori

Bu alan MVP'de örnek veriler kullanabilir.

---

# Call To Action

Başlık

"Takas Yapmaya Hemen Başla"

Buton

"Ücretsiz Hesap Oluştur"

---

# Footer

İçerik

* Logo
* Hakkımızda
* Yardım Merkezi
* Gizlilik Politikası
* Kullanım Koşulları
* İletişim

Sosyal medya ikonları

Telif bilgisi

---

# Responsive Requirements

Desktop

Tablet

Mobile

Tüm bölümler sorunsuz çalışmalıdır.

Mobilde

* Hamburger Menü
* Tek sütun düzeni
* Optimize edilmiş kart yapısı

kullanılmalıdır.

---

# Accessibility

* Semantic HTML kullanılmalıdır.
* Tüm butonlar klavye ile erişilebilir olmalıdır.
* Görseller alternatif metin içermelidir.

---

# Performance

* Hero görseli optimize edilmelidir.
* Lazy Loading kullanılmalıdır.
* Lighthouse Performance skoru yüksek hedeflenmelidir.

---

# API Dependencies

Bu sayfa aşağıdaki API'leri kullanacaktır.

* GET /categories
* GET /listings?featured=true
* GET /listings/latest

MVP geliştirme aşamasında fake data kullanılabilir.

---

# Acceptance Criteria

Bu özellik tamamlanmış sayılır eğer;

* Ana sayfadaki tüm bölümler eksiksiz görüntüleniyorsa.
* Responsive tasarım çalışıyorsa.
* Arama alanı çalışmaya hazır durumdaysa.
* Kategori kartları görüntüleniyorsa.
* Öne çıkan ve son eklenen ilanlar listeleniyorsa.
* CTA ve Footer eksiksizse.
* Sayfa modern, hızlı ve kullanıcı dostu görünüyorsa.

---

# Future Improvements

* Popüler kategoriler
* Yapay zekâ destekli öneriler
* Kampanya bannerları
* Blog içerikleri
* Dinamik istatistikler
* Konuma göre önerilen ilanlar
