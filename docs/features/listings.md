# Feature Specification - Listings

Version: 1.0

---

# Purpose

Listing sistemi Takas360 platformunun merkezidir.

Platformdaki tüm takas işlemleri ilanlar üzerinden gerçekleşir.

Bir kullanıcı ürününü satılık olarak değil, takasa açık olarak yayınlar.

Diğer kullanıcılar bu ilana kendi ilanlarıyla teklif gönderir.

---

# Goals

Listing sistemi;

* güvenilir
* hızlı
* kolay kullanılabilir
* ölçeklenebilir

olmalıdır.

Kullanıcı birkaç dakika içerisinde ilanını oluşturabilmelidir.

---

# User Stories

### Registered User

* Yeni ilan oluşturabilirim.
* İlanımı düzenleyebilirim.
* İlanımı silebilirim.
* İlanımı yayından kaldırabilirim.
* İlanımı tekrar yayınlayabilirim.

### Guest

* İlanları görüntüleyebilirim.
* İlan detaylarını inceleyebilirim.

Teklif veremem.

---

# Listing Lifecycle

Bir ilan aşağıdaki yaşam döngüsüne sahiptir.

Draft

↓

Published

↓

Archived

↓

Deleted (Soft Delete)

Draft durumundaki ilanlar yalnızca ilan sahibi tarafından görülebilir.

Published ilanlar tüm kullanıcılar tarafından görülebilir.

Archived ilanlar yayında değildir ancak kullanıcı tarafından tekrar aktif edilebilir.

Deleted ilanlar sistemden fiziksel olarak silinmez.

---

# Create Listing

Kullanıcı aşağıdaki bilgileri girerek ilan oluşturabilir.

Zorunlu Alanlar

* Başlık
* Açıklama
* Kategori
* Şehir
* Ürün Durumu
* En az 1 fotoğraf

Opsiyonel Alanlar

* Tahmini Değer
* Takas Notu
* Etiketler

---

# Listing Fields

Her ilan aşağıdaki alanlara sahip olmalıdır.

General

* Id
* UserId
* CategoryId
* CityId

Content

* Title
* Description
* Slug

Trade

* EstimatedValue
* TradeNote

Statistics

* ViewCount
* FavoriteCount
* OfferCount

Status

* Draft
* Published
* Archived

Dates

* PublishedAt
* CreatedAt
* UpdatedAt

---

# Title Rules

Minimum

10 karakter

Maksimum

100 karakter

Başlık;

ürünü açık şekilde ifade etmelidir.

Örnek

❌ Telefon

✅ iPhone 15 Pro 256 GB Siyah

---

# Description Rules

Minimum

50 karakter

Maksimum

5000 karakter

Açıklamada önerilen bilgiler

* Ürün durumu
* Kullanım süresi
* Kutu/Fatura bilgisi
* Garanti durumu
* Takas beklentisi

---

# Category

Kategori seçimi zorunludur.

Kategori daha sonra değiştirilebilir.

Pasif kategoriler seçilemez.

---

# City

Şehir seçimi zorunludur.

Liste Türkiye şehirleri ile sınırlıdır.

---

# Condition

Desteklenen ürün durumları

* Sıfır
* Sıfır Gibi
* Az Kullanılmış
* İyi
* Orta
* Yıpranmış

Kullanıcı yalnızca bir seçenek belirleyebilir.

---

# Estimated Value

Opsiyoneldir.

TL cinsinden girilir.

Bu alan yalnızca referans amaçlıdır.

Sistem pazarlık veya ödeme işlemi gerçekleştirmez.

---

# Trade Note

Kullanıcının hangi ürünlerle takas yapmak istediğini açıklayabileceği alandır.

Örnek

"PS5 Digital Edition, iPhone 15 veya MacBook Air M2 ile takas düşünüyorum."

---

# Slug

Her ilan SEO dostu URL üretmelidir.

Örnek

/ilanlar/iphone-15-pro-256gb-siyah

Slug sistem tarafından otomatik oluşturulur.

---

# Business Rules

* Başlıksız ilan oluşturulamaz.
* Fotoğrafsız ilan yayınlanamaz.
* Draft ilan teklif alamaz.
* Archived ilan arama sonuçlarında gösterilmez.
* Silinen ilan tekrar aktif edilemez.
* Aynı kullanıcı sınırsız ilan oluşturabilir (MVP).

Detaylı iş kuralları PRODUCT_RULES.md dosyasında tanımlanmıştır.

# Feature Specification - Listings

## Part 2 - Listing Management

---

# Image Management

Her ilan en az 1, en fazla 10 görsel içerebilir.

Desteklenen formatlar

* JPG
* JPEG
* PNG
* WEBP

Desteklenmeyen formatlar

