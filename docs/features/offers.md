# Feature Specification - Offers

Version: 1.0

---

# Purpose

Offer (Takas Teklifi) sistemi Takas360 platformunun temel özelliğidir.

Kullanıcılar bir ilanı satın almak yerine kendi ilanlarını teklif ederek takas süreci başlatırlar.

Her teklif iki kullanıcı arasında güvenli ve takip edilebilir bir süreç oluşturmalıdır.

Teklif sistemi; ilan, kullanıcı, mesajlaşma ve bildirim modülleriyle entegre çalışmalıdır.

---

# Goals

Offer sistemi;

* Basit olmalıdır.
* Güvenilir olmalıdır.
* Şeffaf olmalıdır.
* Takibi kolay olmalıdır.
* Hatalı kullanımları engellemelidir.

---

# User Stories

### Registered User

* Başka bir kullanıcının ilanına teklif gönderebilirim.
* Gönderdiğim teklifleri görüntüleyebilirim.
* Teklifimi iptal edebilirim.
* Gelen teklifleri görüntüleyebilirim.
* Teklifi kabul edebilirim.
* Teklifi reddedebilirim.

### Listing Owner

* Gelen teklifleri listeleyebilirim.
* Teklif detaylarını inceleyebilirim.
* Kabul veya red kararı verebilirim.

---

# Offer Concept

Bir teklif aşağıdaki dört ana bileşenden oluşur.

1. Teklifi Gönderen Kullanıcı

2. Teklifi Alan Kullanıcı

3. Takas Edilmek İstenen İlan

4. Teklif Olarak Sunulan İlan

Örnek

Ali

↓

PS5 ilanını açtı.

↓

Veli

↓

Kendi iPhone 15 ilanını seçti.

↓

"PS5 ile iPhone 15'i takas etmek istiyorum."

↓

Teklif oluşturuldu.

---

# Offer Creation

Teklif oluşturabilmek için aşağıdaki bilgiler gereklidir.

* Target Listing
* Offered Listing
* Message (Opsiyonel)

---

# Offer Status

Her teklif aşağıdaki durumlardan yalnızca birine sahip olabilir.

Pending

↓

Accepted

Rejected

Cancelled

Status değişimleri kayıt altına alınmalıdır.

---

# Pending

Teklif oluşturulduktan sonra varsayılan durum.

Bu durumda

* Düzenlenemez.
* Karşı taraf beklemektedir.
* İptal edilebilir.

---

# Accepted

İlan sahibi teklifi kabul ettiğinde.

Sistem otomatik olarak

* Bildirim oluşturur.
* Sohbet oluşturur.
* Tarafları bilgilendirir.

---

# Rejected

İlan sahibi teklifi reddeder.

Teklif tekrar aktif hale getirilemez.

---

# Cancelled

Teklif gönderen kullanıcı iptal eder.

İptal edilen teklif tekrar açılamaz.

Yeni teklif oluşturulmalıdır.

---

# Offer Form

Form aşağıdaki alanlardan oluşur.

Teklif Edilecek İlan

Açıklama (Opsiyonel)

Gönder Butonu

---

# Offered Listing Selection

Kullanıcı yalnızca kendi aktif ilanlarından seçim yapabilir.

Taslak ilanlar listelenmez.

Arşivlenmiş ilanlar listelenmez.

Silinmiş ilanlar listelenmez.

---

# Optional Message

Maksimum

1000 karakter

Örnek

"Merhaba, ürününüzle ilgileniyorum. Benim MacBook Air M2 ilanımla takas yapmak ister misiniz?"

---

# Offer Detail

Her teklif aşağıdaki bilgileri göstermelidir.

* Teklif Durumu
* Gönderen Kullanıcı
* Alıcı Kullanıcı
* Hedef İlan
* Teklif Edilen İlan
* Mesaj
* Oluşturulma Tarihi
* Son Güncelleme Tarihi

---

# Business Rules

