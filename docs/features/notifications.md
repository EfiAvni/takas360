# Feature Specification - Notifications

Version: 1.0

---

# Purpose

Notification sistemi, kullanıcıları platformda gerçekleşen önemli olaylardan haberdar eder.

Bildirimler kullanıcı deneyimini iyileştirmeli ve önemli işlemlerin kaçırılmasını önlemelidir.

---

# Goals

* Kullanıcıyı önemli olaylardan haberdar etmek
* Gerçek zamanlı bildirim desteği sağlamak
* Okunmamış bildirimleri takip etmek
* Bildirim geçmişini saklamak

---

# User Stories

### Registered User

* Yeni bildirimlerimi görebilirim.
* Bildirimi okundu olarak işaretleyebilirim.
* Tüm bildirimleri okundu yapabilirim.
* Bildirime tıklayarak ilgili sayfaya gidebilirim.

---

# Notification Types

MVP kapsamında aşağıdaki bildirimler desteklenir.

## Offers

* Yeni teklif geldi.
* Teklif kabul edildi.
* Teklif reddedildi.
* Teklif iptal edildi.
* Teklif otomatik iptal edildi.

---

## Messaging

* Yeni mesaj geldi.

---

## Listings

* İlan arşivlendi.
* İlan yayına alındı.
* İlan şikayet edildi. (Bilgilendirme amaçlı)

---

## Favorites

* Favoriye eklenen ilan için yeni teklif geldi.

---

# Notification Structure

Her bildirim aşağıdaki alanlara sahip olmalıdır.

* Id
* Type
* Title
* Content
* RelatedEntityId
* IsRead
* CreatedAt

---

# Notification Center

Bildirim merkezi aşağıdaki alanlardan oluşmalıdır.

* Bildirim Listesi
* Okunmamış Sayısı
* Tümünü Okundu Yap
* Bildirimi Aç

---

# Read Status

Her bildirim aşağıdaki durumlardan birine sahiptir.

Unread

↓

Read

Okunma zamanı kayıt altına alınmalıdır.

---

# Notification Ordering

Bildirimler

CreatedAt

alanına göre sıralanmalıdır.

En yeni bildirim en üstte gösterilmelidir.

---

# Real-Time Notifications

Kullanıcı uygulama içerisindeyken yeni bildirim oluşursa

↓

SignalR üzerinden anlık olarak gösterilmelidir.

Sayfa yenilemeye gerek olmamalıdır.

---

# Badge Counter

Navbar'da okunmamış bildirim sayısı gösterilmelidir.

Yeni bildirim geldiğinde sayaç otomatik güncellenmelidir.

---

# Notification Detail

Bildirim tıklandığında ilgili sayfaya yönlendirme yapılmalıdır.

Örnek

Yeni Teklif

↓

Teklif Detayı

Yeni Mesaj

↓

Mesajlaşma Sayfası

Favori İlana Teklif

↓

İlan Detayı

---

# Empty State

Bildirim bulunmuyorsa

"Henüz bildiriminiz bulunmuyor."

mesajı gösterilmelidir.

---

# Business Rules

* Bildirimler kullanıcı bazlıdır.
* Kullanıcı yalnızca kendi bildirimlerini görebilir.
* Okundu bilgisi geri alınamaz.
* Silme işlemi MVP kapsamında desteklenmez.

Detaylı iş kuralları PRODUCT_RULES.md dosyasında tanımlanmıştır.

---

# API Dependencies

GET /notifications

PUT /notifications/{id}/read

PUT /notifications/read-all

SignalR Notification Hub

---

# UI Requirements

Her bildirim kartında aşağıdaki bilgiler gösterilmelidir.

* İkon
* Başlık
* Açıklama
* Oluşturulma Tarihi
* Okundu Durumu

Okunmamış bildirimler görsel olarak belirgin olmalıdır.

---

# Accessibility

* Bildirim listesi klavye ile kullanılabilir olmalıdır.
* Okunmamış durumu yalnızca renkle belirtilmemelidir.
* Ekran okuyucular yeni bildirimleri algılayabilmelidir.

---

# Security

Kullanıcı yalnızca kendi bildirimlerini görüntüleyebilir.

Yetkilendirme tüm isteklerde doğrulanmalıdır.

---

# Performance

Bildirimler sayfalanmalıdır.

Varsayılan

20 bildirim

Okunmamış sayaçları optimize edilmelidir.

---

# Acceptance Criteria

Notification özelliği tamamlanmış sayılır eğer;

* Bildirimler doğru oluşturuluyorsa.
* Kullanıcı yalnızca kendi bildirimlerini görebiliyorsa.
* Okundu işlemi çalışıyorsa.
* Tümünü okundu yap çalışıyorsa.
* Gerçek zamanlı bildirimler çalışıyorsa.
* Navbar sayacı güncelleniyorsa.
* Responsive görünüm sorunsuzsa.

---

# Out of Scope

MVP kapsamında bulunmayan özellikler

* Push Notification
* E-posta Bildirimleri
* SMS Bildirimleri
* Bildirim Ayarları
* Bildirim Silme
* Sessize Alma

---

# Future Improvements

* Push Notification
* E-posta Bildirimleri
* SMS Bildirimleri
* Bildirim tercihleri
* Bildirim kategorileri
* Bildirim arama
* Bildirim arşivi

---

# Definition of Done

Notification özelliği tamamlanmıştır eğer;

* Tüm bildirim türleri doğru oluşturuluyorsa.
* Okundu sistemi çalışıyorsa.
* SignalR entegrasyonu tamamlanmışsa.
* Yetkilendirme doğruysa.
* Responsive görünüm tamamlanmışsa.
* Testler başarılıysa.
