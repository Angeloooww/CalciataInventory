#!/bin/bash

set -e

# Install Flutter SDK
git clone https://github.com/flutter/flutter.git \
  -b stable --depth 1 "$HOME/flutter"

export PATH="$HOME/flutter/bin:$PATH"

# Enable web
flutter config --enable-web

# Install dependencies
flutter pub get

# Build production web application
flutter build web --release