* GIF
* SVG
* HEIC
* BMP

Maksimum dosya boyutu

10 MB / görsel

Her ilanın yalnızca bir kapak fotoğrafı olabilir.

Kullanıcı;

* Fotoğraf ekleyebilir.
* Fotoğraf silebilir.
* Fotoğrafların sırasını değiştirebilir.
* Kapak fotoğrafını değiştirebilir.

---

# Listing Images

Fotoğraflar yüksek çözünürlükte saklanmalıdır.

Sistem aşağıdaki boyutları oluşturmalıdır.

* Thumbnail
* Medium
* Original

Liste ekranında Thumbnail kullanılmalıdır.

İlan detayında Medium kullanılmalıdır.

Orijinal görsel yalnızca gerektiğinde yüklenmelidir.

---

# Edit Listing

İlan sahibi aşağıdaki alanları düzenleyebilir.

* Başlık
* Açıklama
* Kategori
* Şehir
* Ürün Durumu
* Tahmini Değer
* Takas Notu
* Fotoğraflar

Aşağıdaki alanlar değiştirilemez.

* Id
* Owner
* CreatedAt

---

# Archive Listing

Kullanıcı ilanını yayından kaldırabilir.

Archived durumundaki ilan;

* Aramalarda görünmez.
* Yeni teklif alamaz.
* Favorilerde pasif olarak işaretlenir.

İlan daha sonra tekrar yayınlanabilir.

---

# Delete Listing

Silme işlemi Soft Delete olarak uygulanır.

Silinen ilan;

* Arama sonuçlarında görünmez.
* Teklif alamaz.
* Mesajlaşmaya konu olamaz.
* Geri yüklenemez (MVP).

---

# View Counter

Her ilan görüntülenme sayısını tutmalıdır.

Kurallar

* Aynı kullanıcı kısa süre içinde tekrar sayılmaz.
* İlan sahibi kendi görüntülemesini artırmaz.
* Bot trafiği mümkün olduğunca filtrelenmelidir.

---

# Favorite Counter

Favoriye eklenen her ilanın favori sayısı tutulmalıdır.

Kurallar

* Aynı kullanıcı yalnızca bir kez favorileyebilir.
* Favoriden çıkarıldığında sayaç güncellenir.

---

# Offer Counter

Her ilanda aktif teklif sayısı gösterilir.

Sayaç aşağıdaki durumlarda güncellenir.

* Yeni teklif
* Teklif iptali
* Teklif kabulü
* Teklif reddi

---

# Listing Status

Desteklenen durumlar

Draft

Published

Archived

Deleted

Geçişler

Draft

↓

Published

↓

Archived

↓

Published

↓

Deleted

Deleted son durumdur.

---

# Tags

Kullanıcı isteğe bağlı etiket ekleyebilir.

Örnek

* Apple
* PS5
* Gaming
* Laptop
* Canon

Kurallar

En fazla

10 etiket

Her etiket

Maksimum 30 karakter

---

# SEO

Her ilan aşağıdaki alanlara sahip olmalıdır.

Slug

Meta Title

Meta Description

Open Graph Image

Meta alanları sistem tarafından otomatik oluşturulabilir.

---

# Sharing

Kullanıcı ilanını paylaşabilir.

Desteklenen platformlar

* WhatsApp
* X
* Facebook
* Telegram
* Bağlantıyı Kopyala

---

# Reporting

İlan detayında

"İlanı Şikayet Et"

butonu bulunmalıdır.

Şikayet nedenleri

* Sahte Ürün
* Yanıltıcı Bilgi
* Yasaklı Ürün
* Spam
* Diğer

---

# Business Rules

* Silinen ilan düzenlenemez.
* Archived ilan teklif alamaz.
* Draft ilan herkese açık değildir.
* İlan sahibi kendi ilanını favorileyebilir (MVP).
* İlan sahibi kendi ilanına teklif veremez.

Detaylı iş kuralları PRODUCT_RULES.md dosyasında tanımlanmıştır.

---

# API Dependencies

GET /listings/{id}

POST /listings

PUT /listings/{id}

DELETE /listings/{id}

POST /listings/{id}/images

DELETE /listings/images/{imageId}

POST /favorites/{listingId}

POST /reports

---

# UI Requirements

İlan kartı aşağıdaki bilgileri göstermelidir.

* Kapak Fotoğrafı
* Başlık
* Kategori
* Şehir
* Yayın Tarihi
* Favori Sayısı
* Görüntülenme Sayısı
* Teklif Sayısı

İlan sahibi ise

"Düzenle"

"Arşivle"

"Sil"

aksiyonları görünmelidir.

---

# Accessibility

* Tüm görseller alternatif metin içermelidir.
* Fotoğraf sıralama işlemleri klavye ile yapılabilmelidir.
* Tüm aksiyon butonları erişilebilir olmalıdır.

