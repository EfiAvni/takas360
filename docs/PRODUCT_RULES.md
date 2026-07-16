# Takas360 Product Rules

Version: 1.0

> Bu doküman Takas360 platformundaki tüm iş kurallarını (Business Rules) tanımlar. Çelişki durumunda bu doküman diğer dokümanlara göre önceliklidir.

---

# General Rules

* Her kullanıcı yalnızca bir hesap oluşturabilir.
* Her e-posta adresi benzersizdir.
* Her kullanıcı adı benzersizdir.
* Her telefon numarası benzersizdir.
* Soft Delete uygulanır.
* Sistem UTC zamanı kullanır.

---

# User Rules

* Askıya alınan kullanıcı giriş yapamaz.
* Silinen kullanıcı sisteme erişemez.
* Kullanıcı kendi profilini düzenleyebilir.
* Kullanıcı başka kullanıcıların profilini yalnızca görüntüleyebilir.

---

# Listing Rules

* Bir ilan yalnızca sahibince düzenlenebilir.
* Bir ilan yalnızca sahibince silinebilir.
* Draft ilanlar herkese açık değildir.
* Archived ilanlar arama sonuçlarında gösterilmez.
* Pasif kullanıcı yeni ilan oluşturamaz.
* İlanın en az bir görseli olmalıdır.
* Aynı anda yalnızca Published ilanlar teklif alabilir.

---

# Offer Rules

* Kullanıcı kendi ilanına teklif veremez.
* Kullanıcı aynı ilan için aynı ürünle tekrar teklif veremez.
* Sadece Published ilanlara teklif verilebilir.
* Teklif yalnızca Pending durumundayken iptal edilebilir.
* Kabul edilen teklif tekrar düzenlenemez.
* Reddedilen teklif tekrar aktif hale getirilemez.
* Kabul edilen teklif otomatik olarak sohbet oluşturur.
* İlan Archived veya Deleted olursa bekleyen teklifler iptal edilir.

---

# Messaging Rules

* Sohbet yalnızca kabul edilen teklif sonrası oluşur.
* Sohbete yalnızca ilgili iki kullanıcı erişebilir.
* Silinen mesaj geri getirilemez.
* Kullanıcı kendisine mesaj gönderemez.

---

# Favorite Rules

* Aynı ilan yalnızca bir kez favorilenebilir.
* Silinen ilan favorilerden otomatik kaldırılır.

---

# Notification Rules

Bildirim oluşturulacak olaylar:

* Yeni teklif
* Teklif kabul edildi
* Teklif reddedildi
* Teklif iptal edildi
* Yeni mesaj
* Yeni favori
* Profil güncellemesi (gerektiğinde)

---

# Review Rules

* Değerlendirme yalnızca tamamlanmış takas sonrası yapılabilir.
* Bir teklif için bir kez değerlendirme yapılabilir.
* Kullanıcı kendisini değerlendiremez.

---

# Report Rules

* Kullanıcı aynı ilanı aynı sebeple tekrar şikâyet edemez.
* Şikâyetler yönetici incelemesine düşer.
* Şikâyet sonucu kullanıcıya bildirilmez (MVP).

---

# Security Rules

* Tüm korumalı işlemler kimlik doğrulaması gerektirir.
* Yetkisiz kullanıcı veri değiştiremez.
* Kullanıcı yalnızca kendi verilerini değiştirebilir.
* Hassas bilgiler hiçbir API yanıtında düz metin olarak dönmez.

---

# Future Rules

Bu doküman yeni özelliklerle birlikte güncellenecektir.

Yeni iş kuralları eklendiğinde ilgili feature dosyaları da güncellenmelidir.
