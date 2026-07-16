# Frontend Architecture

Version: 1.0

> Bu doküman Takas360 frontend mimarisini tanımlar.
> Frontend geliştirmeleri bu standartlara uygun yapılmalıdır.

---

# Purpose

Frontend mimarisinin amacı;

* ölçeklenebilir
* okunabilir
* test edilebilir
* tekrar kullanılabilir

bir yapı oluşturmaktır.

---

# Technology Stack

Framework

* Next.js 15 (App Router)

Language

* TypeScript (Strict Mode)

Styling

* Tailwind CSS

UI Components

* shadcn/ui

Animations

* Framer Motion

Forms

* React Hook Form
* Zod

Data Fetching

* TanStack Query

Icons

* Lucide React

---

# Folder Structure

```text
src/
│
├── app/
├── components/
│   ├── ui/
│   ├── layout/
│   ├── shared/
│   ├── listings/
│   ├── offers/
│   ├── profile/
│   └── home/
│
├── features/
├── hooks/
├── services/
├── lib/
├── utils/
├── constants/
├── types/
├── data/
├── styles/
└── providers/
```

---

# Routing

App Router kullanılacaktır.

Temel rotalar

* /
* /login
* /register
* /profile
* /profile/edit
* /listings
* /listings/new
* /listings/[slug]
* /offers
* /messages
* /favorites
* /notifications

---

# Component Principles

Her component tek bir sorumluluğa sahip olmalıdır.

Örnek

* ListingCard
* OfferCard
* CategoryCard
* UserAvatar
* SearchBar
* NotificationItem

Component'ler mümkün olduğunca yeniden kullanılabilir olmalıdır.

---

# State Management

Öncelik sırası

1. Local State (useState)
2. Context API
3. TanStack Query

Redux kullanılmayacaktır.

---

# API Layer

API istekleri doğrudan component içerisinde yazılmayacaktır.

Yapı

```text
services/
    auth.service.ts
    listing.service.ts
    offer.service.ts
    profile.service.ts
```

---

# Forms

Tüm formlar

* React Hook Form
* Zod

ile geliştirilecektir.

---

# Error Handling

Her sayfa aşağıdaki durumları desteklemelidir.

* Loading
* Empty
* Error
* Success

---

# Loading UI

Uzun süren işlemlerde Skeleton kullanılacaktır.

Spinner yalnızca gerekli durumlarda kullanılacaktır.

---

# Images

Next/Image kullanılacaktır.

Tüm görseller optimize edilmelidir.

---

# Authentication

JWT HttpOnly Cookie tabanlı oturum yönetimi tercih edilir.

Frontend token detaylarını bilmemelidir.

---

# Styling Rules

* Tailwind utility-first yaklaşımı
* Hardcoded renk kullanılmaz.
* CSS Variables kullanılır.
* Responsive tasarım ilk günden itibaren uygulanır.

---

# Naming Conventions

Components

PascalCase

Hooks

useSomething

Types

PascalCase

Utilities

camelCase

---

# Performance

* Lazy Loading
* Dynamic Imports
* Code Splitting
* Memoization gerektiğinde kullanılmalıdır.

---

# Accessibility

* Semantic HTML
* Keyboard Navigation
* ARIA Labels
* Focus Management

---

# Testing (Future)

* Unit Tests
* Component Tests
* E2E Tests

---

# Definition of Done

Frontend görevi tamamlanmış sayılır eğer;

* TypeScript hatası yoksa
* ESLint hatası yoksa
* Responsive çalışıyorsa
* Accessibility kurallarına uyuyorsa
* UI Guidelines dokümanına uygunsa
* Testlerden geçiyorsa