# Feature Specification - Listings

## Part 3 - Listing Detail Experience

---

# Listing Detail Page

İlan detay sayfası kullanıcıya ürün hakkında eksiksiz bilgi sunmalıdır.

Sayfa aşağıdaki bölümlerden oluşmalıdır.

1. Breadcrumb
2. Görsel Galerisi
3. İlan Bilgileri
4. Takas Bilgileri
5. İlan Sahibinin Bilgileri
6. İşlem Butonları
7. Benzer İlanlar
8. Sayfa Alt Bilgileri

---

# Breadcrumb

Örnek

Ana Sayfa

>

Elektronik

>

Telefon

>

iPhone 15 Pro 256 GB

Her bölüm tıklanabilir olmalıdır.

---

# Image Gallery

Galeri aşağıdaki özellikleri desteklemelidir.

* Kapak Fotoğrafı
* Küçük Önizlemeler (Thumbnail)
* Tam Ekran Görüntüleme
* Sonraki / Önceki Fotoğraf
* Klavye ile gezinme
* Mobil kaydırma desteği

Fotoğraf bulunmuyorsa varsayılan görsel gösterilmelidir.

---

# Listing Information

Gösterilecek bilgiler

* Başlık
* Ürün Durumu
* Kategori
* Şehir
* Yayın Tarihi
* Görüntülenme Sayısı
* Favori Sayısı
* Teklif Sayısı
* Tahmini Değer
* Açıklama
* Takas Notu

---

# Listing Owner

Kullanıcı kartında aşağıdaki bilgiler bulunmalıdır.

* Profil Fotoğrafı
* Ad Soyad
* Kullanıcı Adı
* Şehir
* Ortalama Puan
* Değerlendirme Sayısı
* Platforma Katılım Tarihi

Butonlar

* Profili Görüntüle
* Mesaj Gönder (yalnızca aktif sohbet varsa)
* Takas Teklifi Ver

---

# Swap Actions

Giriş yapılmamış kullanıcı

* Giriş Yap
* Kayıt Ol

Giriş yapan kullanıcı

* Favorilere Ekle
* Takas Teklifi Ver
* Paylaş
* Şikayet Et

İlan sahibi

* Düzenle
* Arşivle
* Sil

---

# Similar Listings

Sistem aynı kategoriye ait benzer ilanları göstermelidir.

Öneri kriterleri

* Aynı kategori
* Aynı alt kategori
* Aynı şehir (öncelikli)
* Benzer başlık

Maksimum

8 ilan

---

# Related Listings

İsteğe bağlı olarak

"Kullanıcıya Ait Diğer İlanlar"

gösterilebilir.

En fazla

6 ilan

---

# Listing Statistics

Gösterilecek sayaçlar

* Görüntülenme
* Favori
* Teklif

Bu bilgiler yalnızca okunabilir olacaktır.

---

# Share Listing

Paylaşım seçenekleri

* WhatsApp
* Telegram
* X
* Facebook
* Bağlantıyı Kopyala

---

# Report Listing

Şikayet ekranında aşağıdaki nedenler bulunmalıdır.

* Sahte Ürün
* Yanlış Kategori
* Yasaklı İçerik
* Spam
* Dolandırıcılık Şüphesi
* Diğer

Açıklama alanı isteğe bağlıdır.

---

# Empty States

Benzer ilan bulunamazsa

"Benzer ilan bulunamadı."

gösterilir.

Kullanıcı ilanı bulunamazsa

"Kullanıcının başka ilanı bulunmuyor."

gösterilir.

---

# Error States

İlan bulunamazsa

404 sayfası gösterilir.

Silinmiş ilan

"Bu ilan artık yayında değildir."

Arşivlenmiş ilan

"Bu ilan yayından kaldırılmıştır."

---

# Business Rules

* Kullanıcı kendi ilanına teklif veremez.
* Draft ilan detay sayfası herkese açık değildir.
* Archived ilan yalnızca sahibi tarafından görüntülenebilir.
* Silinen ilan erişime kapalıdır.
* Pasif kullanıcı ilanı görüntülenebilir ancak teklif verilemez.

---

# Responsive Rules

Desktop

İki sütun

Sol

Galeri

Sağ

İlan Bilgileri

Mobil

Tek sütun

İlk

Galeri

Sonra

Bilgiler

En son

Benzer İlanlar

---

# Accessibility

* Tüm görseller alternatif metin içermelidir.
* Galeri klavye ile kullanılabilir olmalıdır.
* Tüm butonlar erişilebilir olmalıdır.

---

# Performance

