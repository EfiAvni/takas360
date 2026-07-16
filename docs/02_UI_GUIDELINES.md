# Takas360 UI Guidelines
Version: 1.0

> Bu doküman Takas360'un tasarım sistemidir.
> Tüm ekranlar ve bileşenler bu standartlara uygun geliştirilmelidir.

---

# Design Philosophy

Takas360 modern, premium ve güven veren bir tasarım diline sahip olmalıdır.

Kullanıcı ilk 5 saniyede şunları hissetmelidir:

- Güvenilir
- Hızlı
- Profesyonel
- Temiz
- Kullanımı kolay

İlham kaynakları:

- Apple
- Airbnb
- Stripe
- Vercel
- Linear
- Notion

Skeuomorphic veya eski nesil tasarımlar kullanılmayacaktır.

---

# Design Principles

- Bol beyaz alan kullanılmalı.
- Gereksiz gölgeler kullanılmamalı.
- Gereksiz renk kullanılmamalı.
- Kartlar sade olmalı.
- Her sayfa nefes almalıdır.
- Okunabilirlik estetikten daha önemlidir.

---

# Color Palette

Primary

#2563EB

Primary Hover

#1D4ED8

Success

#22C55E

Warning

#F59E0B

Danger

#EF4444

Background

#F8FAFC

Surface

#FFFFFF

Border

#E2E8F0

Text Primary

#0F172A

Text Secondary

#64748B

Disabled

#CBD5E1

---

# Typography

Font

Geist

Fallback

Inter

Arial

---

Headings

H1

48px

Bold

H2

36px

Bold

H3

30px

Semibold

H4

24px

Semibold

Body

16px

Regular

Small

14px

Regular

Caption

12px

Regular

---

# Border Radius

Small

8px

Medium

12px

Large

16px

Extra Large

24px

Cards

16px

Buttons

12px

Inputs

12px

Badges

999px

---

# Spacing Scale

4

8

12

16

20

24

32

40

48

64

80

96

128

Spacing sadece bu değerlerden seçilmelidir.

---

# Shadows

Default

çok hafif

Hover

bir kademe daha belirgin

Aşırı koyu shadow kullanılmayacaktır.

---

# Buttons

Primary

Mavi dolu

Secondary

Beyaz zemin

Outline

Border

Ghost

Arka plansız

Danger

Kırmızı

Loading

Spinner içermeli

Disabled

Opacity

Cursor not allowed

---

# Inputs

Tüm inputlar

- aynı yükseklik
- aynı radius
- aynı focus efekti

Placeholder

Text Secondary renginde olmalı.

---

# Cards

Kartlar

- beyaz
- radius 16
- hafif shadow
- hover animasyonu

Hover

translateY(-4px)

transition

300ms

---

# Icons

Lucide React kullanılacaktır.

Heroicons kullanılmayacaktır.

Emoji kullanılmayacaktır.

---

# Animations

Framer Motion kullanılacaktır.

Animasyonlar

200ms

300ms

500ms

olmalıdır.

Yavaş animasyon kullanılmayacaktır.

---

# Images

Rounded

Lazy Load

Responsive

object-cover

---

# Grid

Desktop

12 kolon

Tablet

8 kolon

Mobile

4 kolon

---

# Breakpoints

sm

640

md

768

lg

1024

xl

1280

2xl

1536

Tailwind varsayılan breakpointleri kullanılacaktır.

---

# Homepage Sections

1. Navbar

2. Hero

3. Search

4. Categories

5. Featured Listings

6. Latest Listings

7. How It Works

8. Statistics

9. Testimonials

10. CTA Banner

11. Footer

---

# Listing Card

Kart aşağıdaki alanları içermelidir.

- Fotoğraf
- Favori butonu
- Başlık
- Kategori
- Şehir
- Yayın tarihi
- Takas etiketi
- Kullanıcı bilgisi

Hover sırasında kart hafif yükselmelidir.

---

# Accessibility

Minimum kontrast

WCAG AA

Semantic HTML kullanılacaktır.

Klavye ile gezinme desteklenecektir.

---

# Responsive Rules

Hiçbir sayfada yatay scroll olmayacaktır.

Mobil görünüm sonradan düzeltilmeyecektir.

İlk geliştirmeden itibaren responsive olacaktır.

---

# Do Not Use

Bootstrap

Material UI

jQuery

Inline CSS

Hardcoded Colors

Hardcoded Spacing

Inline SVG

---

# Goal

Kullanıcı Takas360'u ilk gördüğünde;

"Bu gerçekten profesyonel bir ürün."

hissini yaşamalıdır.