# MVP SENSI

Termux-based mobile gaming utility by MVP444. Includes the supplied MVP SENSI logo, stable interactive input, phone/game menus, and an 18-second progress animation before the color flash.

## GitHub repository files

Upload these four files to the repository root on the `main` branch:
- `MVP_SENSI.sh`
- `install.sh`
- `MVP_SENSI_LOGO.jpg`
- `README.md`

## Install on Termux

```bash
pkg update -y && pkg install curl -y
curl -fsSL https://raw.githubusercontent.com/mvpx444-ops/MvpSensi/main/install.sh | bash
```

The installer attempts to install `chafa` so the logo can be rendered in the terminal. If the package is unavailable on a device, the text menu still works but the logo will not display inside Termux.

## Notes

The script reads menu input directly from `/dev/tty`; this avoids the common issue where `curl | bash` consumes standard input and menu choices appear empty or invalid.

Without root or special Android permissions, Termux cannot force CPU/GPU/RAM boosting or guarantee higher FPS. The Phone Booster performs `sync` only. Game detection/launch may be restricted by Android.
