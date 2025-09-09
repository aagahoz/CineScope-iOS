# CineScope

CineScope, film detaylarını, önerileri ve favorileri görüntüleyebileceğiniz modern bir iOS uygulamasıdır. OBSS Teknoloji’deki stajımda iOS departmanında 1.’lik ile ödüllendirilen bitirme projesidir.



## 🎬 Demo

Uygulamanın ekran akışını ve interaktif özelliklerini aşağıdaki video veya ekran görüntüleri ile inceleyebilirsiniz:

### Video
https://github.com/user-attachments/assets/9aa6249f-e20f-4263-9867-ecab0e61dde9




### Movies List Screen
<img width="600" height="1167" alt="app-video-list-focused" src="https://github.com/user-attachments/assets/f18444e5-a228-44ff-82aa-e8eeeef2e1da" />
<img width="600" height="1167" alt="app-video-list-free" src="https://github.com/user-attachments/assets/73a081d0-51b9-400b-9f66-1bbb919bad8b" />


### Movie Detail Screen
<img width="600" height="1167" alt="app-view-details-dark" src="https://github.com/user-attachments/assets/3bd2ae06-3cf8-4fcd-a145-f37fa8d2ebf7" />
<img width="600" height="1167" alt="app-video-detail-light" src="https://github.com/user-attachments/assets/ef4e114b-493f-402b-a0a2-dcf2e60f8f92" />
<img width="600" height="1167" alt="app-video-turkish-details" src="https://github.com/user-attachments/assets/aea639a2-0604-4eb0-bdad-dc703b0e36d0" />
<img width="600" height="1167" alt="app-video-fragman" src="https://github.com/user-attachments/assets/73218901-0f95-482f-ad80-a6ef22e8e4e8" />
<img width="600" height="1167" alt="app-video-website" src="https://github.com/user-attachments/assets/b7898c75-5529-4f4f-bb1b-3396bc201823" />


### Person Detail Screen
<img width="600" height="1167" alt="app-video-person" src="https://github.com/user-attachments/assets/23a8c6c9-45c0-4388-9b54-807543d99f57" />


### Favoite Movies Screen
<img width="600" height="1167" alt="app-video-favoites" src="https://github.com/user-attachments/assets/6d43fec6-bf26-4e09-8452-fa34d78bae38" />
<img width="600" height="1167" alt="app-video-favoites-choices" src="https://github.com/user-attachments/assets/42fe9eab-f8b9-4037-badc-c2779ba075c0" />


### Search Movie-Person Screen
<img width="600" height="1167" alt="app-video-search" src="https://github.com/user-attachments/assets/1d6837f2-4fc3-4c68-ab15-c5ef5a48f0c7" />
<img width="600" height="1167" alt="app-video-search-result" src="https://github.com/user-attachments/assets/69d20032-1d78-475f-91c8-df68b34e3aaf" />


### Settings Screen
<img width="600" height="1167" alt="app-video-settings" src="https://github.com/user-attachments/assets/d2e6a7b4-bf6c-4b0a-b177-22710472203d" />
<img width="600" height="1167" alt="app-video-settings-language-change" src="https://github.com/user-attachments/assets/5d9b8b42-b106-415d-8302-19bb7c8f045a" />


## 📱 Özellikler

	•	Film detayları ve öneri sistemi

	•	Favori filmleri kaydetme ve arama geçmişi

	•	TikTok-/Reels tarzı dikey kaydırma ile sürükleyici kullanıcı deneyimi

	•	Dark mode ve lokalizasyon desteği

	•	Custom UI bileşenleri, toast bildirimleri ve Lottie animasyonları

	•	Kullanıcı ayarlarının (tema ve dil) kalıcı olarak saklanması



## 🏗 Mimari ve Teknolojiler

	•	Architecture: MVVM + Coordinator, Feature-based, modüler ve protokol tabanlı yapı

	•	UI & UX: Programatik UIKit ile modern tasarım, kullanıcı odaklı deneyim, animasyon ve akıcı scroll

	•	Data & Networking: TMDB API entegrasyonu, async/await, Core Data ile favori ve arama geçmişi yönetimi; Türkçe veri yoksa İngilizce fallback

	•	Persistence & Settings: UserDefaults ile tema ve dil seçimi, string catalog ile localization

	•	Performans: Minimum bellek kullanımı, optimizasyonlu tasarım

	•	3rd Party: Kingfisher, SwiftLint, Swift Package Manager

	•	Kod Kalitesi: Üniversite yıllarımdan beri kod kalitesi benim için öncelikli oldu; en eski projelerimden bu yana temiz ve sürdürülebilir bir yapı hedefledim.

⸻⸻



## 📂 Proje Yapısı

```
CineScope/
├─ Core/                  # Coordinator, Network, State
├─ Features/
│   ├─ Favorites/          # Favori filmler ve yönetimi
│   │   ├─ View/
│   │   ├─ ViewModel/
│   │   ├─ Model/
│   │   ├─ Coordinator/
│   │   └─ Service/
│   ├─ MovieDetail/        # Film detayları ekranı
│   ├─ MovieList/          # Film listesi ekranı
│   ├─ PersonDetail/       # Oyuncu detayları ekranı
│   ├─ Search/             # Arama ekranı
│   └─ Settings/           # Tema, dil ve uygulama ayarları
├─ Shared/                # Badge, Toast, Meta components
├─ Utils/                 # Extensions, Helpers, Meta
├─ Resources/             # Colors, Fonts, Lottie
```



## 🛠️ Kurulum
	
1.	Repo’yu klonlayın:

```
https://github.com/aagahoz/CineScope-iOS.git
```
	
2.	Swift Package Manager ile bağımlılıkları yükleyin.
3.	Xcode’da projeyi açıp derleyin ve çalıştırın.



## 💡 Öğrenilenler

Bu proje sayesinde:

	•	Clean code prensipleri ve sürdürülebilir kod yazma
	•	İleri düzey modüler ve protokol tabanlı mimari tasarım
	•	Performans optimizasyonu ve kullanıcı odaklı kaliteli UI/UX geliştirme

… gibi değerli deneyimler kazandım. Kod kalitesi, üniversite yıllarımdan beri benim için öncelikli oldu; CineScope’da da aynı titizlikle sürdürüldü.

