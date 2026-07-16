# Feature Specification - Authentication

Version: 1.0

---

# Purpose

Authentication sistemi, kullanıcıların güvenli şekilde kayıt olmasını, giriş yapmasını ve kimlik doğrulaması gerektiren işlemleri gerçekleştirmesini sağlar.

Bu sistem tüm platformun temelini oluşturur.

---

# Goals

Kullanıcı;

* kayıt olabilir
* giriş yapabilir
* çıkış yapabilir
* şifresini sıfırlayabilir
* oturumunu güvenli şekilde sürdürebilir

---

# User Stories

### Register

Bir ziyaretçi olarak hesap oluşturabilmek istiyorum.

### Login

Kayıtlı kullanıcı olarak hesabıma giriş yapmak istiyorum.

### Logout

Güvenli şekilde çıkış yapmak istiyorum.

### Forgot Password

Şifremi unuttuğumda yeni şifre oluşturabilmek istiyorum.

### Reset Password

Doğrulama bağlantısını kullanarak yeni şifre belirleyebilmek istiyorum.

---

# Functional Requirements

## Register

Zorunlu Alanlar

* Ad
* Soyad
* Kullanıcı Adı
* E-posta
* Telefon Numarası
* Şifre
* Şifre Tekrarı

Kurallar

* E-posta benzersiz olmalıdır.
* Kullanıcı adı benzersiz olmalıdır.
* Telefon numarası benzersiz olmalıdır.
* Şifre minimum 8 karakter olmalıdır.
* Şifre en az bir büyük harf içermelidir.
* Şifre en az bir küçük harf içermelidir.
* Şifre en az bir rakam içermelidir.

---

## Login

Kullanıcı aşağıdakilerden biriyle giriş yapabilir.

* E-posta
* Kullanıcı Adı

ve

* Şifre

Başarılı girişte Access Token ve Refresh Token oluşturulur.

---

## Logout

Çıkış yapıldığında:

* Access Token geçersiz olur.
* Refresh Token iptal edilir.

---

## Forgot Password

Kullanıcı e-posta adresini girer.

Sistem:

* sıfırlama bağlantısı oluşturur.
* tek kullanımlık token üretir.
* belirli süre sonunda token geçersiz olur.

---

## Reset Password

Kullanıcı:

* yeni şifre
* yeni şifre tekrar

girerek şifresini değiştirir.

---

# Validation Rules

Ad

* Zorunlu
* Maksimum 50 karakter

Soyad

* Zorunlu
* Maksimum 50 karakter

Kullanıcı Adı

* 3–30 karakter
* Boşluk içeremez
* Sadece harf, rakam ve "_" kullanılabilir.

Telefon

* Türkiye formatı desteklenir.

E-posta

* Geçerli formatta olmalıdır.

Şifre

* Minimum 8 karakter
* Maksimum 64 karakter
* En az bir büyük harf
* En az bir küçük harf
* En az bir rakam

---

# Security Rules

* Şifreler düz metin olarak saklanmaz.
* Güçlü hash algoritması kullanılır.
* JWT süresi sınırlıdır.
* Refresh Token güvenli şekilde saklanır.
* Aynı anda birden fazla aktif oturum desteği sonraki fazlarda değerlendirilecektir.

---

# Error Cases

* Yanlış kullanıcı adı
* Yanlış şifre
* Kullanıcı bulunamadı
* Hesap pasif
* Hesap askıya alınmış
* Token süresi dolmuş
* Geçersiz token

Tüm hatalar kullanıcıya anlaşılır şekilde gösterilmelidir.

---

# UI Screens

* Login
* Register
* Forgot Password
* Reset Password

---

# Acceptance Criteria

Bu özellik tamamlanmış sayılır eğer;

* Kullanıcı kayıt olabilir.
* Kullanıcı giriş yapabilir.
* Kullanıcı çıkış yapabilir.
* Şifresini sıfırlayabilir.
* Tüm doğrulamalar çalışır.
* Hatalar kullanıcı dostu şekilde gösterilir.
* Responsive tasarım eksiksizdir.
* Accessibility kurallarına uyulmuştur.

---

# Future Enhancements

MVP sonrasında eklenebilir:

* Google ile giriş
* Apple ile giriş
* Microsoft ile giriş
* İki faktörlü kimlik doğrulama (2FA)
* e-Devlet doğrulaması
* Güvenilen cihazlar
* Oturum yönetimi
