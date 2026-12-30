 <div align="center">

# ASUS Aura Control

### A modern keyboard RGB controller for ASUS laptops running Linux.

Control your ASUS keyboard lighting with an interactive Quickshell interface powered by `asusctl`.

<p>
  <img src="https://img.shields.io/badge/Platform-Linux-blue?style=for-the-badge&logo=linux&logoColor=white" alt="Linux"/>
  <img src="https://img.shields.io/badge/Framework-Quickshell-6C63FF?style=for-the-badge" alt="Quickshell"/>
  <img src="https://img.shields.io/badge/Backend-asusctl-orange?style=for-the-badge" alt="asusctl"/>
  <img src="https://img.shields.io/badge/License-MIT-green?style=for-the-badge" alt="MIT License"/>
</p>

[Features](#-features) · [Installation](#-installation) · [Compatibility](#-compatibility) · [Contributing](#-contributing)

</div>

---

## ✨ Features

ASUS Aura Control provides a graphical way to manage supported ASUS keyboard lighting features.

| Feature | Description |
|---|---|
| 🎨 Interactive Colour Wheel | Pick colours visually |
| 🔢 HEX Input | Enter custom colours using HEX codes |
| 🌈 Multiple Effects | Static, Breathe, Rainbow Cycle, Rainbow Wave and Pulse |
| ⚡ Effect Speed | Choose supported effect speeds |
| ↔️ Wave Direction | Configure Rainbow Wave direction |
| ⭐ Favourite Colours | Save and reuse up to six custom colours |
| 🔆 Brightness Control | Switch between four keyboard brightness presets |
| 💾 Persistent Settings | Favourite colours remain saved between sessions |

## 🖥️ Preview

<!-- Add your actual screenshots to assets/screenshots/ and uncomment these lines.

<p align="center">
  <img src="assets/screenshots/main-window.png" width="48%" alt="ASUS Aura Control main interface"/>
  <img src="assets/screenshots/effects.png" width="48%" alt="Lighting effects interface"/>
</p>

-->

*Application screenshots will be added here.*

## 🛠️ Built With

- **[Quickshell](https://quickshell.org/)** — QML-based desktop interface.
- **[Qt Quick](https://doc.qt.io/qt-6/qtquick-index.html)** — UI components and layouts.
- **[asusctl](https://asus-linux.org/)** — ASUS hardware and keyboard lighting control.
- **QML** — Application interface and logic.

## 📋 Requirements

- Linux distribution with Quickshell support.
- Quickshell.
- `asusctl` with support for your ASUS laptop's keyboard lighting.
- Git.

**Initial installation instructions target Arch Linux.** Other distributions may require different package installation commands.

## 🚀 Installation

### 1. Install dependencies

```bash
sudo pacman -Syu
sudo pacman -S git quickshell asusctl
```

### 2. Clone the repository

```bash
git clone https://github.com/PasinduSmarasingha/Linux-Asus-Aura-Quickshell.git
```

### 3. Create the configuration directory

```bash
mkdir -p ~/.config/quickshell/asus-rgb
```

### 4. Copy the application

```bash
cp Linux-Asus-Aura-Quickshell/shell.qml \
   ~/.config/quickshell/asus-rgb/shell.qml
```

### 5. Launch ASUS Aura Control

```bash
quickshell -c asus-rgb
```

For the complete installation guide, including the application launcher and uninstallation instructions, see **[INSTALL.md](INSTALL.md)**.

## 💻 Tested Environment

The application has been tested on the following configuration:

| Component | Environment |
|---|---|
| Laptop | ASUS TUF Gaming F15 FX507ZC4-HN214 (2022) |
| Operating System | Arch Linux |
| Kernel | 6.18.71-2-lts |
| Quickshell | 0.3.2 |
| asusctl | 6.5.0 |
| Qt Declarative | 6.12.1 |
| Window Manager | Hyprland |

See **[Compatibility](docs/compatibility.md)** for further details.

## 🔌 Compatibility

ASUS Aura Control relies on `asusctl` for hardware communication.

The application was initially developed and tested on an ASUS TUF Gaming F15 FX507ZC4. Other ASUS laptops may work if their keyboard lighting features are supported by `asusctl`.

Hardware capabilities and available lighting effects may vary by laptop model and firmware.

> **Note:** Hyprland and end4pC are not required dependencies. ASUS Aura Control is designed as a standalone Quickshell application.

## 🧰 Troubleshooting

Having problems? Check the **[Troubleshooting Guide](docs/troubleshooting.md)**.

When reporting an issue, include your laptop model, Linux distribution, Quickshell version, asusctl version and relevant terminal output.

## 🤝 Contributing

Contributions, bug reports and hardware compatibility reports are welcome!

If you would like to improve the project:

1. Fork this repository.
2. Create a new branch.
3. Make your changes.
4. Test your changes.
5. Submit a pull request.

Please read **[CONTRIBUTING.md](CONTRIBUTING.md)** before submitting changes.

## 📄 License

This project is licensed under the **MIT License**. See [LICENSE](LICENSE) for details.

---

<div align="center">

**Made with ❤️ for the Linux community.**

If you find this project useful, consider giving it a ⭐ on GitHub!

[⬆ Back to Top](#asus-aura-control)

</div>