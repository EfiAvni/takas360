# Feature Specification - Reports

Version: 1.0

---

# Purpose

Reports sistemi kullanıcıların uygunsuz ilanları veya kullanıcıları bildirmesini sağlar.

---

# Report Reasons

* Sahte Ürün
* Spam
* Dolandırıcılık
* Yasaklı Ürün
* Yanlış Kategori
* Diğer

---

# Rules

* Aynı kullanıcı aynı ilanı aynı sebeple tekrar şikayet edemez.
* Açıklama maksimum 1000 karakterdir.
* Şikayet yalnızca giriş yapan kullanıcılar tarafından oluşturulabilir.

---

# Workflow

Report

↓

Admin Queue

↓

Review

↓

Decision

(Admin modülü MVP dışında olduğu için süreç burada sonlanır.)

---

# API

POST /reports

---

# Acceptance Criteria

* Şikayet oluşturulabiliyor.
* Validasyon çalışıyor.
* Yetkilendirme doğru.

---

# Future

* Admin Panel
* Moderasyon
* Otomatik Spam Analizi
* AI Destekli Moderasyon
