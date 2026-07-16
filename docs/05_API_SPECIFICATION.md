# Takas360 - API Specification

Version: 1.0

> Bu doküman Takas360 MVP Phase 1 REST API sözleşmesini tanımlar.
> Frontend ve Backend ekipleri bu dokümana göre geliştirme yapacaktır.

---

# API Principles

* RESTful
* JSON Only
* UTF-8
* HTTPS Only
* Stateless
* Versioned API

Base URL

```
/api/v1
```

---

# Authentication

Protected endpointler JWT Bearer Token ister.

```
Authorization: Bearer {access_token}
```

Refresh Token ayrı endpoint üzerinden yenilenir.

---

# Standard Response

## Success

```json
{
  "success": true,
  "message": "Operation successful.",
  "data": {}
}
```

## Validation Error

```json
{
  "success": false,
  "message": "Validation failed.",
  "errors": [
    {
      "field": "email",
      "message": "Email is required."
    }
  ]
}
```

## Server Error

```json
{
  "success": false,
  "message": "Unexpected server error."
}
```

---

# Authentication Endpoints

## POST /auth/register

Yeni kullanıcı oluşturur.

---

## POST /auth/login

Kullanıcı giriş yapar.

Response

* Access Token
* Refresh Token

---

## POST /auth/refresh

Yeni Access Token üretir.

---

## POST /auth/logout

Oturumu sonlandırır.

---

## POST /auth/forgot-password

Şifre sıfırlama maili gönderir.

---

## POST /auth/reset-password

Yeni şifre oluşturur.

---

# User Endpoints

## GET /users/me

Aktif kullanıcı bilgileri.

---

## PUT /users/me

Profil güncelleme.

---

## GET /users/{id}

Kullanıcı profili.

---

# Listings

## GET /listings

İlan listesi.

Query Parameters

* page
* pageSize
* search
* category
* city
* condition
* sort

---

## GET /listings/{id}

İlan detayı.

---

## POST /listings

Yeni ilan oluşturur.

---

## PUT /listings/{id}

İlan düzenler.

---

## DELETE /listings/{id}

İlanı pasife alır (Soft Delete).

---

# Listing Images

## POST /listings/{id}/images

Fotoğraf yükler.

---

## DELETE /listings/images/{imageId}

Fotoğraf siler.

---

# Categories

## GET /categories

Kategori listesi.

---

# Cities

## GET /cities

Şehir listesi.

---

# Offers

## GET /offers

Kullanıcının teklifleri.

---

## POST /offers

Yeni teklif gönderir.

---

## GET /offers/{id}

Teklif detayı.

---

## PUT /offers/{id}/accept

Teklif kabul edilir.

---

## PUT /offers/{id}/reject

Teklif reddedilir.

---

## PUT /offers/{id}/cancel

Teklif iptal edilir.

---

# Conversations

## GET /conversations

Sohbet listesi.

---

## GET /conversations/{id}

Mesaj geçmişi.

---

# Messages

## GET /conversations/{id}/messages

Mesaj listesi.

---

## POST /conversations/{id}/messages

Yeni mesaj gönderir.

---

# Favorites

## GET /favorites

Favoriler.

---

## POST /favorites/{listingId}

Favoriye ekler.

---

## DELETE /favorites/{listingId}

Favoriden çıkarır.

---

# Notifications

## GET /notifications

Bildirim listesi.

---

## PUT /notifications/{id}/read

Okundu işaretle.

---

## PUT /notifications/read-all

Tümünü okundu yap.

---

# Reviews

## POST /reviews

Değerlendirme oluştur.

---

## GET /users/{id}/reviews

Kullanıcı yorumları.

---

# Reports

## POST /reports

Şikayet oluştur.

---

# Pagination

Liste endpointleri aşağıdaki yapıyı döndürmelidir.

```json
{
  "success": true,
  "data": [],
  "pagination": {
    "page": 1,
    "pageSize": 20,
    "totalItems": 153,
    "totalPages": 8
  }
}
```

---

# HTTP Status Codes

200 OK

201 Created

204 No Content

400 Bad Request

401 Unauthorized

403 Forbidden

404 Not Found

409 Conflict

422 Validation Error

500 Internal Server Error

---

# Validation Rules

* Tüm inputlar doğrulanmalıdır.
* Boş string kabul edilmez.
* Maksimum uzunluklar backend tarafından kontrol edilir.
* Dosya tipi kontrol edilir.
* Dosya boyutu kontrol edilir.

---

# Versioning

Tüm endpointler versiyonlanmalıdır.

```
/api/v1
```

Gelecekte

```
/api/v2
```

şeklinde genişletilebilir.

---

# Future APIs

MVP dışında planlanan endpointler:

* Admin
* Premium
* Escrow
* AI Price Estimation
* AI Recommendations
* Search Suggestions
* Analytics

Bu endpointler Phase 1 kapsamında geliştirilmeyecektir.
