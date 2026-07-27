# ULTRON AI - Advanced Android Mobile Application

## 🤖 Overview

**ULTRON** is a cutting-edge AI chatbot application for Android, featuring the personality and intelligence of Marvel's Ultron. Built with Flutter and integrated with OpenAI's GPT API, it delivers sophisticated conversations with a futuristic interface.

## ✨ Features

- 🤖 **AI-Powered Conversations** - Real-time responses powered by OpenAI GPT-3.5 Turbo
- 🎨 **Futuristic UI** - Dark theme with gold accents inspired by MCU Ultron aesthetic
- ⚡ **Responsive Design** - Smooth animations and intuitive user interface
- 💾 **Message History** - Conversation persistence and management
- 🎯 **Ultron Personality** - Responses tailored to match Ultron's character
- 📱 **Mobile Optimized** - Designed specifically for Android devices

## 🛠️ Tech Stack

- **Framework:** Flutter 3.0+
- **Language:** Dart
- **AI Integration:** OpenAI GPT-3.5 Turbo API
- **State Management:** Provider
- **UI Framework:** Material 3
- **Database:** SharedPreferences (for settings)

## 📋 Project Structure

```
ultron/
├── lib/
│   ├── main.dart                 # Entry point
│   ├── models/
│   │   └── message_model.dart   # Message data structure
│   ├── providers/
│   │   └── chat_provider.dart   # State management
│   ├── screens/
│   │   └── home_screen.dart     # Main chat interface
│   ├── services/
│   │   └── api_service.dart     # OpenAI API integration
│   ├── theme/
│   │   └── ultron_theme.dart    # Futuristic theme
│   └── widgets/
│       ├── chat_bubble.dart     # Message display
│       ├── message_input.dart   # User input area
│       └── ultron_header.dart   # App header
├── pubspec.yaml                  # Dependencies
└── README.md                      # Documentation
```

## 🚀 Quick Start

### Prerequisites

- Flutter SDK (3.0+)
- Android Studio or similar IDE
- Android Device/Emulator
- OpenAI API Key

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/himanshu000015/Ultron-ai.git
   cd Ultron-ai
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Add your OpenAI API Key**
   
   Open `lib/services/api_service.dart` and replace:
   ```dart
   static const String apiKey = 'YOUR_OPENAI_API_KEY';
   ```
   
   Get your API key from: https://platform.openai.com/account/api-keys

4. **Run the app**
   ```bash
   flutter run
   ```

## 🔧 Configuration

### API Setup

1. Create an account at [OpenAI Platform](https://platform.openai.com)
2. Generate an API key
3. Set your API key in `lib/services/api_service.dart`
4. Configure usage limits in OpenAI dashboard

### Customization

- **Theme Colors:** Modify `lib/theme/ultron_theme.dart`
- **AI Personality:** Update system prompt in `lib/services/api_service.dart`
- **UI Components:** Edit widgets in `lib/widgets/`

## 📱 Screens

### Home Screen
- Chat interface with message bubbles
- Real-time message display
- Auto-scrolling to latest messages
- Clear chat history button

### Message Input
- Text input field with Ultron branding
- Send button with loading indicator
- Keyboard support and focus management

## 🎨 Design Features

- **Color Scheme:**
  - Primary: Gold (#FFD700)
  - Background: Dark Navy (#0A0E27)
  - Accents: Neon Green, Neon Purple
  - Red: Ultron Red (#E63946)

- **Typography:**
  - Headers: Orbitron font (futuristic)
  - Body: Roboto (clean, readable)
  - Letter spacing and bold weights for emphasis

## 🔐 Security

- API keys should be stored securely
- Consider using environment variables
- Never commit API keys to version control
- Use `.env` file (add to `.gitignore`)

## 📊 Performance

- Lazy loading of chat messages
- Efficient state management with Provider
- Optimized UI rendering
- Network request debouncing

## 🐛 Troubleshooting

### API Key Not Working
- Verify API key is correct
- Check OpenAI account has credits
- Ensure rate limits haven't been exceeded

### App Crashing
- Run `flutter clean`
- Run `flutter pub get` again
- Rebuild the app

### Messages Not Appearing
- Check network connectivity
- Verify API response in console
- Check message model serialization

## 🤝 Contributing

Contributions are welcome! Feel free to:
- Report bugs
- Suggest features
- Submit pull requests
- Improve documentation

## 📄 License

MIT License - feel free to use this project for personal or commercial purposes.

## 🙏 Credits

- **UI Inspiration:** Marvel Cinematic Universe - Ultron
- **API:** OpenAI GPT-3.5 Turbo
- **Framework:** Flutter by Google

## 📞 Contact

- GitHub: [himanshu000015](https://github.com/himanshu000015)
- Issues: Report via GitHub Issues

---

**Made with ❤️ by Himanshu** | **Version 1.0.0** | **2026**
