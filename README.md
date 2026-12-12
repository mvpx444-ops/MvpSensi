# MVP SENSI

Mobile gaming utility for Termux, developed and managed by MVP444.

## Files
- `MVP_SENSI.sh` — main terminal application
- `install.sh` — one-command installer

## Install
After uploading both files to the `main` branch of `mvpx444-ops/MvpSensi`, run in Termux:

```bash
curl -fsSL https://raw.githubusercontent.com/mvpx444-ops/MvpSensi/main/install.sh | bash
```

## Notes
- Termux must already be installed.
- The app displays Android brand/model and the device's local IP address when available.
- Phone maintenance uses `sync`; this is not a CPU/GPU/RAM boost.
- Game Booster checks for Free Fire / Free Fire MAX and requests launch if installed.
- It does not modify game files or guarantee FPS improvements.
