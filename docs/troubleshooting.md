
# Troubleshooting

## Application Does Not Open

Check that Quickshell is installed:

```bash
quickshell --version
```

Try launching the application from a terminal:

```bash
quickshell -c asus-rgb
```

Check the terminal output for QML errors.

## Keyboard Lighting Does Not Change

Check whether asusctl detects your hardware:

```bash
asusctl aura --help
```

Check the available lighting effects:

```bash
asusctl aura effect --help
```

## Brightness Does Not Change

Check the available LED commands:

```bash
asusctl leds --help
```

Hardware support may vary between ASUS laptop models.

## Favourite Colours Are Not Saved

Check whether the Quickshell settings directory is writable.

## Some Lighting Effects Do Not Work

Not every ASUS laptop supports every lighting effect.

Check the asusctl documentation and your laptop's hardware support.
