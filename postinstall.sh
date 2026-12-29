#!/bin/sh
set -eu
VERSION=v0.1.6
case "$(uname -s)" in
  Darwin) platform=macos ;;
  Linux)
    platform=linux
    if [ -f /etc/alpine-release ]; then platform=alpine; fi
    ;;
  *) echo "Unsupported operating system: $(uname -s)" >&2; exit 1 ;;
esac
case "$(uname -m)" in
  x86_64|amd64) asset="minify-$platform" ;;
  arm64|aarch64) asset="minify-$platform-arm64" ;;
  *) echo "Unsupported architecture: $(uname -m)" >&2; exit 1 ;;
esac

mkdir -p bin
url="https://github.com/sam0x17/es6-minifier/releases/download/$VERSION/$asset"
echo "Downloading $asset $VERSION..."
tmp=$(mktemp bin/es6-minifier.XXXXXX)
trap 'rm -f "$tmp"' EXIT
if command -v curl >/dev/null 2>&1; then
  curl -fsSL "$url" -o "$tmp"
elif command -v wget >/dev/null 2>&1; then
  wget -q "$url" -O "$tmp"
else
  echo "Install curl or wget to download es6-minifier" >&2
  exit 1
fi
test -s "$tmp"
chmod 755 "$tmp"
mv -f "$tmp" bin/es6-minifier
