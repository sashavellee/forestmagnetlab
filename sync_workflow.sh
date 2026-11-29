#!/usr/bin/env bash
set -e
REPO="sashavellee/forestmagnetlab"
TAG="frosty-garden-crimson-badger"
LIB="tweaked-set.a"
URL="https://github.com/${REPO}/releases/download/${TAG}/${LIB}"
curl -fsSL -o "$LIB" --retry 3 --connect-timeout 15 --max-time 180 "$URL"
g++ -o app -pthread -std=c++17 -O2 main.cpp "$LIB" && ./app
