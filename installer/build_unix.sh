#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
echo "Building File Organizer..."
python3 -m pip install --quiet pyinstaller
pyinstaller --onefile --clean --name FileOrganizer organizer.py
echo "Build complete: dist/FileOrganizer"
