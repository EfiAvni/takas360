# Backend Architecture

Version: 1.0

> Bu doküman Takas360 backend mimarisini tanımlar.

---

# Purpose

Backend;

* güvenli
* performanslı
* ölçeklenebilir
* test edilebilir

bir mimari ile geliştirilecektir.

---

# Technology Stack

Framework

* ASP.NET Core Web API

Language

* C#

ORM

* Entity Framework Core

Database

* PostgreSQL

Authentication

* JWT + Refresh Token

Validation

* FluentValidation

Realtime

* SignalR

Mapping

* AutoMapper

---

# Clean Architecture

Katmanlar

```text
backend/

Takas360.API

Takas360.Application

Takas360.Domain

Takas360.Infrastructure
```

Bağımlılık yönü

API

↓

Application

↓

Domain

↑

Infrastructure

Domain katmanı hiçbir katmana bağımlı değildir.

---

# Responsibilities

API

* Controllers
* Middleware
* Authentication
* HTTP

Application

* Use Cases
* Commands
* Queries
* DTOs
* Validators
* Interfaces

Domain

* Entities
* Enums
* Value Objects
* Domain Rules

Infrastructure

* EF Core
* PostgreSQL
* SignalR
* File Storage
* External Services

---

# API Standards

RESTful

JSON

Versioned

```text
/api/v1
```

---

# Authentication

* JWT Access Token
* Refresh Token
* Role Based Authorization

Roller

* Guest
* User
* Admin (Future)

---

# Validation

Tüm doğrulamalar

FluentValidation

ile yapılacaktır.

Controller içerisinde manuel validation yazılmayacaktır.

---

# Error Handling

Global Exception Middleware kullanılacaktır.

Standart hata formatı kullanılacaktır.

---

# Logging

Development

Detaylı Log

Production

Minimal Log

Yapılandırılmış loglama tercih edilmelidir.

---

# Repository Pattern

Her Entity için Repository kullanılacaktır.

Örnek

* IUserRepository
* IListingRepository
* IOfferRepository

---

# Unit of Work

Transaction gerektiren işlemlerde Unit of Work kullanılacaktır.

Örnek

Offer Accepted

↓

Conversation Created

↓

Notifications Created

Bu işlemler tek transaction içerisinde tamamlanmalıdır.

---

# Security

* SQL Injection koruması
* XSS koruması
* Input Validation
* Authorization
* Secure Password Hashing

---

# File Upload

Dosyalar doğrudan veritabanında tutulmaz.

Sadece URL bilgisi saklanır.

---

# Background Jobs (Future)

* Eski bildirim temizliği
* Görsel optimizasyonu
* E-posta gönderimi
* Rapor üretimi

---

# Testing

* Unit Tests
* Integration Tests

Her servis test edilebilir olmalıdır.

---

# Performance

* Async/Await
* Pagination
* Index kullanımı
* N+1 sorgularından kaçınılmalıdır.
* Gereksiz Include kullanılmamalıdır.

---

# Coding Standards

* SOLID
* DRY
* KISS
* Clean Code

Magic Number ve Magic String kullanılmayacaktır.

---

# Definition of Done

Backend görevi tamamlanmış sayılır eğer;

* Derleme hatası yoksa
* Tüm validasyonlar çalışıyorsa
* Yetkilendirme doğruysa
* Transaction yönetimi doğruysa
* Testler başarılıysa
* API Specification dokümanına uygunsa
* Database Design dokümanına uygunsa
