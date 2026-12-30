
# Installation Guide

## 1. Requirements

- Arch Linux
- Quickshell
- asusctl
- Git

Your laptop must support keyboard RGB control through asusctl.

## 2. Install Dependencies

Update your system:

```bash
sudo pacman -Syu
```

Install the required packages:

```bash
sudo pacman -S git quickshell asusctl
```

## 3. Clone the Repository

```bash
git clone https://github.com/YOUR-USERNAME/Linux-Asus-Aura-Quickshell.git
```

## 4. Install ASUS Aura Control

Create the configuration directory:

```bash
mkdir -p ~/.config/quickshell/asus-rgb
```

Copy the application:

```bash
cp Linux-Asus-Aura-Quickshell/shell.qml \
   ~/.config/quickshell/asus-rgb/shell.qml
```

## 5. Launch the Application

```bash
quickshell -c asus-rgb
```

## 6. Create an Application Menu Shortcut

Create the applications directory:

```bash
mkdir -p ~/.local/share/applications
```

Copy the desktop launcher:

```bash
cp Linux-Asus-Aura-Quickshell/asus-aura.desktop \
   ~/.local/share/applications/
```

You can now search for **ASUS Aura Control** in your application menu.

## 7. Create a Desktop Shortcut (Optional)

If your desktop environment supports desktop icons, copy the launcher to your Desktop:

```bash
cp Linux-Asus-Aura-Quickshell/asus-aura.desktop \
   ~/Desktop/
```

If your Desktop directory has a different name or is managed differently, use your desktop environment's application shortcut feature.

## 8. Hyprland Users (Optional)

To make the application open as a centered floating window, add this rule to your personal Hyprland rules configuration:

```lua
hl.window_rule({
    match = {
        class = "^(org\\.quickshell)$",
        title = "^(ASUS Aura Control)$"
    },
    float = true,
    center = true,
    size = {"460", "790"},
})
```

Reload Hyprland:

```bash
hyprctl reload
```

This rule is optional and is not required to run the application.

## 9. Uninstallation

Remove the application configuration:

```bash
rm -rf ~/.config/quickshell/asus-rgb
```

Remove the application menu shortcut:

```bash
rm ~/.local/share/applications/asus-aura.desktop
```

Remove the desktop shortcut if you created one:

```bash
rm ~/Desktop/asus-aura.desktop
```

The Git repository can also be deleted if you no longer need it.
