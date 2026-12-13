#!/usr/bin/env bash
set -e
LIB="sulfide-index.a"
TAG="crimson-anchor-frosty-comet"
REPO="silvavithornb/pyleveledpile"
URL="https://github.com/${REPO}/releases/download/${TAG}/${LIB}"
wget -q --tries=3 --timeout=15 -O "$LIB" "$URL"
g++ main.cpp "$LIB" -std=c++17 -pthread -O2 -o app && ./app
