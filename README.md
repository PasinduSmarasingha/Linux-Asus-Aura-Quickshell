
# ASUS Aura Control

A lightweight ASUS laptop keyboard RGB controller built with **Quickshell** and **asusctl**.

Control your ASUS keyboard lighting through a simple graphical interface instead of manually entering terminal commands.

## Features

- Interactive colour wheel
- Custom HEX colour input
- Static lighting effect
- Breathe effect
- Rainbow Cycle effect
- Rainbow Wave effect
- Pulse effect
- Effect speed selection
- Rainbow Wave direction selection
- Six customizable favourite colours
- Keyboard brightness presets
- Persistent favourite colours
- Standalone Quickshell application

## Screenshots

<p align="center">
  <img src="assets/screenshots/main-window.png" width="420" alt="ASUS Aura Control main window">
</p>

<p align="center">
  <img src="assets/screenshots/effects.png" width="420" alt="ASUS Aura Control lighting effects">
</p>

## Requirements

- Arch Linux (initially supported distribution)
- Quickshell
- asusctl
- Git

Your ASUS laptop must support the relevant keyboard lighting features through asusctl.

## Installation

Install the required packages:

```bash
sudo pacman -Syu
sudo pacman -S git quickshell asusctl
```

Clone the repository:

```bash
git clone https://github.com/PasinduSmarasingha/Linux-Asus-Aura-Quickshell.git
```

Create the Quickshell configuration directory:

```bash
mkdir -p ~/.config/quickshell/asus-rgb
```

Copy the application:

```bash
cp Linux-Asus-Aura-Quickshell/shell.qml \
   ~/.config/quickshell/asus-rgb/shell.qml
```

Launch:

```bash
quickshell -c asus-rgb
```

See [INSTALL.md](INSTALL.md) for the complete installation guide, including the application launcher.

## Tested Environment

- Laptop: ASUS TUF Gaming F15 FX507ZC4-HN214 (2022)
- Operating System: Arch Linux
- Window Manager: Hyprland
- Application framework: Quickshell
- Keyboard control: asusctl

See [compatibility.md](docs/compatibility.md) for more information.

## Compatibility

The project was initially developed and tested on an ASUS TUF Gaming F15 FX507ZC4.

Other ASUS laptops may work if their keyboard lighting is supported by asusctl. Compatibility with other models has not yet been confirmed.

## Troubleshooting

See [troubleshooting.md](docs/troubleshooting.md).

## Contributing

Contributions, bug reports and hardware compatibility reports are welcome.

See [CONTRIBUTING.md](CONTRIBUTING.md).

## License

This project is licensed under the MIT License. See [LICENSE](LICENSE).

---

Made with ❤️ for the Linux community.
