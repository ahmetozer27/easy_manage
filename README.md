# 💰 Easy Manage

**Easy Manage**, kullanıcıların finansal yönetimini kolaylaştırmak amacıyla geliştirilmiş, modüler ve ölçeklenebilir bir **Flutter Web** uygulamasıdır. Proje, hackathon kapsamında "Hayatı Kolaylaştırmak" temasıyla geliştirilmiştir ve **para yönetimi** alanına odaklanmaktadır.

---

## 🚀 Özellikler

* **📊 Finans Takibi:** Kullanıcılar gelir-giderlerini kolayca yönetebilir.
* **💹 Anlık Döviz Kurları:** Güncel kurları görüntüleyebilme.
* **🤖 Yapay Zeka Desteği:** Gemini AI ile finansal tavsiyeler.
* **📈 Grafikler:** Harcamalar ve gelirler için görsel analiz.
* **📅 Planlama:** Kişisel planlar ekleyip takip etme.
* **🔐 Güvenli Erişim:** Supabase ile sadece kullanıcının kendi verilerine erişim.
* **🗺️ Gelişmiş Finansal Tavsiye Haritası:** Kullanıcılar, para planlaması yöntemlerini seçerek; enflasyon oranı, mesleğe göre maaş verileri ve harcama alışkanlıkları üzerinden **Tree Map** tabanlı gelişmiş tavsiyeler alabilir.

---

## 🛠️ Kullanılan Teknolojiler

| Teknoloji                   | Amaç                         |
| --------------------------- | ---------------------------- |
| **Flutter Web**             | Ana uygulama geliştirme      |
| **Provider**                | State management             |
| **Supabase**                | Veritabanı ve authentication |
| **Google Fonts**            | Özel yazı tipleri            |
| **fl\_chart**               | Grafik çizimleri             |
| **font\_awesome\_flutter**  | İkonlar                      |
| **smooth\_page\_indicator** | Sayfa geçiş efektleri        |
| **page\_transition**        | Geçiş animasyonları          |
| **http**                    | API istekleri                |
| **flutter\_svg**            | SVG desteği                  |
| **multi\_dropdown**         | Çoklu seçim menüleri         |

---

## 📂 Proje Yapısı

```
easy_manage/
├── providers/
│   ├── user_data_provider.dart
│   ├── plans_provider.dart
├── screens/
│   ├── home_page_screen.dart
│   ├── main_page_screen.dart
│   ├── gemini_ai_screen.dart
│   ├── charts_screen.dart
│   ├── currant_rates_screen.dart
│   ├── works_manager_screen.dart
├── utils/
│   └── constants.dart
├── main.dart
```

---

## ⚙️ Kurulum

1. Depoyu klonlayın:

   ```bash
   git clone https://github.com/kullanici_adi/easy_manage.git
   cd easy_manage
   ```
2. Gerekli paketleri yükleyin:

   ```bash
   flutter pub get
   ```
3. **`lib/utils/constants.dart`** dosyasına kendi **Supabase URL** ve **Anon Key** bilgilerinizi girin:

   ```dart
   class Constants {
     static const SUPABASE_URL = "https://your-supabase-url.supabase.co";
     static const SUPABASE_KEY = "your-anon-key";
   }
   ```
4. Projeyi çalıştırın:

   ```bash
   flutter run -d chrome
   ```

---

## 👥 Katkıda Bulunma

1. Bu projeyi fork'layın.
2. Yeni bir branch oluşturun: `git checkout -b yeni-ozellik`
3. Değişikliklerinizi yapın ve commit atın: `git commit -m 'Yeni özellik eklendi'`
4. Branch'i push edin: `git push origin yeni-ozellik`
5. Pull Request açın.

---

## 📜 Lisans

Bu proje MIT lisansı ile lisanslanmıştır.

[Ahmet Özer]