* Görseller Lazy Load olmalıdır.
* Thumbnail öncelikli yüklenmelidir.
* Benzer ilanlar ayrı istekle yüklenebilir.
* Sayfa ilk yüklenme süresi minimum tutulmalıdır.

---

# API Dependencies

GET /listings/{id}

GET /users/{id}

GET /users/{id}/listings

GET /listings?category={categoryId}

POST /favorites/{listingId}

POST /offers

POST /reports


# Feature Specification - Listings

## Part 4 - Validation, Permissions & Completion

---

# Validation Matrix

## Title

Required: Yes

Minimum Length: 10

Maximum Length: 100

Trim Spaces: Yes

HTML Allowed: No

---

## Description

Required: Yes

Minimum Length: 50

Maximum Length: 5000

HTML Allowed: No

Markdown: No

---

## Category

Required

Must be Active

Must Exist

---

## City

Required

Must Exist

Turkey Cities Only

---

## Condition

Required

Allowed Values

* New
* Like New
* Lightly Used
* Good
* Fair
* Worn

---

## Estimated Value

Optional

Minimum

0

Maximum

999999999

Currency

TRY

---

## Trade Note

Optional

Maximum

1000 Characters

---

## Images

Minimum

1

Maximum

10

Allowed Types

* JPG
* JPEG
* PNG
* WEBP

Maximum File Size

10 MB

---

# Permission Matrix

## Guest

Can

* View Published Listings
* Search Listings
* Browse Categories

Cannot

* Create Listing
* Edit Listing
* Delete Listing
* Favorite Listing
* Send Offer

---

## Registered User

Can

* Create Listing
* Edit Own Listing
* Archive Own Listing
* Publish Own Listing
* Favorite Listings
* Send Offers

Cannot

* Edit Another User's Listing
* Delete Another User's Listing
* View Draft Listings of Others

---

## Listing Owner

Can

* Publish Listing
* Archive Listing
* Edit Listing
* Delete Listing
* View Statistics

Cannot

* Send Offer to Own Listing

---

## Administrator (Future)

Can

* Hide Listing
* Restore Listing
* Remove Listing
* Review Reports
* Moderate Content

---

# Edge Cases

## Listing Has No Images

Listing cannot be published.

---

## Deleted User

Listings remain visible until moderation action.

Profile link shows

"User unavailable"

---

## Archived Listing

Visible only to owner.

No new offers allowed.

---

## Pending Offers

If listing is archived

Pending offers become Cancelled.

Users receive notification.

---

## Accepted Offer

Listing status remains Published during MVP.

Future versions may automatically mark listings as "In Swap Process".

---

## Deleted Listing

Cannot receive

* Views
* Favorites
* Offers

---

## Invalid Category

Listing cannot be created.

---

## Invalid City

Listing cannot be created.

---

## Upload Failure

Uploaded files must be rolled back.

Partial uploads are not allowed.

---

# Audit

Every important action should be recorded.

Examples

Listing Created

Listing Updated

Listing Published

Listing Archived

Listing Deleted

Image Uploaded

Image Deleted

Audit logs are not visible to users.

---

# Notifications

Notifications should be generated for

Listing Published

Listing Archived

Offer Received

Listing Reported

Future Premium Events

---

# Analytics

Each listing stores

View Count

Favorite Count

Offer Count

Created Date

Published Date

These values may be used in future recommendation algorithms.

---

# Acceptance Criteria

Listing feature is considered complete when

✓ User can create a listing

✓ User can edit own listing

✓ User can archive own listing

✓ User can publish listing

✓ Images upload correctly

✓ Validation rules work

✓ Search displays listing

✓ Categories work correctly

✓ Statistics update correctly

✓ Responsive layout works

✓ Accessibility requirements are met

✓ Performance targets are achieved

---

# Out of Scope

The following features are NOT part of MVP

Premium Listings

Paid Promotion

Video Upload

360° Images

AI Image Analysis

Automatic Category Detection

Automatic Price Estimation

QR Listing Sharing

Bulk Listing Import

Duplicate Detection

---

# Future Improvements

Users may define

Preferred Swap Items

Preferred Cities

Preferred Categories

AI may recommend

Matching Listings

Similar Listings

Potential Swap Opportunities

Image Quality Analysis

Fraud Detection

Automatic Content Moderation

Smart Recommendation Engine

Recently Viewed Listings

Listing Version History

Scheduled Publishing

Scheduled Archiving

Listing Insights Dashboard

---

# Definition of Done

The Listing feature is complete only if

* All business rules are implemented.
* All validation rules pass.
* Responsive design is complete.
* Accessibility requirements are satisfied.
* API integration is completed.
* Error handling is implemented.
* Performance is acceptable.
* Documentation is updated.
* Unit tests pass.
* Integration tests pass.

If any of these conditions are not met, the feature is NOT considered complete.
