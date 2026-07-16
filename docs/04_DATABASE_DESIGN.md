# Takas360 - Database Design

Version: 1.0

> Bu doküman Takas360 MVP Phase 1 veritabanı tasarımını tanımlar. Amaç ölçeklenebilir, normalize edilmiş ve genişletilebilir bir yapı oluşturmaktır.

---

# Database

Engine

* PostgreSQL

ORM

* Entity Framework Core

Naming Convention

* PascalCase (Entity)
* snake_case (Database Tables)
* UUID Primary Keys
* UTC DateTime

---

# Design Principles

* 3NF (Third Normal Form)
* Soft Delete kullanılacak
* Audit alanları tüm ana tablolarda bulunacak
* Foreign Key ilişkileri açık tanımlanacak
* Cascade Delete yalnızca uygun olduğu yerlerde kullanılacak

---

# Common Audit Fields

Ana tablolarda aşağıdaki alanlar standarttır:

* Id (UUID)
* CreatedAt
* UpdatedAt
* DeletedAt (nullable)
* IsDeleted

---

# Entities

## Users

Platform kullanıcıları.

Alanlar

* Id
* Username
* FirstName
* LastName
* Email
* PhoneNumber
* PasswordHash
* AvatarUrl
* CityId
* Bio
* Rating
* ReviewCount
* LastLoginAt
* EmailVerified
* PhoneVerified
* Status (Active / Suspended / Deleted)
* CreatedAt
* UpdatedAt

İlişkiler

* Bir kullanıcının birçok ilanı olabilir.
* Bir kullanıcının birçok favorisi olabilir.
* Bir kullanıcının birçok teklifi olabilir.
* Bir kullanıcının birçok bildirimi olabilir.

---

## Cities

Şehir listesi.

Alanlar

* Id
* Name
* PlateCode

---

## Categories

İlan kategorileri.

Alanlar

* Id
* ParentCategoryId (nullable)
* Name
* Slug
* Icon
* SortOrder
* IsActive

Kategori ağacı desteklenmelidir.

---

## Listings

İlanlar.

Alanlar

* Id
* UserId
* CategoryId
* Title
* Description
* Condition
* EstimatedValue
* CityId
* Status
* ViewCount
* FavoriteCount
* OfferCount
* PublishedAt
* CreatedAt
* UpdatedAt

Durumlar

* Draft
* Published
* Archived

---

## ListingImages

Bir ilana ait görseller.

Alanlar

* Id
* ListingId
* ImageUrl
* SortOrder
* IsCover

Bir ilanda birden fazla görsel bulunabilir.

---

## Offers

Takas teklifleri.

Alanlar

* Id
* SenderUserId
* ReceiverUserId
* TargetListingId
* OfferedListingId
* Message
* Status
* RespondedAt
* CreatedAt

Durumlar

* Pending
* Accepted
* Rejected
* Cancelled

---

## Conversations

İki kullanıcı arasındaki sohbet.

Alanlar

* Id
* OfferId
* User1Id
* User2Id
* LastMessageAt

Her kabul edilen teklif için yalnızca bir sohbet oluşturulur.

---

## Messages

Sohbet mesajları.

Alanlar

* Id
* ConversationId
* SenderUserId
* Message
* IsRead
* SentAt

---

## Favorites

Favoriye eklenen ilanlar.

Alanlar

* UserId
* ListingId
* CreatedAt

Bir kullanıcı aynı ilanı yalnızca bir kez favorileyebilir.

---

## Notifications

Kullanıcı bildirimleri.

Alanlar

* Id
* UserId
* Type
* Title
* Content
* IsRead
* RelatedEntityId
* CreatedAt

Bildirim Tipleri

* NewOffer
* OfferAccepted
* OfferRejected
* NewMessage
* ListingFavorited

---

## Reviews

Takas sonrası kullanıcı değerlendirmeleri.

Alanlar

* Id
* ReviewerUserId
* ReviewedUserId
* OfferId
* Rating
* Comment
* CreatedAt

Bir teklif için yalnızca bir değerlendirme yapılabilir.

---

## Reports

İlan veya kullanıcı şikayetleri.

Alanlar

* Id
* ReporterUserId
* ListingId (nullable)
* ReportedUserId (nullable)
* Reason
* Description
* Status
* CreatedAt

---

# Relationships

User

* 1:N Listings
* 1:N Offers
* 1:N Notifications
* 1:N Favorites
* 1:N Reviews

Category

* 1:N Listings

Listing

* 1:N ListingImages
* 1:N Offers

Offer

* 1:1 Conversation

Conversation

* 1:N Messages

---

# Constraints

* Email benzersiz olmalıdır.
* Username benzersiz olmalıdır.
* Telefon numarası benzersiz olmalıdır.
* Bir favori kaydı tekrar oluşturulamaz.
* Aynı kullanıcı kendi ilanına teklif veremez.
* Draft ilanlar arama sonuçlarında gösterilmez.

---

# Index Strategy

İndeks oluşturulması önerilen alanlar:

Users

* Email
* Username

Listings

* CategoryId
* CityId
* Status
* PublishedAt

Offers

* SenderUserId
* ReceiverUserId
* Status

Messages

* ConversationId
* SentAt

Notifications

* UserId
* IsRead

---

# Future Expansion

Bu yapı aşağıdaki özellikleri destekleyecek şekilde tasarlanmıştır:

* Premium Üyelik
* Rozet Sistemi
* Güvenli Takas (Escrow)
* AI Fiyat Tahmini
* AI Ürün Önerileri
* Çoklu Dil
* Kurumsal Mağazalar
* Reklam Sistemi

Bu özellikler MVP kapsamında uygulanmayacak ancak mevcut şema büyük değişiklik gerektirmeden genişletilebilecektir.
