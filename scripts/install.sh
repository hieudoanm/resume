#!/usr/bin/env bash
#
# install.sh — Install resume from the latest GitHub release, or build from
# source if no prebuilt binary is published.
#
# Usage:
#   ./scripts/install.sh
#   INSTALL_DIR=/usr/local/bin ./scripts/install.sh
set -euo pipefail

REPO="hieudoanm/resume"
INSTALL_DIR="${INSTALL_DIR:-$HOME/.local/bin}"

# Private temp dir for downloads/builds; cleaned up on exit.
TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT

echo "Installing resume..."

OS="$(uname -s | tr '[:upper:]' '[:lower:]')"
ARCH="$(uname -m)"
case "$ARCH" in
    x86_64 | amd64) ARCH="x86_64" ;;
    arm64 | aarch64) ARCH="aarch64" ;;
esac

case "$OS" in
    linux)  TRIPLE="${ARCH}-unknown-linux-gnu" ;;
    darwin) TRIPLE="${ARCH}-apple-darwin" ;;
    *)      TRIPLE="${ARCH}-pc-windows-msvc" ;;
esac

BINARY_URL="https://github.com/${REPO}/releases/latest/download/cli-resume-${TRIPLE}"
[[ "$OS" != "linux" && "$OS" != "darwin" ]] && BINARY_URL="${BINARY_URL}.exe"

if command -v curl >/dev/null 2>&1; then
    if curl -fsSL "$BINARY_URL" -o "$TMP_DIR/resume" 2>/dev/null; then
        chmod +x "$TMP_DIR/resume"
        mkdir -p "$INSTALL_DIR"
        install -m 0755 "$TMP_DIR/resume" "$INSTALL_DIR/resume"
        echo "resume installed to ${INSTALL_DIR}/resume"
        "$INSTALL_DIR/resume" --help >/dev/null
        exit 0
    fi
fi

if ! command -v cargo >/dev/null 2>&1; then
    echo "Rust toolchain not found. Please install Rust from https://rustup.rs"
    exit 1
fi

cd "$TMP_DIR"
git clone --depth 1 "https://github.com/${REPO}.git" resume
cd resume
cargo build --release -p resume-cli
mkdir -p "$INSTALL_DIR"
install -m 0755 target/release/resume "$INSTALL_DIR/resume"
echo "resume installed to ${INSTALL_DIR}/resume"
"$INSTALL_DIR/resume" --help >/dev/null
