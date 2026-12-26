<p align="center"><img src="assets/images/wyrm_logo.png" width="140" alt="WYRM AI logo"></p>

# WYRM AI

A personal AI assistant app built with Flutter and Google Gemini. You can chat with it, show it a picture, ask about a PDF, or talk to it.

## Features

- **Chat:** answers appear as they are written, with Markdown and highlighted code. You can stop an answer or ask for a new one.
- **Pictures:** choose or take a photo and ask about it.
- **PDFs:** pick a PDF and ask questions about its text.
- **Voice:** speak your message, and have answers read aloud.
- **Memory:** say "remember my name is ..." and it uses that in later chats. You can view and delete what it remembers.
- **Personality:** describe how it should answer, such as "explain like a teacher".
- **History:** chats are saved on the device, and you can pin, search and export them.

## How it works

```mermaid
flowchart LR
    U[Text, voice,<br/>picture or PDF] --> C[Chat controller]
    M[Saved memory] --> P[Prompt]
    S[Personality] --> P
    C --> P
    P --> G[Gemini API]
    G --> A[Answer on screen<br/>or read aloud]
    C --> H[(Saved on<br/>the device)]
```

## Run it

You need the [Flutter SDK](https://docs.flutter.dev/get-started/install) (Dart 3.7 or newer) and a [Gemini API key](https://aistudio.google.com/apikey).

```bash
git clone https://github.com/sathwikguntakala/WYRM_AI.git
cd WYRM_AI
flutter pub get
```

The file with the Gemini key isn't in this repository, so create `lib/core/constants/api_constants.dart`:

```dart
class ApiConstants {
  ApiConstants._();

  static const String geminiApiKey = "YOUR_GEMINI_KEY";
}
```

Then connect a phone or start an emulator, and run:

```bash
flutter run
```

**Keep your key private.** Don't commit that file. Keys inside an app can also be extracted from the APK, so don't publish a build with your own key in it.

## Project layout

```
lib/
  app/                 app setup
  core/                Gemini, voice and storage services, theme, routes
  features/
    chat/              chat screen, history and export
    home/              home screen
    image/  pdf/       pictures and PDF text
    memory/            saved facts
    personality/       answer style
    settings/  voice/  settings and speech
```

## Built with

Flutter, Riverpod, go_router, google_generative_ai, speech_to_text, flutter_tts and Syncfusion PDF.

## Limits

- It needs an internet connection, and your messages, pictures and PDF text are sent to Google's Gemini API.
- Web search code is included (`web_search_service.dart`), but the chat screen doesn't use it yet.

## Author

Made by **Sathwik Guntakala**. [GitHub](https://github.com/sathwikguntakala) · [LinkedIn](https://www.linkedin.com/in/sathwik-guntakala-226213411) · [Portfolio](https://sathwik-guntakala.netlify.app/)
