# BusBuddy

Public-transport assistant for visually impaired commuters. Announces approaching bus number/route, alerts when to board, and tells the user when their stop is next. Uses GPS and nearby-beacon data concepts, with large high-contrast screens for low-vision users.

## Run (Flutter)

```powershell
cd Source-Code
flutter pub get
flutter run -d chrome --web-port=8080
flutter run            # Android device / emulator
flutter build apk --release
```

## Run demo locally (no Flutter SDK required)

```powershell
cd Source-Code\web
python -m http.server 8080
# open http://localhost:8080/demo.html
```

## Structure

- `lib/main.dart` - app entry and high-contrast theme
- `lib/models/` - bus/stop models
- `lib/services/` - transit/beacon/GPS mock service
- `lib/screens/` - home, approaching buses, active trip
- `web/demo.html` - local browser demo (no SDK)
- `test/widget_test.dart` - widget smoke test
