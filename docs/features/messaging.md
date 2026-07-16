# Feature Specification - Messaging

Version: 1.0

---

# Purpose

Messaging sistemi, takas teklifi kabul edilen iki kullanıcının güvenli şekilde iletişim kurmasını sağlar.

Mesajlaşma yalnızca başarılı bir teklif süreci sonrasında başlatılır.

Platform içerisinde gerçekleşen tüm iletişim ilgili teklif ile ilişkilidir.

---

# Goals

* Güvenli iletişim sağlamak
* Kullanıcıların iletişim bilgilerini paylaşmadan konuşabilmesini sağlamak
* Takas sürecini platform içerisinde yönetmek
* Gelecekte dosya paylaşımı gibi özelliklere uygun altyapı hazırlamak

---

# User Stories

### Registered User

* Kabul edilen tekliflerim için sohbet başlatabilirim.
* Mesaj gönderebilirim.
* Gelen mesajları okuyabilirim.
* Sohbet geçmişini görüntüleyebilirim.

---

# Conversation Rules

Bir sohbet yalnızca;

Accepted Offer

↓

sonrasında oluşturulur.

Her Accepted Offer için yalnızca bir Conversation bulunabilir.

---

# Conversation Participants

Bir sohbet yalnızca iki kullanıcı içerir.

* Offer Owner
* Listing Owner

Üçüncü kişiler hiçbir şekilde erişemez.

---

# Conversation List

Kullanıcı aşağıdaki bilgileri görebilir.

* Karşı taraf
* Profil Fotoğrafı
* Son Mesaj
* Son Mesaj Tarihi
* Okunmamış Mesaj Sayısı
* İlgili İlan

Varsayılan sıralama

En son mesaj atan sohbet en üstte olmalıdır.

---

# Conversation Detail

Sohbet ekranında aşağıdaki bilgiler bulunmalıdır.

Üst Bilgi

* İlan Başlığı
* Teklif Durumu
* Karşı Taraf

Mesaj Alanı

* Mesajlar
* Tarih Ayırıcıları
* Okundu Bilgisi

Alt Alan

* Mesaj Kutusu
* Gönder Butonu

---

# Message Rules

Mesaj

Minimum

1 karakter

Maksimum

5000 karakter

Boş mesaj gönderilemez.

HTML kabul edilmez.

JavaScript kabul edilmez.

---

# Read Status

Her mesaj aşağıdaki durumlardan birine sahip olur.

Sent

↓

Delivered (Future)

↓

Read

MVP kapsamında

Sent

Read

durumları yeterlidir.

---

# Read Receipts

Mesaj görüntülendiğinde

IsRead = true

olarak işaretlenmelidir.

Okunma zamanı saklanmalıdır.

---

# Unread Counter

Her sohbet için okunmamış mesaj sayısı tutulmalıdır.

Mesaj açıldığında sayaç sıfırlanmalıdır.

---

# Conversation Search

Kullanıcı sohbetlerinde arama yapabilir.

Arama aşağıdaki alanlarda çalışmalıdır.

* Kullanıcı Adı
* İlan Başlığı

---

# Notifications

Yeni mesaj gönderildiğinde

↓

Alıcıya bildirim oluşturulur.

Uygulama açık ise

↓

Gerçek zamanlı bildirim gönderilir.

---

# Business Rules

* Sohbet yalnızca Accepted Offer sonrasında oluşur.
* Sohbete yalnızca iki kullanıcı erişebilir.
* Silinen kullanıcı yeni mesaj gönderemez.
* Askıya alınan kullanıcı yeni mesaj gönderemez.
* Offer silinse bile sohbet geçmişi korunur.

Detaylı iş kuralları PRODUCT_RULES.md dosyasında tanımlanmıştır.

---

# Message Ordering

Mesajlar

CreatedAt

alanına göre sıralanmalıdır.

Eski

↓

Yeni

---

# Empty State

Henüz sohbet yoksa

"Henüz bir sohbetiniz bulunmuyor."

mesajı gösterilmelidir.

---

# Error States

Conversation Not Found

Message Too Long

Unauthorized

Server Error

Tüm hata mesajları kullanıcı dostu olmalıdır.

---

# API Dependencies

GET /conversations

GET /conversations/{id}

GET /conversations/{id}/messages

POST /conversations/{id}/messages

SignalR Hub

Realtime Message

Typing Indicator (Future)

---

# UI Requirements

Conversation List

* Avatar
* Kullanıcı Adı
* Son Mesaj
* Saat
* Okunmamış Rozeti

Message Bubble

Gönderen

Sağ

Alıcı

Sol

Mesaj zamanı her balonda gösterilmelidir.

---

# Responsive

Desktop

İki sütun

* Sohbet Listesi
* Mesaj Alanı

Mobile

Tek sütun

Liste

↓

Mesaj Detayı

---

# Accessibility

* Klavye ile mesaj gönderilebilmelidir.
* Enter ile gönderme desteklenmelidir.
* Shift + Enter yeni satır oluşturmalıdır.
* Ekran okuyucular yeni mesajları algılayabilmelidir.

---

# Security

Kullanıcı yalnızca kendi sohbetlerini görüntüleyebilir.

ConversationId tahmin edilse bile erişim reddedilmelidir.

Mesaj içerikleri XSS filtrelerinden geçirilmelidir.

---

# Performance

Mesajlar sayfalanmalıdır.

Eski mesajlar gerektiğinde yüklenmelidir.

Gerçek zamanlı mesajlar SignalR üzerinden iletilmelidir.

---

# Acceptance Criteria

Messaging özelliği tamamlanmış sayılır eğer;

* Accepted Offer sonrasında sohbet oluşuyorsa.
* Kullanıcı mesaj gönderebiliyorsa.
* Kullanıcı mesaj alabiliyorsa.
* Okundu bilgisi güncelleniyorsa.
* Bildirimler çalışıyorsa.
* SignalR ile gerçek zamanlı mesajlaşma çalışıyorsa.
* Responsive görünüm sorunsuzsa.
* Yetkilendirme doğru çalışıyorsa.

---

# Out of Scope

MVP kapsamında bulunmayan özellikler

* Dosya Gönderme
* Sesli Mesaj
* Görüntülü Arama
* Sesli Arama
* Grup Sohbeti
* Emoji Tepkileri
* Mesaj Düzenleme
* Mesaj Silme
* Yazıyor Göstergesi
* Çevrimiçi Durumu

---

# Future Improvements

* Dosya paylaşımı
* Fotoğraf gönderme
* Ses kaydı
* Konum paylaşımı
* Mesaj arama
* Sabitlenen mesajlar
* Yazıyor göstergesi
* Çevrimiçi durumu
* Mesaj silme
* Mesaj düzenleme
* Uçtan uca şifreleme (End-to-End Encryption)

---

# Definition of Done

Messaging özelliği tamamlanmıştır eğer;

* Sohbet oluşturma kuralları uygulanmışsa.
* Yetkilendirme doğru çalışıyorsa.
* Gerçek zamanlı mesajlaşma çalışıyorsa.
* Bildirimler gönderiliyorsa.
* Okunma durumu güncelleniyorsa.
* Performans hedefleri sağlanıyorsa.
* Dokümantasyon güncelse.
* Testler başarılıysa.
