#!/bin/sh
set -eu
cd "$(dirname "$0")/js"
npm ci --ignore-scripts --no-audit --no-fund
mkdir -p ../dist

build() {
  npm exec --yes --ignore-scripts --package=@yao-pkg/pkg@6.27.0 -- \
    pkg minify.js --targets "node24-$1" --public --public-packages '*' \
    --no-bytecode --output "../dist/minify-$2"
}

# Keep the original x86-64 asset names. Static Linux builds also run on Alpine.
build macos-x64 macos
build macos-arm64 macos-arm64
build linuxstatic-x64 linux
build linuxstatic-arm64 linux-arm64
cp ../dist/minify-linux ../dist/minify-alpine
cp ../dist/minify-linux-arm64 ../dist/minify-alpine-arm64
