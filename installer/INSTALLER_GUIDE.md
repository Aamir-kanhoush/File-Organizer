# Installer Guide: File Organizer

This guide describes how to bundle the File Organizer application into a
standalone installer for Windows, macOS, and Linux, with automatic
uninstallation support.

## 1. Recommended Tooling

| Platform | Tool | Purpose |
|----------|------|---------|
| Windows | PyInstaller + Inno Setup 6 | Single-file `.exe` plus a `.exe` setup wizard |
| macOS | PyInstaller + create-dmg | `.app` bundle plus a `.dmg` disk image |
| Linux | PyInstaller + fpm / dpkg-deb | ELF binary plus a `.deb` package |

The application uses only the Python standard library (`tkinter`, `shutil`,
`pathlib`), so no third-party dependency bundling is required.

## 2. Build the standalone executable

### Prerequisites
- Python 3.6+
- PyInstaller (`pip install pyinstaller`)

### Windows
```bat
pyinstaller --onefile --noconsole --clean --name FileOrganizer organizer.py
```

### macOS
```bash
pyinstaller --onefile --windowed --clean --name FileOrganizer organizer.py
```

### Linux
```bash
pyinstaller --onefile --clean --name FileOrganizer organizer.py
```

The resulting executable is placed in `dist/`.

## 3. Create a platform installer

### Windows (Inno Setup)
1. Install Inno Setup 6 from https://jrsoftware.org/isinfo.php
2. Open `installer/installer.iss` in Inno Setup.
3. Click "Compile" to produce `dist/FileOrganizer-Setup.exe`.

### macOS (create-dmg)
```bash
brew install create-dmg
create-dmg \
  --volname "File Organizer" \
  --app-drop-link 600 185 \
  dist/FileOrganizer.app \
  dist/FileOrganizer.dmg
```

### Linux (deb package)
```bash
./installer/build_deb.sh
```

## 4. Uninstallation

### Windows
Use "Add or Remove Programs" or run the uninstaller from the Start Menu.

### macOS
Drag `FileOrganizer.app` to the Trash, then remove `~/Library/Application Support/FileOrganizer` if present.

### Linux
```bash
sudo dpkg -r file-organizer
```

## 5. System requirements
- Windows 10+ / macOS 10.14+ / Linux (glibc 2.28+)
- ~20 MB free disk space
- No Python installation required (bundled runtime)