* Kullanıcı kendi ilanına teklif veremez.
* Draft ilan teklif alamaz.
* Archived ilan teklif alamaz.
* Silinmiş ilan teklif alamaz.
* Kullanıcı yalnızca kendi ilanlarını teklif olarak kullanabilir.
* Aynı ilana aynı ilan ile bekleyen ikinci teklif oluşturulamaz.
* Kabul edilen teklif düzenlenemez.
* Reddedilen teklif yeniden açılamaz.

Detaylı kurallar PRODUCT_RULES.md dosyasında tanımlanmıştır.


# Feature Specification - Offers

## Part 2 - Offer Management

---

# Offer Dashboard

Kullanıcı "Tekliflerim" sayfasından tüm tekliflerini yönetebilir.

Sayfa iki ana sekmeden oluşmalıdır.

* Gelen Teklifler
* Gönderilen Teklifler

Her iki sekmede de filtreleme ve sıralama desteklenmelidir.

---

# Incoming Offers

İlan sahibine gelen teklifler listelenir.

Her kartta aşağıdaki bilgiler bulunmalıdır.

* Teklif Eden Kullanıcı
* Teklif Edilen İlan
* Hedef İlan
* Teklif Durumu
* Oluşturulma Tarihi

Aksiyonlar

* Detayı Gör
* Kabul Et
* Reddet

---

# Outgoing Offers

Kullanıcının gönderdiği teklifler listelenir.

Kart Bilgileri

* Hedef İlan
* Teklif Olarak Gönderilen İlan
* Teklif Durumu
* Oluşturulma Tarihi
* Son Güncelleme Tarihi

Aksiyonlar

* Detayı Gör
* İptal Et (yalnızca Pending)

---

# Offer Detail Page

Teklif detay sayfasında aşağıdaki bilgiler gösterilmelidir.

Genel Bilgiler

* Teklif Numarası
* Durum
* Oluşturulma Tarihi
* Güncellenme Tarihi

Gönderen

* Profil Fotoğrafı
* Kullanıcı Adı
* Şehir
* Ortalama Puan

Alıcı

* Profil Fotoğrafı
* Kullanıcı Adı
* Şehir
* Ortalama Puan

İlan Bilgileri

* Hedef İlan
* Teklif Edilen İlan

Mesaj

* Kullanıcının yazdığı açıklama

---

# Offer Actions

## Accept Offer

Yalnızca ilan sahibi görebilir.

İşlem Sonrası

* Durum Accepted olur.
* Sohbet oluşturulur.
* Bildirim gönderilir.

---

## Reject Offer

Yalnızca ilan sahibi görebilir.

İşlem Sonrası

* Durum Rejected olur.
* Bildirim gönderilir.

---

## Cancel Offer

Yalnızca teklifi gönderen kullanıcı yapabilir.

Sadece Pending teklifler iptal edilebilir.

İşlem Sonrası

* Durum Cancelled olur.
* Bildirim gönderilir.

---

# Filtering

Kullanıcı teklifleri aşağıdaki durumlara göre filtreleyebilir.

* Pending
* Accepted
* Rejected
* Cancelled

---

# Sorting

Sıralama seçenekleri

* En Yeni
* En Eski
* Son Güncellenen

Varsayılan

En Yeni

---

# Search

Teklifler içerisinde aşağıdaki alanlarda arama yapılabilir.

* İlan Başlığı
* Kullanıcı Adı

---

# Pagination

Varsayılan

20 teklif

Sayfalama desteklenmelidir.

---

# Notifications

Yeni teklif oluşturulduğunda

↓

İlan sahibine bildirim gider.

---

Teklif kabul edildiğinde

↓

Teklif sahibine bildirim gider.

---

Teklif reddedildiğinde

↓

Teklif sahibine bildirim gider.

---

Teklif iptal edildiğinde

↓

İlan sahibine bildirim gider.

---

# Offer History

Her teklif aşağıdaki olayları kayıt altına almalıdır.

* Oluşturuldu
* Güncellendi
* Kabul Edildi
* Reddedildi
* İptal Edildi

