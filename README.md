# GhostView 👻

<p align="center">
  <b>A floating, hardware-accelerated, ultra-lightweight modern C++ photo and animation viewer.</b>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/C%2B%2B-17-00599C?style=flat&logo=c%2B%2B" alt="C++17" />
  <img src="https://img.shields.io/badge/Graphics-Direct2D%20%7C%20OpenGL%20X11-7B42BC?style=flat" alt="Direct2D & OpenGL" />
  <img src="https://img.shields.io/badge/Platform-Windows%2010%2F11%20%7C%20Debian%20Linux-0078D6?style=flat" alt="Windows & Debian Linux" />
  <a href="https://github.com/geataa/GhostView/releases/latest"><img src="https://img.shields.io/github/v/release/geataa/GhostView?style=flat&color=brightgreen" alt="Latest Release" /></a>
  <img src="https://img.shields.io/badge/Methodology-Vibe%20Coding-ff69b4?style=flat" alt="Vibe Coding" />
  <img src="https://img.shields.io/badge/Language-English%20%7C%20Turkish-blue?style=flat" alt="Bilingual" />
</p>

---

> 💡 **Development Philosophy:**  
> This project was brought to life from scratch using the **vibe coding** philosophy and an AI-augmented concurrent programming approach. Architectural decisions, Direct2D/DirectComposition & X11/OpenGL GPU optimizations, interactive tooling, and UX flow loops were engineered end-to-end through interactive AI pair programming.

---

## 📦 Download (GitHub Releases)

