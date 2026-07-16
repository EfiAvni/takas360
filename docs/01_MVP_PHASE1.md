# Takas360 - Product Requirements Document (PRD)
Version: 1.0
Phase: MVP
Status: Planning

---

# 1. Product Vision

Takas360, kullanıcıların ürünlerini satmak yerine güvenli ve kolay bir şekilde başka ürünlerle takas edebileceği modern bir web platformudur.

Platformun temel amacı ikinci el ürünlerin değerlendirilmesini kolaylaştırmak, güvenilir takas süreçleri sunmak ve kullanıcılar arasında sürdürülebilir bir ticaret ekosistemi oluşturmaktır.

MVP'nin amacı platformun temel değer önerisini doğrulamak ve ilk kullanıcıların gerçek takas yapabilmesini sağlamaktır.

---

# 2. Goals

Bu faz sonunda kullanıcı;

- Hesap oluşturabilmeli
- Giriş yapabilmeli
- Profil oluşturabilmeli
- İlan yayınlayabilmeli
- İlan arayabilmeli
- Filtreleme yapabilmeli
- Başka bir ilana teklif gönderebilmeli
- Gelen teklifleri yönetebilmeli
- Teklif kabul edildiğinde mesajlaşabilmeli

---

# 3. Out of Scope

Bu fazda aşağıdaki özellikler geliştirilmeyecektir.

- Premium üyelik
- Reklam sistemi
- Ödeme sistemi
- Güvenli ödeme (Escrow)
- e-Devlet doğrulaması
- AI fiyat tahmini
- AI ürün önerileri
- Mobil uygulama
- Çoklu dil desteği
- Kurumsal mağaza hesapları

---

# 4. User Roles

## Guest

- İlanları görüntüleyebilir
- Arama yapabilir
- Filtreleme yapabilir
- Kategori gezebilir

Teklif veremez.

---

## Registered User

- Profil oluşturabilir
- İlan yayınlayabilir
- Teklif gönderebilir
- Teklif kabul/red yapabilir
- Favorilere ekleyebilir
- Mesajlaşabilir

---

# 5. User Journey

Guest

↓

Anasayfa

↓

İlanları İncele

↓

Üye Ol

↓

Profilini Tamamla

↓

İlan Yayınla

↓

Başka İlanlara Teklif Ver

↓

Teklif Kabul Edildi

↓

Mesajlaş

↓

Takas Gerçekleşti

---

# 6. Functional Requirements

## Authentication

- Register
- Login
- Logout
- Forgot Password
- Reset Password

---

## Profile

- Avatar
- İsim
- Kullanıcı adı
- Şehir
- Hakkında
- Katılım tarihi

---

## Listings

Kullanıcı;

- ilan oluşturabilir
- düzenleyebilir
- silebilir
- yayından kaldırabilir

İlan;

- başlık
- açıklama
- kategori
- şehir
- fotoğraflar
- durum
- görüntülenme sayısı

alanlarına sahip olacaktır.

---

## Categories

Örnek kategoriler

Elektronik

Telefon

Bilgisayar

Tablet

Oyun

Konsol

Saat

Otomobil

Motosiklet

Ev

Spor

Moda

Koleksiyon

Diğer

---

## Search

Kullanıcı;

- kelime
- kategori
- şehir

ile arama yapabilir.

---

## Filters

- Şehir
- Kategori
- Durum
- Tarih
- Görüntülenme

---

## Offer System

Her teklif;

- gönderen kullanıcı
- alıcı kullanıcı
- teklif edilen ilan
- teklif edilen kendi ilanı
- mesaj

bilgilerini içerir.

Durumlar

- Pending
- Accepted
- Rejected
- Cancelled

---

## Messaging

Mesajlaşma yalnızca teklif kabul edildiğinde başlar.

---

## Favorites

Kullanıcı ilanları favorilere ekleyebilir.

---

## Notifications

- Yeni teklif
- Teklif kabul edildi
- Teklif reddedildi
- Yeni mesaj
- Favori ilana teklif geldi

---

# 7. Non Functional Requirements

- Responsive
- SEO Friendly
- Accessibility
- Fast Loading
- Modern UI
- Mobile First
- Clean Architecture
- Type Safety

---

# 8. Success Criteria

MVP başarılı sayılır eğer;

- Kullanıcı kayıt olabilir.
- Giriş yapabilir.
- İlan oluşturabilir.
- İlan düzenleyebilir.
- Başka ilana teklif gönderebilir.
- Teklif kabul edebilir.
- Mesajlaşabilir.

---

# 9. Development Order

## Sprint 1

Project Setup

Design System

Homepage

Navbar

Footer

Hero

Categories

Featured Listings

---

## Sprint 2

Authentication

Register

Login

Forgot Password

---

## Sprint 3

Profile

Edit Profile

Avatar

---

## Sprint 4

Listings

Create Listing

Listing Detail

Listing Search

Filters

---

## Sprint 5

Offer System

Offer Management

Accept

Reject

Cancel

---

## Sprint 6

Messaging

Notifications

Favorites

---

# 10. Definition of Done

Bir özellik tamamlanmış sayılmaz;

- Responsive değilse
- TypeScript hatası varsa
- ESLint hatası varsa
- Tekrar eden kod içeriyorsa
- Component mantığına uymuyorsa
- Dokümantasyonu eksikse

Bu şartların tamamı sağlandığında özellik "Done" kabul edilir.