Here’s a clean **README.md** for your project `pick_ur_coffee`, based on the code and `pubspec.yaml` you shared. It explains what the project does, dependencies, assets, and how to run it.

---

```markdown
# ☕ Pick Ur Coffee

A Flutter project that displays coffee drinks with animations, custom shadows, and stylish UI elements.  
This app demonstrates how to use **PageView animations**, **custom shadows**, **arc text**, and **generated assets** with `flutter_gen`.

---

## 🚀 Features
- 📜 **PageView animations** with scaling and translation for smooth drink browsing.  
- 🌗 **Cup with shadow effect** (stacked images with oval shadow).  
- 🔘 **Hot / Iced toggle** with selectable states.  
- ➕➖ **Quantity selector** (increase/decrease drink count).  
- 🖼 **Asset management with `flutter_gen`** for easy access to images.  
- 🔤 **Arc text above banana (for pizza size demo)** using `flutter_arc_text`.  
- 🖼 **SVG and Vector graphics** support (`flutter_svg`, `vector_graphics`).  

---

## 📂 Project Structure
```

pick\_ur\_coffee/
├── android/                # Android native code
├── ios/                    # iOS native code
├── lib/                    # Flutter app source code
│    ├── core/
│    │    ├── models/       # Data models (coffee drinks, etc.)
│    │    └── utils/        # Generated assets (via flutter\_gen)
│    ├── widgets/           # Custom reusable widgets
│    └── details\_view\.dart  # Drink details page with animations
├── assets/
│    ├── coffee/
│    │    ├── drinks/       # Coffee drink images + shadows
│    │    ├── logo/         # Logos
│    │    ├── cart.png      # Cart icon
│    │    └── Vector.svg    # Example vector icon
│    └── pizzas/            # Pizza assets for pizza demo
├── pubspec.yaml
└── README.md

````

---

## 📦 Dependencies

### Main
- **[flutter_arc_text](https://pub.dev/packages/flutter_arc_text)** → render text on an arc  
- **[flutter_svg](https://pub.dev/packages/flutter_svg)** → render SVG images  
- **[vector_graphics](https://pub.dev/packages/vector_graphics)** → faster SVG rendering  
- **[go_router](https://pub.dev/packages/go_router)** → navigation/router for Flutter  

### Dev
- **[build_runner](https://pub.dev/packages/build_runner)** → code generation  
- **[flutter_gen_runner](https://pub.dev/packages/flutter_gen_runner)** → generate asset accessors  
- **[flutter_lints](https://pub.dev/packages/flutter_lints)** → recommended lint rules  

---

## 📸 Screens & UI Components
- Drink detail page with **name, description, and price**.  
- Cup image with **elliptical shadow underneath**.  
- **Arc text + banana** demo for pizza size scaling.  
- **Hot/Iced toggle** buttons.  
- **Quantity selector** with +/– buttons.  

---

## ⚙️ Setup & Run

### 1. Install dependencies
```bash
flutter pub get
````

### 2. Generate assets (via flutter\_gen)

```bash
dart run build_runner build --delete-conflicting-outputs
```

This creates `lib/core/utils/assets.gen.dart` with strongly-typed asset references.

### 3. Run the app

```bash
flutter run
```

---

## 🛠 Usage Examples

### Show a drink image

```dart
Image.asset(Assets.coffee.drinks.espresso.path);
```

### Show SVG

```dart
SvgPicture.asset(Assets.coffee.vector);
```

### Cup with shadow widget

```dart
cupWithShadow(Assets.coffee.drinks.latte.path);
```

### Arc text

```dart
ArcText(
  radius: 80,
  text: "Banana for scale",
  textStyle: const TextStyle(fontSize: 14, letterSpacing: 1.2),
  startAngle: -math.pi,
  sweepAngle: math.pi,
  placement: Placement.outside,
  direction: Direction.clockwise,
)
```

---

## 📱 Platforms

* ✅ Android
* ✅ iOS
* ✅ Web (SVG supported)
* ✅ macOS/Windows/Linux (with minor tweaks)

---

## 📝 Notes

* App **package name** is `pick_ur_coffee` (see `pubspec.yaml`).
* App **display name** (shown under the icon) can be changed in:

  * Android: `android/app/src/main/AndroidManifest.xml` → `android:label`
  * iOS: `ios/Runner/Info.plist` → `CFBundleDisplayName`
* Assets are auto-generated using **flutter\_gen** for easier and safer references.

---

## 📄 License

This project is for educational/demo purposes. Free to use and modify.

---

Made with ❤️ using Flutter.

```

---

👉 Do you want me to also add a **GIF/image preview section** in the README (like showing your cup + shadow UI and banana arc text), so it looks more professional for GitHub?
```