Bu bilgiler ileride denetim amacıyla kullanılacaktır.

---

# Business Rules

* Pending teklifler kabul veya reddedilebilir.
* Accepted teklifler tekrar değiştirilemez.
* Rejected teklifler tekrar açılmaz.
* Cancelled teklifler tekrar aktif hale getirilemez.
* Aynı teklif üzerinde iki kullanıcı aynı anda işlem yapamaz.
* Durum değişiklikleri atomik olarak gerçekleştirilmelidir.

---

# UI Requirements

Offer kartı aşağıdaki alanları göstermelidir.

* Durum Rozeti
* Kullanıcı Bilgisi
* İlan Önizlemesi
* Tarih
* İşlem Butonları

Durum renkleri

Pending

Sarı

Accepted

Yeşil

Rejected

Kırmızı

Cancelled

Gri

---

# API Dependencies

GET /offers

GET /offers/{id}

POST /offers

PUT /offers/{id}/accept

PUT /offers/{id}/reject

PUT /offers/{id}/cancel

---

# Accessibility

* Tüm butonlar klavye ile erişilebilir olmalıdır.
* Durum rozeti yalnızca renkle ifade edilmemelidir.
* Ekran okuyucular teklif durumunu okuyabilmelidir.


# Feature Specification - Offers

## Part 3 - Offer Workflow & Business Logic

---

# Offer Workflow

Bir teklif aşağıdaki yaşam döngüsüne sahiptir.

Pending

↓

Accepted

↓

Conversation Created

↓

Swap Process

veya

Pending

↓

Rejected

veya

Pending

↓

Cancelled

Teklif yalnızca bir kez sonuçlandırılabilir.

---

# Offer Acceptance

İlan sahibi "Kabul Et" butonuna bastığında sistem aşağıdaki işlemleri atomik olarak gerçekleştirmelidir.

1. Teklif durumu **Accepted** olur.
2. Kabul tarihi kaydedilir.
3. İki kullanıcı arasında bir Conversation oluşturulur.
4. Kabul eden ve teklif sahibi kullanıcıya bildirim gönderilir.
5. Aynı hedef ilana ait diğer **Pending** teklifler **Cancelled** durumuna geçirilir.
6. İptal edilen teklif sahiplerine bilgilendirme bildirimi gönderilir.

Bu işlemler tek bir işlem (transaction) olarak tamamlanmalıdır.

---

# Conversation Creation

Kabul edilen teklif için yalnızca bir adet sohbet oluşturulmalıdır.

Conversation aşağıdaki bilgileri içerir.

* OfferId
* User1
* User2
* CreatedAt
* LastMessageAt

Aynı teklif için ikinci bir sohbet oluşturulamaz.

---

# Other Pending Offers

Bir ilan için aynı anda birden fazla **Pending** teklif bulunabilir.

Ancak;

İlan sahibi bir teklifi kabul ettiğinde

↓

Diğer Pending teklifler otomatik olarak

Cancelled

durumuna geçirilir.

Sebep

"Başka bir teklif kabul edildi."

olarak kaydedilir.

---

# Offer Rejection

Teklif reddedildiğinde

* Durum Rejected olur.
* Sohbet oluşturulmaz.
* Teklif sahibi bilgilendirilir.

Rejected teklifler tekrar Pending yapılamaz.

---

# Offer Cancellation

Teklif sahibi Pending durumundaki teklifini iptal edebilir.

İptal edildiğinde

* Durum Cancelled olur.
* İlan sahibine bildirim gönderilir.

Cancelled teklifler tekrar aktif hale getirilemez.

---

# Listing State Changes

## Listing Archived

İlan arşivlenirse

* Yeni teklif oluşturulamaz.
* Bekleyen teklifler otomatik olarak Cancelled olur.
* Kullanıcılara bildirim gönderilir.

---

## Listing Deleted

İlan silinirse

