# 📰 News App

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white" alt="Flutter" />
  <img src="https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white" alt="Dart" />
  <img src="https://img.shields.io/badge/License-MIT-green?style=for-the-badge" alt="License" />
</p>

<p align="center">
  A professional Flutter news application that fetches and displays the latest news articles from various sources — with full Light/Dark theming and English/Arabic localization.
</p>

---

## 📖 Table of Contents

- [Features](#-features)
- [Screenshots](#-screenshots)
- [Tech Stack](#️-tech-stack)
- [Installation & Setup](#-installation--setup)
- [Project Structure](#-project-structure)
- [Contributing](#-contributing)
- [License](#-license)

---

## 🚀 Features

| Feature              | Description                                                                 |
|----------------------|-----------------------------------------------------------------------------|
| 🎨 **Modern UI**      | Clean and intuitive user interface.                                        |
| 🌗 **Dynamic Theming**| Supports both **Light** and **Dark** modes.                                |
| 🌍 **Multi-language** | Fully localized in **English** and **Arabic** using `easy_localization`.   |
| ⚙️ **State Management**| Efficient state handling using `provider`.                                |
| 🌐 **API Integration**| Fetches real-time data using the `http` package.                          |
| 🖼️ **Image Caching**  | Optimized image loading with `cached_network_image`.                      |
| 📄 **Details View**   | In-depth view for each news article.                                      |

---

## 📸 Screenshots

| Splash | Home | Details |
| :---: | :---: | :---: |
| <img width="200" height="400" alt="splash" src="https://github.com/user-attachments/assets/87b61fbd-eb5a-4082-bdac-9c9ccfe84dd2" /> | <img width="200" height="400" alt="home" src="https://github.com/user-attachments/assets/c107e2cf-2819-43e5-ba5d-52fa565cd338" /> | <img width="200" height="400" alt="details" src="https://github.com/user-attachments/assets/76bf5311-3c70-4485-980c-b741388c48f4" /> |

| Dark Mode | Arabic (RTL) |
| :---: | :---: |
| <img width="200" height="400" alt="dark mode" src="https://github.com/user-attachments/assets/8ff15eb1-3ae1-4858-a767-54eb35288634" /> | <img width="200" height="400" alt="arabic" src="https://github.com/user-attachments/assets/687870d9-07e6-45aa-9b82-18a4eb522320" /> |

---

## 🛠️ Tech Stack

- **Framework**: [Flutter](https://flutter.dev/) & [Dart](https://dart.dev/)
- **State Management**: [Provider](https://pub.dev/packages/provider)
- **Internationalization**: [Easy Localization](https://pub.dev/packages/easy_localization)
- **Networking**: [http](https://pub.dev/packages/http)
- **Image Handling**: [Cached Network Image](https://pub.dev/packages/cached_network_image)

---

## 📦 Installation & Setup

1. **Clone the repository**
   ```bash
   git clone https://github.com/shadyabdallah241/news_app.git
   ```
2. **Navigate to the project directory**
   ```bash
   cd news_app
   ```
3. **Install dependencies**
   ```bash
   flutter pub get
   ```
4. **Run the app**
   ```bash
   flutter run
   ```

---

## 📂 Project Structure

```
lib/
├── api/            # API service and constants
├── models/         # Data models for news and categories
├── provider/       # State management logic
├── screens/        # App screens (Splash, Home, Details)
├── widgets/        # Reusable UI components
assets/
└── translations/   # Localization files
```

---

## 🤝 Contributing

Contributions, issues, and feature requests are welcome!
Feel free to check the [issues page](https://github.com/shadyabdallah241/news_app/issues) or submit a pull request.

## 📄 License

This project is licensed under the MIT License.

---

<p align="center">Developed by <a href="https://github.com/shadyabdallah241">Shady Abdallah</a></p>