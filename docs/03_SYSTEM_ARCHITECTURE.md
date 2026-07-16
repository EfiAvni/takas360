# Takas360 - System Architecture
Version: 1.0

> Bu doküman Takas360'un teknik mimarisini tanımlar.
> Tüm geliştirmeler bu mimariye uygun yapılmalıdır.

---

# Architecture Philosophy

Takas360 uzun vadeli ölçeklenebilir bir platform olarak tasarlanmaktadır.

Mimari hedefleri:

- Maintainability
- Scalability
- Readability
- Performance
- Security
- Testability

---

# Tech Stack

## Frontend

- Next.js 15
- React
- TypeScript
- TailwindCSS
- shadcn/ui
- Framer Motion
- React Hook Form
- TanStack Query

## Backend

- ASP.NET Core Web API
- Entity Framework Core
- FluentValidation
- AutoMapper

## Database

- PostgreSQL

## Authentication

- JWT
- Refresh Token

## Realtime

- SignalR

---

# Repository Structure

```
takas360/

apps/
    web/

backend/
    Takas360.API/
    Takas360.Application/
    Takas360.Domain/
    Takas360.Infrastructure/

docs/

```

---

# Frontend Structure

```
src/

app/

components/
    layout/
    shared/
    ui/
    listing/
    profile/
    offer/

features/

hooks/

lib/

services/

types/

constants/

data/

utils/

styles/

```

---

# Backend Structure

```
Takas360.API

Controllers

Middlewares

Extensions

Program.cs

----------------

Takas360.Application

Commands

Queries

DTOs

Interfaces

Validators

Services

Mappings

----------------

Takas360.Domain

Entities

Enums

Events

ValueObjects

Interfaces

----------------

Takas360.Infrastructure

Persistence

Repositories

Identity

SignalR

FileStorage

Configurations

```

---

# Architecture Rules

Frontend hiçbir zaman database'i bilmeyecek.

Frontend sadece API ile konuşacak.

Backend sadece Domain üzerinden işlem yapacak.

Infrastructure bağımlılıkları dış dünyayı yönetecek.

---

# API Communication

Frontend

↓

HTTP Request

↓

Controller

↓

Application

↓

Repository

↓

Database

↓

Response

↓

Frontend

---

# State Management

Global state sadece gerekli olduğunda kullanılacaktır.

Tercih sırası

1. React State

2. Context

3. TanStack Query

Redux kullanılmayacaktır.

---

# API Standards

RESTful

Plural endpoints

Örnek

/api/users

/api/listings

/api/offers

/api/messages

---

# Error Handling

Tüm API cevapları standart formatta olmalıdır.

Success

```
{
  "success": true,
  "data": {}
}
```

Error

```
{
  "success": false,
  "message": "",
  "errors": []
}
```

---

# Authentication Flow

Register

↓

Login

↓

JWT

↓

Refresh Token

↓

Protected Routes

---

# Authorization

Guest

↓

User

↓

Admin

Role bazlı yetkilendirme kullanılacaktır.

---

# Image Upload Flow

Client

↓

API

↓

Validation

↓

Storage

↓

Database

↓

Response

---

# Naming Conventions

PascalCase

- Components
- Classes

camelCase

- Variables
- Functions

UPPER_CASE

- Constants

kebab-case

- Route names

---

# Environment Variables

Frontend

NEXT_PUBLIC_

Backend

appsettings.json

Secrets hiçbir zaman repoya eklenmeyecektir.

---

# Logging

Development

Detailed Logs

Production

Minimal Logs

---

# Security

- HTTPS only
- JWT Validation
- Input Validation
- Rate Limiting (ilerleyen fazlarda)
- XSS Protection
- CSRF Protection
- SQL Injection Protection

---

# Performance

- Lazy Loading
- Code Splitting
- Dynamic Import
- Image Optimization
- Memoization gerektiğinde kullanılacaktır.

---

# Definition of Good Code

Kod;

- okunabilir
- test edilebilir
- modüler
- tekrar etmeyen
- ölçeklenebilir

olmalıdır.

"Hızlı yazılmış" kod yerine "bakımı kolay" kod tercih edilir.