* Tüm Pending teklifler Cancelled olur.
* Kabul edilmiş tekliflerin sohbet geçmişi korunur.
* İlan artık erişilemez.

---

# Offered Listing Changes

Teklif olarak kullanılan ilan

Archived olursa

↓

Pending teklif otomatik iptal edilir.

---

Teklif olarak kullanılan ilan

Deleted olursa

↓

Pending teklif iptal edilir.

---

# User Suspension

Teklif gönderen kullanıcı askıya alınırsa

↓

Bekleyen teklifleri iptal edilir.

---

İlan sahibi askıya alınırsa

↓

İlanları pasif hale gelir.

↓

Bekleyen teklifler iptal edilir.

---

# Duplicate Offer Protection

Aşağıdaki durum engellenmelidir.

Aynı kullanıcı

↓

Aynı hedef ilana

↓

Aynı ilanı kullanarak

↓

İkinci Pending teklif gönderemez.

Ancak;

İlk teklif Rejected veya Cancelled ise

Yeni teklif oluşturabilir.

---

# Offer Expiration

MVP kapsamında teklifler otomatik süre aşımına uğramaz.

Future Phase

30 gün işlem görmeyen teklifler

Expired

durumuna geçirilebilir.

---

# Notifications

Offer Accepted

↓

Teklif sahibine

"Teklifiniz kabul edildi."

---

Offer Rejected

↓

Teklif sahibine

"Teklifiniz reddedildi."

---

Offer Cancelled

↓

İlgili kullanıcıya

"Teklif iptal edildi."

---

Offer Auto Cancelled

↓

"Başka bir teklif kabul edildi."

---

# Audit Trail

Aşağıdaki olaylar kayıt altına alınmalıdır.

Offer Created

Offer Accepted

Offer Rejected

Offer Cancelled

Conversation Created

Auto Cancelled

Listing Archived

Listing Deleted

Bu kayıtlar kullanıcı tarafından görüntülenmez.

Yalnızca sistem denetimi amacıyla saklanır.

---

# Concurrency

Aynı teklif üzerinde iki farklı işlem aynı anda gerçekleştirilemez.

Örneğin

İki farklı tarayıcıdan aynı anda

"Kabul Et"

işlemi gönderildiğinde

yalnızca ilk başarılı işlem geçerli olmalıdır.

Diğer işlem

Conflict

hatası döndürmelidir.

---

# Business Rules

* Bir teklif yalnızca bir kez kabul edilebilir.
* Kabul edilen teklif tekrar reddedilemez.
* Kabul edilen teklif iptal edilemez.
* Kabul edilen teklif düzenlenemez.
* Sohbet yalnızca Accepted teklif sonrası oluşur.
* Aynı hedef ilan için yalnızca bir teklif Accepted olabilir.
* Tüm durum değişiklikleri transaction içerisinde gerçekleştirilmelidir.


# Feature Specification - Offers

## Part 4 - Validation, Permissions & Completion

---

# Validation Matrix

## Target Listing

Required

Yes

Must Exist

Yes

Status

Published

Owner

Cannot belong to current user

---

## Offered Listing

Required

Yes

Must Exist

Yes

Owner

Must belong to current user

Status

Published

---

## Message

Required

No

Maximum Length

1000 Characters

HTML Allowed

No

Markdown

No

---

# Permission Matrix

## Guest

Can

* View Listings

Cannot

* Send Offer
* Accept Offer
* Reject Offer
* Cancel Offer
* View Offer Dashboard

---

## Registered User

Can

* Send Offer
* View Sent Offers
* Cancel Own Pending Offer

Cannot

* Accept Another User's Offer
* Reject Another User's Offer
* View Another User's Offer Details

---

## Listing Owner

Can

* View Incoming Offers
* Accept Offer
* Reject Offer

Cannot

* Modify Incoming Offer
* Accept Already Processed Offer

---

## Administrator (Future)

Can

* View All Offers
* Moderate Offers
* Investigate Reports
* Restore Invalid States

---

# Offer States

Pending

↓