Pre-built binaries for **Windows** and **Debian/Ubuntu Linux** are distributed cleanly via **[GitHub Releases](https://github.com/geataa/GhostView/releases/latest)**:

| Platform | Package | Installation |
|---|---|---|
| **Windows 10 / 11 (x64)** | `GhostView-v1.0.1-windows-x64.zip` | Extract and run `GhostView.exe` (or run `set_default.bat`) |
| **Debian / Ubuntu (`.deb`)** | `ghostview_1.0.1_amd64.deb` | `sudo apt install ./ghostview_1.0.1_amd64.deb` |
| **Linux Portable (`.tar.gz`)** | `GhostView-v1.0.1-linux-x64.tar.gz` | Extract and run `./GhostView` (or `./set_default.sh` for desktop integration) |

---

## 📸 Screenshots & UI Showcase

<p align="center">
  <img src="docs/screenshots/Screen%20Shot%202026-09-06%20at%2012.56.41.421%20AM.png" alt="GhostView Control HUD and Picasa Filmstrip" width="100%" />
  <em>Interactive Floating HUD & Asynchronous Filmstrip Navigation over Dimmed Desktop</em>
</p>

<br/>

<p align="center">
  <img src="docs/screenshots/Screen%20Shot%202026-09-06%20at%2012.57.57.536%20AM.png" alt="GhostView Ultrawide Panoramic View" width="100%" />
  <em>Ultrawide Panoramic Viewing with Smooth GPU Acceleration</em>
</p>

<br/>

<p align="center">
  <img src="docs/screenshots/Screen%20Shot%202026-09-06%20at%2012.58.07.435%20AM.png" alt="GhostView Fullscreen Filmstrip Gallery" width="100%" />
  <em>High-Density Thumbnail Filmstrip with Multi-Threaded Background Decoding</em>
</p>

<br/>

<p align="center">
  <img src="docs/screenshots/Screen%20Shot%202026-09-06%20at%2012.56.37.889%20AM.png" alt="GhostView Pure Immersive Floating Canvas" width="100%" />
  <em>Pure Ghost Viewport Canvas — Frameless Floating Window with Ambient Drop Shadow</em>
</p>

---

## 🌟 Highlights & Key Features

- 👻 **Ghost Viewport (Frameless Floating Canvas):**  
  No clunky window borders, titlebars, or sluggish menu strips. Your desktop is dimmed (translucent glass overlay) across fullscreen while your photo floats suspended with subtle drop-shadow depth.
- ⚡ **Cross-Platform GPU Acceleration:**  
  - **Windows:** Native Direct2D + DirectComposition + WIC for rock-solid 60 FPS zooming, panning, and rotation with instant cold startup.
  - **Debian / Ubuntu Linux:** Native X11 + OpenGL (GLX) with 32-bit ARGB composited window transparency and `stb_image` / `stb_truetype` rendering.
- 🎞️ **Animated GIF Support:**  
  Precise multi-frame delay timing and buttery-smooth animated GIF playback.
- ✂️ **Advanced Interactive Crop Toolbar (`C`):**  
  Floating glassmorphism toolbar featuring preset aspect ratios (**Free, Original, 1:1 Square, 16:9 Wide, 9:16 Story, 4:3 Standard, 3:2 Photo**), one-click automatic centering, Rule-of-Thirds grid, and semi-automatic symmetric resizing (**`S`** / **`Alt`** key).
- 🪄 **Magic Color & Background Eraser (`E`):**  
  High-performance flood-fill eraser algorithm to make clicked color regions or objects instantly transparent.
  - **Shift + Left Click:** Erases the sampled color globally across the entire image.
  - **`B` Key (Auto Background Remover):** Automatically samples outer corners to isolate and remove solid backgrounds in a single keystroke.
- ↩️ **Undo (`Ctrl+Z`) & 💾 Save As (`Ctrl+S`):**  
  15-step undo history buffer with 32-bit PNG (preserving alpha transparency) and JPEG export capabilities.
- 🌐 **Intelligent Bilingual System (English & Turkish):**  
  Auto-detects OS language (`GetUserDefaultUILanguage` on Windows, `LC_ALL`/`LANG` on Linux). Toggle dynamically at any time with the `[EN]` / `[TR]` HUD button or `T` key, persisting your preference in the Windows Registry or `~/.config/ghostview/settings.conf`.
- 🖼️ **Picasa-Inspired Async Filmstrip:**  
  Seamless thumbnail navigation bar at the bottom. Powered by an independent background worker thread ensuring zero UI stutter even in directories with thousands of high-resolution images.
- 📦 **100% Portable Single Binary:**  
  Standalone `GhostView.exe` (~390 KB on Windows) and `GhostView` (~445 KB on Linux). Zero bloated runtime dependencies—no .NET, WebView2, Electron, or Qt needed.

---

## ⌨️ Shortcuts & Controls

| Shortcut / Action | Function |
|---|---|
| **Mouse Cursor** | Transforms into 4-way move cursor (`IDC_SIZEALL`) when hovering over image |
| **Left Click + Drag** | Freely pan / move the image |
| **Mouse Wheel** | Smooth, cursor-centered focal zoom |
| **Double Click (Image)** | Toggle 1:1 Actual Pixel Size |
| **Double Click (Empty Canvas)** | Toggle Fullscreen / Windowed Mode |
| **T** | Toggle Language (English / Turkish) |
| **C** | Toggle Interactive Crop Toolbar |
| **S** | Toggle Symmetric Resizing Mode (in Crop Mode) |
| **Alt + Drag** | Symmetric resizing relative to center |
| **Enter** | Apply Crop / Toggle Fullscreen |
| **ESC** | Cancel Crop / Exit Application |
| **E** | Toggle Magic Eraser Tool |
| **Left Click (Eraser)** | Make clicked contiguous color region transparent |
| **Shift + Left Click** | Erase sampled color globally across image |
| **B** | Auto-remove background (sampled from corners) |
| **Ctrl + Z** | Undo last edit action |
| **Ctrl + S** | Save As (PNG with transparency / JPEG) |
| **M** | Cycle Aspect Ratio Modes (Fit / Fill / Stretch / 1:1) |
| **Left / Right Arrow, A / D** | Previous / Next Image |
| **R / L** | Rotate 90° Clockwise / Counter-Clockwise |
| **F11** | Toggle Fullscreen / Windowed Mode |
| **O** | Open File Dialog |
| **I** | Toggle About (version & GitHub info) |
| **[ / ]** or **Ctrl + Wheel** | Adjust desktop background dimming opacity (saved across sessions) |
| **Drag & Drop** | Drop any image directly onto the window |

---

## 🚀 Quick Start

### Windows
1. Download `GhostView-v1.0.1-windows-x64.zip` from [GitHub Releases](https://github.com/geataa/GhostView/releases/latest) and run `GhostView.exe`.
2. **To Set as Windows Default Photo Viewer:**
   - Run [`set_default.bat`](scripts/windows/set_default.bat) (or `set_default.bat` in the extracted release folder) as Administrator and select **GhostView** in Windows Default Apps.

### Debian / Ubuntu Linux
1. **Recommended (`.deb` package):**
   ```bash
   sudo apt install ./ghostview_1.0.1_amd64.deb
   ```
   *(Optional for Open/Save dialogs: `sudo apt install zenity` or `kdialog`.)*
2. **Portable (`.tar.gz`):**
   ```bash
   tar -xzf GhostView-v1.0.1-linux-x64.tar.gz
   cd GhostView-v1.0.1-linux-x64
   ./GhostView path/to/image.png
   ```
   To register **GhostView** as your default image & GIF viewer in GNOME/KDE/XFCE:
   ```bash
   ./set_default.sh
   ```
   To uninstall user-level desktop integration:
   ```bash
   ./uninstall_default.sh
   ```

---

## 🛠️ Building from Source

### Windows (MSVC / CMake)
Using Visual Studio 2022 C++ build tools:

```cmd
scripts\windows\build.bat
```

Or using CMake:

```cmd
cmake -B build -A x64
cmake --build build --config Release
```

### Debian / Ubuntu Linux (`g++` / `make` / `CMake`)
Install compiler and runtime/dev libraries:

```bash
sudo apt update
sudo apt install -y g++ make libx11-6 libgl1
```

Build using the included script (`Makefile`):

```bash
chmod +x scripts/linux/build.sh
./scripts/linux/build.sh
```

Or build using CMake (requires `libx11-dev` and `libgl-dev`):

```bash
sudo apt install -y cmake libx11-dev libgl-dev
cmake -B build -DCMAKE_BUILD_TYPE=Release
cmake --build build --parallel
```

Output: `./GhostView` (standalone Linux binary).

---

## 🎮 Also From SkySoft / geataa

> By day, I work full-time as a software engineer. Evenings and weekends are dedicated to my passion for indie game development. In the spare moments left over from crafting games, I build tailored, ultra-lightweight native tools like GhostView through modern **vibe coding** with AI.
>
> When I'm not writing native tools, check out the game worlds I'm bringing to life on **Steam**, **iOS**, and **Android**:

### 🖥️ PC Games on Steam

<div align="center">

#### 🧗 [BouncyClimb](https://store.steampowered.com/app/4787630/)
*A high-octane, physics-defying multiplayer climbing and platforming adventure! Race against your friends, scale hazardous heights, and master the bounce.*

[![Play BouncyClimb on Steam](https://img.shields.io/badge/Steam-BouncyClimb-1b2838?style=for-the-badge&logo=steam&logoColor=white)](https://store.steampowered.com/app/4787630/)

---

#### 🍸 [Neon Angora](https://store.steampowered.com/app/4447940/)
*A groundbreaking social simulation and nightclub roleplaying experience powered by Local LLM AI. No canned dialogue trees—speak your mind, influence dynamic NPCs, uncover secrets, and experience a living story that reacts to who you choose to be.*

[![Play Neon Angora on Steam](https://img.shields.io/badge/Steam-Neon%20Angora-1b2838?style=for-the-badge&logo=steam&logoColor=white)](https://store.steampowered.com/app/4447940/)

</div>

---

### 📱 Mobile Games (Free on iOS & Android Closed Beta)

Both mobile titles are **free to play on iPhone (App Store)** and currently in **Android Closed Testing** on Google Play. If you have an Android device, joining with your Google Play Gmail account and staying opted in for **14 days** helps tremendously toward the public Play Store launch!

<div align="center">

#### 🌿 [Hedge & Haven](https://apps.apple.com/app/id6831953060)
*A cozy yet clever 3D tactical puzzle game! Strategically place limited fences across terraced 3D gardens to protect your sleeping friend from nocturnal creatures and carve out the largest possible safe haven.*

[![Download Hedge & Haven on the App Store](https://img.shields.io/badge/App_Store-Free_on_iOS-0D96F6?style=for-the-badge&logo=apple&logoColor=white)](https://apps.apple.com/app/id6831953060)

**🤖 Android Closed Beta (2 quick steps):**
1. [Join the Testers Google Group](https://groups.google.com/g/hedgehaven-testers/about)
2. [Opt in & Download on Google Play](https://play.google.com/apps/testing/com.ilterurgup.hedgeandhaven)

---

#### 🧟 [FingerRace: Zombie Road](https://apps.apple.com/app/id6834077431)
*A fast-paced, zombie-packed old-school arcade racing game! Dodge hazards, smash through hordes of the undead, and chase high scores in pure retro arcade style.*

[![Download FingerRace: Zombie Road on the App Store](https://img.shields.io/badge/App_Store-Free_on_iOS-0D96F6?style=for-the-badge&logo=apple&logoColor=white)](https://apps.apple.com/app/id6834077431)

**🤖 Android Closed Beta (2 quick steps):**
1. [Join the Testers Google Group](https://groups.google.com/g/fingerrace-testers/about)
2. [Opt in & Download on Google Play](https://play.google.com/apps/testing/com.ilterurgup.fingerrace)

</div>

---

## 📄 License

MIT License © 2026 GhostView Contributors

---

<p align="center">
  Crafted with ❤️, C++17, and Vibe Coding by <b>SkySoft / geataa</b>.
</p>
