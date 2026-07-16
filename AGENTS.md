# AGENTS.md

# Takas360 Development Constitution

Bu dosya, projede çalışan tüm AI Agent'lar için bağlayıcı kuralları içerir.
Her görevden önce bu dosya okunmalı ve tüm geliştirmeler bu standartlara uygun yapılmalıdır.

---

# Project Vision

Takas360, Türkiye'nin en modern takas platformu olmayı hedefleyen bir web uygulamasıdır.

Kullanıcılar ürün satmak yerine ürünlerini başka ürünlerle takas etmek amacıyla ilan oluştururlar.

Platformun öncelikleri:

- Güven
- Hız
- Basit kullanım
- Modern tasarım
- Ölçeklenebilir mimari

Kod yazılırken kısa vadeli çözümler yerine uzun vadeli sürdürülebilirlik tercih edilmelidir.

---

# Tech Stack

Frontend

- Next.js 15 (App Router)
- React
- TypeScript
- Tailwind CSS
- shadcn/ui
- Framer Motion

Backend

- ASP.NET Core Web API
- Entity Framework Core

Database

- PostgreSQL

Realtime

- SignalR

Authentication

- JWT + Refresh Token

---

# Architecture

Her katman birbirinden bağımsız olmalıdır.

Frontend hiçbir zaman doğrudan veritabanını düşünmemelidir.

Backend Clean Architecture mantığında geliştirilecektir.

Kod SOLID prensiplerine uygun yazılmalıdır.

---

# Code Quality Rules

- TypeScript strict mode kullanılacak.
- any kullanılmayacak.
- Gereksiz package kurulmayacak.
- Component'ler küçük tutulacak.
- Magic string kullanılmayacak.
- Magic number kullanılmayacak.
- Tekrar eden kod yazılmayacak.
- Kod okunabilir olacak.
- Performans önceliklidir.

---

# UI Principles

Tasarım;

- modern
- premium
- sade
- ferah

olmalıdır.

İlham kaynakları:

- Apple
- Airbnb
- Stripe
- Vercel
- Linear

Bootstrap kullanılmayacaktır.

Material UI kullanılmayacaktır.

---

# Component Rules

Her UI parçası tekrar kullanılabilir olmalıdır.

Örnek:

Button

Card

Input

Modal

Badge

Avatar

ListingCard

CategoryCard

OfferCard

tek bir yerde yazılmalıdır.

---

# Responsive

Desktop

Tablet

Mobile

kusursuz çalışmalıdır.

Responsive sonradan eklenmeyecek.

İlk günden itibaren responsive geliştirilecektir.

---

# Git Rules

Conventional Commit kullanılacaktır.

Örnek

feat:

fix:

refactor:

style:

docs:

test:

chore:

---

# Documentation

Yeni özellik geliştirildiğinde gerekiyorsa docs klasörü güncellenecektir.

Kod ile dokümantasyon çelişmemelidir.

---

# Performance

Gereksiz render yapılmayacak.

Dynamic import kullanılacaktır.

Image optimization yapılacaktır.

Lazy loading uygulanacaktır.

---

# Accessibility

Semantic HTML kullanılmalıdır.

Keyboard navigation çalışmalıdır.

ARIA etiketleri gerektiğinde eklenmelidir.

---

# Security

Frontend hiçbir zaman gizli anahtar içermemelidir.

Environment variables kullanılmalıdır.

Validation hem frontend hem backend tarafında yapılmalıdır.

---

# Development Philosophy

Önce kalite.

Sonra hız.

Kod "çalışıyor" diye tamamlanmış sayılmaz.

Kod;

- okunabilir
- test edilebilir
- sürdürülebilir

olmalıdır.

Her karar gelecekte 100.000+ kullanıcıya hizmet verecekmiş gibi alınmalıdır.