Accepted

↓

Conversation Started

Pending

↓

Rejected

Pending

↓

Cancelled

No other transitions are allowed.

---

# Edge Cases

## Target Listing Deleted

Pending offer becomes Cancelled.

Notification sent.

---

## Offered Listing Deleted

Pending offer becomes Cancelled.

Notification sent.

---

## Target Listing Archived

Pending offers become Cancelled.

---

## User Deletes Account

Offers remain in database.

User information is anonymized if required by future privacy policies.

---

## Simultaneous Acceptance

Only one request succeeds.

Second request returns

409 Conflict

---

## Invalid Listing

Offer creation fails.

---

## Same Listing

User cannot offer the exact same listing against itself.

---

## Blocked User (Future)

Blocked users cannot exchange offers.

---

# Empty States

No Incoming Offers

"Gelen teklifiniz bulunmuyor."

No Sent Offers

"Gönderdiğiniz teklif bulunmuyor."

No Search Results

"Filtrelere uygun teklif bulunamadı."

---

# Error Messages

Offer Not Found

"This offer does not exist."

Unauthorized

"You do not have permission to perform this action."

Already Processed

"This offer has already been processed."

Listing Not Available

"The listing is no longer available."

Validation Failed

"Please review the entered information."

Server Error

"An unexpected error occurred."

---

# UI Requirements

Offer Dashboard

* Incoming Tab
* Outgoing Tab

Offer Card

* Status Badge
* Listing Preview
* User Preview
* Date
* Actions

Offer Detail

* Timeline
* Listing Comparison
* User Information
* Message
* Actions

---

# Status Badge Colors

Pending

Yellow

Accepted

Green

Rejected

Red

Cancelled

Gray

Status must never be communicated by color alone.

Icons and text are also required.

---

# Performance

Offer list should be paginated.

Offer detail should load independently.

Offer actions should return responses in less than 500 ms under normal conditions.

Repeated API requests should be prevented.

---

# Accessibility

All actions must be keyboard accessible.

Buttons must have accessible labels.

Screen readers must announce the current offer status.

Focus order must remain logical.

---

# Security

Offer IDs must not be guessable.

Authorization must be verified on every request.

Users may only access offers they own or have received.

Input validation must occur on both frontend and backend.

Sensitive information must never be exposed.

---

# Analytics

Track the following events.

Offer Created

Offer Accepted

Offer Rejected

Offer Cancelled

Offer Viewed

Conversation Created

These metrics will support future reporting and recommendation features.

---

# Acceptance Criteria

The Offer feature is considered complete when:

* Users can create valid offers.
* Users can view sent offers.
* Listing owners can view incoming offers.
* Pending offers can be accepted.
* Pending offers can be rejected.
* Pending offers can be cancelled by the sender.
* Accepted offers automatically create a conversation.
* Other pending offers are automatically cancelled.
* Notifications are sent correctly.
* Validation rules are enforced.
* Permission rules are enforced.
* Responsive layout works correctly.
* Accessibility requirements are satisfied.
* API integration is complete.

---

# Out of Scope

The following are not included in MVP.

* Multi-item offers
* Cash difference support
* Counter offers
* Offer expiration
* Escrow
* Shipping integration
* Negotiation history
* Offer templates
* AI-powered matching

---

# Future Improvements

Counter Offer

Partial Cash Support

Multiple Listing Offers

AI Swap Suggestions

Offer Expiration

Automatic Fraud Detection

Trusted Trader Badge

Offer Priority

Calendar Scheduling

Shipping Workflow

Escrow Integration

---

# Definition of Done

The Offer feature is complete only if:

* Business rules are implemented.
* State transitions are protected.
* Authorization is correct.
* Validation passes.
* Notifications are generated.
* Conversations are created automatically.
* Error handling is complete.
* Responsive design is complete.
* Accessibility standards are met.
* Documentation is updated.
* Unit tests pass.
* Integration tests pass.

If any requirement above is missing, the feature is NOT considered complete.
